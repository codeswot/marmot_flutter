import 'dart:async';
import 'dart:io' show File;

import 'package:file_picker/file_picker.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:marmot_flutter/marmot_flutter.dart';

import 'chats_page.dart' show presentationText;
import 'main.dart';
import 'preview.dart';
import 'ui.dart';

/// The local calendar day of Unix time [seconds].
DateTime _dayOf(int seconds) {
  final t = DateTime.fromMillisecondsSinceEpoch(seconds * 1000);
  return DateTime(t.year, t.month, t.day);
}

class ConversationPage extends StatefulWidget {
  const ConversationPage({
    super.key,
    required this.marmot,
    required this.account,
    required this.groupIdHex,
    this.embedded = false,
  });

  final Marmot marmot;
  final AccountSummaryFfi account;
  final String groupIdHex;

  /// Shown next to the chat list instead of on its own route: no back button.
  final bool embedded;

  @override
  State<ConversationPage> createState() => _ConversationPageState();
}

class _ConversationPageState extends State<ConversationPage> {
  final _text = TextEditingController();
  final _focus = FocusNode();
  final _images = <String, Future<MediaDownloadResultFfi>>{};

  /// Images sent from this screen by ciphertext hash, shown without a download.
  final _sent = <String, Uint8List>{};
  ConversationWindowSubscription? _window;
  StreamSubscription<ConversationWindowSnapshotFfi>? _sub;
  ConversationWindowSnapshotFfi? _snapshot;
  bool _ready = false;
  int _reopens = 0;
  final _installed =
      StreamController<ConversationWindowSnapshotFfi>.broadcast();
  Object? _error;
  TimelineMessageRecordFfi? _replyTo;

  String get _ref => widget.account.accountIdHex;
  String get _group => widget.groupIdHex;

  @override
  void initState() {
    super.initState();
    _open();
  }

  void _fail(Object e) {
    if (!mounted) return;
    // Upstream: NotReady is retryable. The stream ended with the error, so reopen the window.
    if (e is MarmotKitError_ConversationWindowNotReady && _reopens++ < 3) {
      _closeWindow();
      _open();
      return;
    }
    setState(() => _error = e);
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('$e')));
  }

  /// Every window result replaces the whole window. A command result and its stream echo can
  /// arrive in either order, so an equal or older sequence in the same generation is ignored.
  void _install(ConversationWindowSnapshotFfi s) {
    if (!mounted) return;
    final cur = _snapshot?.revision;
    if (cur != null &&
        cur.generation == s.revision.generation &&
        s.revision.sequence <= cur.sequence) {
      return;
    }
    setState(() => _snapshot = s);
    _installed.add(s);
  }

  Future<void> _open() async {
    try {
      final window = await widget.marmot.openConversationWindow(
        accountRef: _ref,
        groupIdHex: _group,
        mode: ConversationOpenModeFfi.automatic,
        timeoutMs: 0, // zero selects upstream's 30 second deadline
      );
      if (!mounted) {
        window.cancel();
        window.dispose();
        return;
      }
      _window = window;
      // Upstream's pattern: snapshot() once, then one next() loop (what watch() runs).
      final first = await window.snapshot();
      if (!mounted) return;
      if (first != null) _install(first);
      _sub = window.watch().listen(_install, onError: _fail);
      setState(() => _ready = true);
    } catch (e) {
      _fail(e);
    }
  }

  /// Cancels the window, then disposes the handle once the stream's loop has finished (so no
  /// `next()` is still using it). The handle is ours, so we dispose it.
  void _closeWindow() {
    final w = _window, s = _sub;
    _window = null;
    _sub = null;
    if (w == null) return;
    if (s == null) {
      w.cancel();
      w.dispose();
    } else {
      s.cancel().whenComplete(w.dispose); // also cancels the upstream window
    }
  }

  @override
  void dispose() {
    _closeWindow();
    _installed.close();
    _text.dispose();
    _focus.dispose();
    super.dispose();
  }

  /// Runs a revisioned window command with the installed revision. On `StaleWindow` it waits for
  /// the replacement the `next()` stream delivers (snapshot() is take-once, so it is never called
  /// again) and retries once with that revision.
  Future<void> _command(
    Future<ConversationWindowSnapshotFfi> Function(
      ConversationWindowRevisionFfi revision,
    )
    run,
  ) async {
    final current = _snapshot;
    if (_window == null || current == null) return;
    ConversationWindowSnapshotFfi result;
    try {
      result = await run(current.revision);
    } on MarmotKitError_ConversationWindowStale {
      bool newer(ConversationWindowSnapshotFfi s) =>
          s.revision.generation == current.revision.generation &&
          s.revision.sequence > current.revision.sequence;
      // The replacement may already be installed; otherwise wait for it.
      final latest = _snapshot!;
      final replacement = newer(latest)
          ? latest
          : await _installed.stream
                .firstWhere(newer)
                .timeout(
                  const Duration(seconds: 5),
                  onTimeout: () => throw StateError(
                    'The conversation changed while loading; try again.',
                  ),
                );
      result = await run(replacement.revision);
    }
    _install(result);
  }

  Future<void> _send() => guarded(context, () async {
    final text = _text.text.trim();
    if (text.isEmpty) return;
    final reply = _replyTo;
    if (reply == null) {
      await widget.marmot.sendText(
        accountRef: _ref,
        groupIdHex: _group,
        text: text,
      );
    } else {
      await widget.marmot.replyToMessage(
        accountRef: _ref,
        groupIdHex: _group,
        targetMessageId: reply.messageIdHex,
        text: text,
      );
    }
    if (!mounted) return;
    _text.clear();
    setState(() => _replyTo = null);
  });

  Future<void> _sendImage() => guarded(context, () async {
    final file = await FilePicker.pickFile(type: FileType.image);
    if (file == null || file.path == null) return;
    final ext = file.extension?.toLowerCase() ?? 'png';
    final bytes = await File(file.path!).readAsBytes();
    final preview = await imagePreview(bytes);
    final uploaded = await widget.marmot.uploadMediaFiles(
      accountRef: _ref,
      groupIdHex: _group,
      request: MediaFileUploadRequestFfi(
        attachments: [
          MediaFileUploadAttachmentRequestFfi(
            sourcePath: file.path!,
            fileName: file.name,
            mediaType: 'image/${ext == 'jpg' ? 'jpeg' : ext}',
            dim: preview?.dim,
            thumbhash: preview?.thumbhash,
          ),
        ],
        send: false,
      ),
      control: MediaFileTransferControlFfi(),
    );
    for (final a in uploaded.attachments) {
      _sent[a.reference.ciphertextSha256] = bytes;
    }
    await widget.marmot.sendTaggedMedia(
      accountRef: _ref,
      groupIdHex: _group,
      attachments: [for (final a in uploaded.attachments) a.reference],
      tags: const [],
    );
  });

  Future<void> _react(TimelineMessageRecordFfi m) => guarded(
    context,
    () => widget.marmot.reactToMessage(
      accountRef: _ref,
      groupIdHex: _group,
      targetMessageId: m.messageIdHex,
      emoji: '👍',
    ),
  );

  Future<void> _older() => guarded(
    context,
    () => _command(
      (rev) => _window!.page(
        revision: rev,
        direction: ConversationPageDirectionFfi.older,
        count: 30,
        timeoutMs: 0,
      ),
    ),
  );

  void _reply(TimelineMessageRecordFfi m) {
    setState(() => _replyTo = m);
    _focus.requestFocus();
  }

  /// Reply, react and copy, at the pointer: long press on phones, right click on desktop.
  Future<void> _actions(TimelineMessageRecordFfi m, Offset at) async {
    final overlay =
        Overlay.of(context).context.findRenderObject()! as RenderBox;
    final action = await showMenu<void Function()>(
      context: context,
      position: RelativeRect.fromRect(
        at & const Size(1, 1),
        Offset.zero & overlay.size,
      ),
      items: [
        PopupMenuItem(
          value: () => _reply(m),
          child: const ListTile(
            leading: Icon(Icons.reply_rounded),
            title: Text('Reply'),
          ),
        ),
        PopupMenuItem(
          value: () => _react(m),
          child: const ListTile(
            leading: Text('👍', style: TextStyle(fontSize: 20)),
            title: Text('React'),
          ),
        ),
        if (m.plaintext.isNotEmpty)
          PopupMenuItem(
            value: () => copyText(context, m.plaintext, 'Message'),
            child: const ListTile(
              leading: Icon(Icons.copy_rounded),
              title: Text('Copy text'),
            ),
          ),
      ],
    );
    action?.call();
  }

  /// Enter sends on desktop; Shift+Enter starts a new line.
  KeyEventResult _onKey(FocusNode node, KeyEvent e) {
    if (!desktop ||
        e is! KeyDownEvent ||
        e.logicalKey != LogicalKeyboardKey.enter) {
      return KeyEventResult.ignored;
    }
    if (HardwareKeyboard.instance.isShiftPressed) return KeyEventResult.ignored;
    _send();
    return KeyEventResult.handled;
  }

  Widget _media(TimelineMessageRecordFfi m) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      for (final o in m.media)
        if (o case MediaAttachmentOutcomeFfi_Accepted(
          :final reference,
        ) when reference.mediaType.startsWith('image/'))
          Padding(
            padding: const EdgeInsets.only(bottom: 4),
            child: switch (_sent[reference.ciphertextSha256]) {
              final bytes? => _image(reference, bytes),
              null => FutureBuilder<MediaDownloadResultFfi>(
                // An own send shows before it publishes, with no source id and no source epoch to
                // decrypt with yet; upstream upserts the same row once it's delivered.
                future: m.sourceMessageIdHex == null
                    ? null
                    : _images.putIfAbsent(
                        '${m.messageIdHex}/${reference.ciphertextSha256}/${reference.sourceEpoch}',
                        () => widget.marmot.downloadMedia(
                          accountRef: _ref,
                          groupIdHex: _group,
                          reference: reference,
                        ),
                      ),
                builder: (context, snap) {
                  if (snap.hasError) {
                    return Text('Image failed to load: ${snap.error}');
                  }
                  return _image(reference, snap.data?.plaintext);
                },
              ),
            },
          ),
    ],
  );

  /// The image, or while [bytes] is null its thumbhash preview under a spinner, sized by its
  /// `dim` when it has one.
  Widget _image(MediaAttachmentReferenceFfi reference, Uint8List? bytes) {
    final aspect = dimAspectRatio(reference.dim);
    final preview = bytes == null ? thumbhashImage(reference.thumbhash) : null;
    final Widget child = bytes != null
        ? Image.memory(bytes, fit: BoxFit.cover, gaplessPlayback: true)
        : Stack(
            fit: StackFit.expand,
            children: [
              if (preview != null)
                Image.memory(preview, fit: BoxFit.cover, gaplessPlayback: true)
              else
                ColoredBox(
                  color: Theme.of(context).colorScheme.surfaceContainerHigh,
                ),
              const Center(child: CircularProgressIndicator()),
            ],
          );
    return ClipRRect(
      borderRadius: BorderRadius.circular(10),
      child: SizedBox(
        width: 280,
        child: aspect != null
            ? AspectRatio(aspectRatio: aspect.clamp(0.5, 2.0), child: child)
            : bytes != null
            ? child
            : SizedBox(height: 210, child: child),
      ),
    );
  }

  Widget _bubble(
    ConversationMessageFfi cm,
    Map<String, ConversationIdentityFfi> identities,
    _ChatColors colors, {
    required bool firstOfRun,
    required double maxWidth,
  }) {
    final theme = Theme.of(context);
    final m = cm.timeline;
    final mine = m.direction == 'sent';
    final fg = mine ? colors.mineText : colors.theirsText;
    final bg = mine ? colors.mine : colors.theirs;
    final faint = fg.withValues(alpha: 0.62);
    final sender = identities[m.sender]?.displayName;
    final reactions = cm.references.reactions.items;
    final reply = m.replyPreview;
    final failed = m.invalidationStatus != null;
    const r = Radius.circular(12);

    final meta = Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (m.edit != null)
          Text(
            'edited ',
            style: theme.textTheme.labelSmall?.copyWith(color: faint),
          ),
        Text(
          clockTime(m.timelineAt),
          style: theme.textTheme.labelSmall?.copyWith(color: faint),
        ),
        if (failed) ...[
          const SizedBox(width: 3),
          Tooltip(
            message: "Didn't reach the group",
            child: Icon(
              Icons.error_outline_rounded,
              size: 14,
              color: theme.colorScheme.error,
            ),
          ),
        ],
      ],
    );

    final String? text = m.deleted
        ? 'Message deleted'
        : m.plaintext.isNotEmpty
        ? m.plaintext
        : null;

    final bubble = Container(
      constraints: BoxConstraints(maxWidth: maxWidth),
      padding: const EdgeInsets.fromLTRB(9, 6, 9, 6),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.only(
          topLeft: !mine && firstOfRun ? Radius.zero : r,
          topRight: mine && firstOfRun ? Radius.zero : r,
          bottomLeft: r,
          bottomRight: r,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08),
            blurRadius: 1,
            offset: const Offset(0, 1),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          if (!mine && firstOfRun && sender != null)
            Padding(
              padding: const EdgeInsets.only(bottom: 2),
              child: Text(
                sender,
                style: theme.textTheme.labelLarge?.copyWith(
                  color: seedColor(m.sender, theme.brightness),
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          if (reply != null)
            Container(
              margin: const EdgeInsets.only(bottom: 4),
              padding: const EdgeInsets.fromLTRB(8, 5, 8, 5),
              decoration: BoxDecoration(
                color: fg.withValues(alpha: 0.07),
                border: Border(
                  left: BorderSide(color: theme.colorScheme.primary, width: 4),
                ),
                borderRadius: BorderRadius.circular(6),
              ),
              child: Text(
                reply.deleted ? 'Message deleted' : reply.plaintext,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.bodySmall?.copyWith(color: faint),
              ),
            ),
          _media(m),
          // The time follows the text on its last line when it fits, else on its own line.
          Wrap(
            alignment: WrapAlignment.end,
            crossAxisAlignment: WrapCrossAlignment.end,
            spacing: 10,
            children: [
              if (text != null)
                Text(
                  text,
                  style: theme.textTheme.bodyLarge?.copyWith(
                    color: m.deleted ? faint : fg,
                    fontStyle: m.deleted ? FontStyle.italic : null,
                    height: 1.3,
                  ),
                ),
              Padding(padding: const EdgeInsets.only(top: 4), child: meta),
            ],
          ),
        ],
      ),
    );

    final tail = SizedBox(
      width: 8,
      height: 12,
      child: firstOfRun
          ? CustomPaint(
              painter: _Tail(color: bg, right: mine),
            )
          : null,
    );

    return Padding(
      padding: EdgeInsets.only(top: firstOfRun ? 8 : 2, left: 6, right: 6),
      child: Column(
        crossAxisAlignment: mine
            ? CrossAxisAlignment.end
            : CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (!mine) tail,
              GestureDetector(
                onLongPressStart: (d) => _actions(m, d.globalPosition),
                onSecondaryTapDown: (d) => _actions(m, d.globalPosition),
                onDoubleTap: () => _reply(m),
                child: bubble,
              ),
              if (mine) tail,
            ],
          ),
          if (reactions.isNotEmpty)
            Transform.translate(
              offset: const Offset(0, -3),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Wrap(
                  spacing: 4,
                  children: [
                    for (final r in reactions)
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 7,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: r.viewerReacted
                              ? theme.colorScheme.secondaryContainer
                              : colors.theirs,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: colors.background,
                            width: 2,
                          ),
                        ),
                        child: Text(
                          '${r.emoji} ${r.count}',
                          style: theme.textTheme.labelMedium,
                        ),
                      ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _day(int seconds, _ChatColors colors) {
    final t = DateTime.fromMillisecondsSinceEpoch(seconds * 1000);
    final now = DateTime.now();
    final days = DateTime(
      now.year,
      now.month,
      now.day,
    ).difference(DateTime(t.year, t.month, t.day)).inDays;
    final label = days == 0
        ? 'Today'
        : days == 1
        ? 'Yesterday'
        : '${t.day}/${t.month}/${t.year}';
    final theme = Theme.of(context);
    return Center(
      child: Container(
        margin: const EdgeInsets.only(top: 14, bottom: 6),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
        decoration: BoxDecoration(
          color: colors.theirs,
          borderRadius: BorderRadius.circular(8),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.06),
              blurRadius: 1,
              offset: const Offset(0, 1),
            ),
          ],
        ),
        child: Text(
          label,
          style: theme.textTheme.labelMedium?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
      ),
    );
  }

  /// Newest last; built bottom-up so the list opens at the latest message.
  Widget _messages(
    ConversationWindowSnapshotFfi win,
    double width,
    _ChatColors colors,
  ) {
    final identities = {for (final i in win.identities) i.accountIdHex: i};
    final maxWidth = (width * (width > 600 ? 0.65 : 0.8)).clamp(0.0, 560.0);
    final items = <Widget>[];
    final msgs = win.messages;
    for (var i = 0; i < msgs.length; i++) {
      final m = msgs[i].timeline;
      final prev = i == 0 ? null : msgs[i - 1].timeline;
      final newDay =
          prev == null || _dayOf(prev.timelineAt) != _dayOf(m.timelineAt);
      if (newDay) items.add(_day(m.timelineAt, colors));
      final firstOfRun =
          newDay ||
          prev.sender != m.sender ||
          m.timelineAt - prev.timelineAt > 300;
      items.add(
        _bubble(
          msgs[i],
          identities,
          colors,
          firstOfRun: firstOfRun,
          maxWidth: maxWidth,
        ),
      );
    }
    return ListView(
      reverse: true,
      padding: EdgeInsets.symmetric(
        vertical: 8,
        horizontal: width > 900 ? (width - 900) / 2 + 24 : 4,
      ),
      children: [
        ...items.reversed,
        if (win.hasMoreBefore)
          Center(
            child: Padding(
              padding: const EdgeInsets.only(top: 8),
              child: FilledButton.tonal(
                onPressed: _older,
                child: const Text('Load older messages'),
              ),
            ),
          ),
      ],
    );
  }

  Widget _composer(bool canSend, _ChatColors colors) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final reply = _replyTo;
    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(8, 4, 8, 8),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Expanded(
              child: Material(
                color: colors.theirs,
                elevation: 0.5,
                borderRadius: BorderRadius.circular(26),
                clipBehavior: Clip.antiAlias,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (reply != null)
                      Container(
                        margin: const EdgeInsets.fromLTRB(6, 6, 6, 0),
                        padding: const EdgeInsets.fromLTRB(10, 6, 0, 6),
                        decoration: BoxDecoration(
                          color: scheme.onSurface.withValues(alpha: 0.06),
                          border: Border(
                            left: BorderSide(color: scheme.primary, width: 4),
                          ),
                          borderRadius: BorderRadius.circular(18),
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Replying',
                                    style: theme.textTheme.labelMedium
                                        ?.copyWith(color: scheme.primary),
                                  ),
                                  Text(
                                    reply.plaintext,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ],
                              ),
                            ),
                            IconButton(
                              tooltip: 'Cancel reply',
                              icon: const Icon(Icons.close_rounded),
                              onPressed: () => setState(() => _replyTo = null),
                            ),
                          ],
                        ),
                      ),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        const SizedBox(width: 4),
                        Expanded(
                          child: Focus(
                            onKeyEvent: _onKey,
                            child: TextField(
                              controller: _text,
                              focusNode: _focus,
                              enabled: canSend,
                              minLines: 1,
                              maxLines: 6,
                              textCapitalization: TextCapitalization.sentences,
                              decoration: InputDecoration(
                                filled: false,
                                border: InputBorder.none,
                                contentPadding: const EdgeInsets.fromLTRB(
                                  14,
                                  14,
                                  4,
                                  14,
                                ),
                                hintText: canSend ? 'Message' : 'Connecting…',
                              ),
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(bottom: 2, right: 2),
                          child: IconButton(
                            tooltip: 'Send image',
                            icon: const Icon(Icons.photo_camera_back_outlined),
                            color: scheme.onSurfaceVariant,
                            onPressed: canSend ? _sendImage : null,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(width: 6),
            SizedBox.square(
              dimension: 50,
              child: IconButton.filled(
                tooltip: 'Send',
                icon: const Icon(Icons.send_rounded),
                onPressed: canSend ? _send : null,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = _ChatColors.of(theme.colorScheme);
    final win = _snapshot;
    // No snapshot or header.epoch == null: live authority is not there yet and every send
    // capability is false, so the composer follows capabilities rather than guessing.
    final canSend = win?.header.capabilities.canSend ?? false;
    final header = win?.header;
    final title = header == null
        ? 'Conversation'
        : presentationText(header.selected.title);
    final members = header?.memberCount;
    final status = header == null || header.epoch == null
        ? 'Connecting…'
        : members == null
        ? null
        : members == 1
        ? '1 member'
        : '$members members';
    return Scaffold(
      backgroundColor: colors.background,
      appBar: AppBar(
        automaticallyImplyLeading: !widget.embedded,
        titleSpacing: widget.embedded ? 16 : 0,
        toolbarHeight: 64,
        backgroundColor: theme.colorScheme.surfaceContainer,
        title: Row(
          children: [
            Avatar(
              name: title,
              seed: _group,
              image: avatarImage(widget.marmot, _ref, header?.avatarAsset),
              size: 40,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  if (status != null)
                    Text(
                      status,
                      maxLines: 1,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
      body: _error != null
          ? EmptyState(
              icon: Icons.error_outline_rounded,
              message: 'Could not open the conversation.\n$_error',
            )
          : !_ready
          ? const Center(child: CircularProgressIndicator())
          : Column(
              children: [
                Expanded(
                  child: win == null || win.messages.isEmpty
                      ? const EmptyState(
                          icon: Icons.waving_hand_outlined,
                          message: 'No messages yet. Say hello.',
                        )
                      : LayoutBuilder(
                          builder: (context, c) =>
                              _messages(win, c.maxWidth, colors),
                        ),
                ),
                _composer(canSend, colors),
              ],
            ),
    );
  }
}

/// The conversation's palette, from the app's colour scheme.
class _ChatColors {
  const _ChatColors({
    required this.background,
    required this.mine,
    required this.mineText,
    required this.theirs,
    required this.theirsText,
  });

  factory _ChatColors.of(ColorScheme s) => s.brightness == Brightness.dark
      ? _ChatColors(
          background: s.surfaceContainerLowest,
          mine: s.primaryContainer,
          mineText: s.onPrimaryContainer,
          theirs: s.surfaceContainerHigh,
          theirsText: s.onSurface,
        )
      : _ChatColors(
          background: Color.alphaBlend(
            s.primary.withValues(alpha: 0.05),
            s.surfaceContainer,
          ),
          mine: Color.alphaBlend(
            s.primary.withValues(alpha: 0.16),
            s.surfaceContainerLowest,
          ),
          mineText: s.onSurface,
          theirs: s.surfaceContainerLowest,
          theirsText: s.onSurface,
        );

  final Color background;
  final Color mine;
  final Color mineText;
  final Color theirs;
  final Color theirsText;
}

/// The small triangle on the first bubble of a run, pointing at the sender's side.
class _Tail extends CustomPainter {
  const _Tail({required this.color, required this.right});

  final Color color;
  final bool right;

  @override
  void paint(Canvas canvas, Size size) {
    final path = right
        ? (Path()
            ..moveTo(0, 0)
            ..lineTo(size.width, 0)
            ..lineTo(0, size.height)
            ..close())
        : (Path()
            ..moveTo(size.width, 0)
            ..lineTo(0, 0)
            ..lineTo(size.width, size.height)
            ..close());
    canvas.drawPath(path, Paint()..color = color);
  }

  @override
  bool shouldRepaint(_Tail old) => old.color != color || old.right != right;
}
