import 'dart:async';
import 'dart:typed_data';

import 'package:file_picker/file_picker.dart';
import 'package:material_ui/material_ui.dart';
import 'package:marmot_flutter/marmot_flutter.dart';

import 'chats_page.dart' show presentationText;
import 'main.dart';

class ConversationPage extends StatefulWidget {
  const ConversationPage({
    super.key,
    required this.marmot,
    required this.account,
    required this.groupIdHex,
  });

  final Marmot marmot;
  final AccountSummaryFfi account;
  final String groupIdHex;

  @override
  State<ConversationPage> createState() => _ConversationPageState();
}

class _ConversationPageState extends State<ConversationPage> {
  final _text = TextEditingController();
  final _images = <String, Future<MediaDownloadResultFfi>>{};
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
    final picked = await FilePicker.platform.pickFiles(type: FileType.image);
    final file = picked?.files.single;
    if (file == null || file.path == null) return;
    final ext = file.extension?.toLowerCase() ?? 'png';
    final uploaded = await widget.marmot.uploadMediaFiles(
      accountRef: _ref,
      groupIdHex: _group,
      request: MediaFileUploadRequestFfi(
        attachments: [
          MediaFileUploadAttachmentRequestFfi(
            sourcePath: file.path!,
            fileName: file.name,
            mediaType: 'image/${ext == 'jpg' ? 'jpeg' : ext}',
          ),
        ],
        send: false,
      ),
      control: await MediaFileTransferControlFfi.newInstance(),
    );
    await widget.marmot.sendTaggedMedia(
      accountRef: _ref,
      groupIdHex: _group,
      attachments: [for (final a in uploaded.attachments) a.reference],
      tags: const [],
    );
  });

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

  Widget _media(TimelineMessageRecordFfi m) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      for (final o in m.media)
        if (o case MediaAttachmentOutcomeFfi_Accepted(
          :final reference,
        ) when reference.mediaType.startsWith('image/'))
          FutureBuilder<MediaDownloadResultFfi>(
            future: _images.putIfAbsent(
              '${m.messageIdHex}/${reference.ciphertextSha256}',
              () => widget.marmot.downloadMedia(
                accountRef: _ref,
                groupIdHex: _group,
                reference: reference,
              ),
            ),
            builder: (context, snap) {
              if (snap.hasError) return Text('image failed: ${snap.error}');
              final Uint8List? bytes = snap.data?.plaintext;
              return bytes == null
                  ? const LinearProgressIndicator()
                  : Image.memory(bytes, height: 200);
            },
          ),
    ],
  );

  Widget _message(
    ConversationMessageFfi cm,
    Map<String, ConversationIdentityFfi> identities,
  ) {
    final m = cm.timeline;
    final mine = m.direction == 'sent';
    final sender = identities[m.sender]?.displayName;
    return Align(
      alignment: mine ? Alignment.centerRight : Alignment.centerLeft,
      child: Card(
        color: mine ? Theme.of(context).colorScheme.primaryContainer : null,
        child: InkWell(
          onLongPress: () => setState(() => _replyTo = m),
          child: Padding(
            padding: const EdgeInsets.all(8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (!mine && sender != null)
                  Text(sender, style: Theme.of(context).textTheme.labelSmall),
                if (m.replyPreview != null)
                  Text(
                    '> ${m.replyPreview!.plaintext}',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                _media(m),
                if (m.plaintext.isNotEmpty) Text(m.plaintext),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    for (final r in cm.references.reactions.items)
                      Padding(
                        padding: const EdgeInsets.only(right: 4),
                        child: Text(
                          '${r.emoji} ${r.count}${r.viewerReacted ? ' (you)' : ''}',
                        ),
                      ),
                    IconButton(
                      tooltip: 'React',
                      visualDensity: VisualDensity.compact,
                      icon: const Icon(Icons.thumb_up_outlined, size: 16),
                      onPressed: () => guarded(
                        context,
                        () => widget.marmot.reactToMessage(
                          accountRef: _ref,
                          groupIdHex: _group,
                          targetMessageId: m.messageIdHex,
                          emoji: '👍',
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final win = _snapshot;
    // No snapshot or header.epoch == null: live authority is not there yet and every send
    // capability is false, so the composer follows capabilities rather than guessing.
    final canSend = win?.header.capabilities.canSend ?? false;
    final identities = {
      for (final i in win?.identities ?? const <ConversationIdentityFfi>[])
        i.accountIdHex: i,
    };
    return Scaffold(
      appBar: AppBar(
        title: Text(
          win == null
              ? 'Conversation'
              : presentationText(win.header.selected.title),
        ),
      ),
      body: _error != null
          ? Center(child: Text('Could not open the conversation: $_error'))
          : !_ready
          ? const Center(child: CircularProgressIndicator())
          : Column(
              children: [
                if (win != null && win.header.epoch == null)
                  const LinearProgressIndicator(),
                Expanded(
                  child: win == null || win.messages.isEmpty
                      ? const Center(child: Text('No messages yet'))
                      : ListView(
                          children: [
                            if (win.hasMoreBefore)
                              TextButton(
                                onPressed: _older,
                                child: const Text('Load older'),
                              ),
                            for (final m in win.messages)
                              _message(m, identities),
                          ],
                        ),
                ),
                if (_replyTo != null)
                  ListTile(
                    dense: true,
                    title: Text(
                      'Replying to: ${_replyTo!.plaintext}',
                      maxLines: 1,
                    ),
                    trailing: IconButton(
                      icon: const Icon(Icons.close),
                      onPressed: () => setState(() => _replyTo = null),
                    ),
                  ),
                Padding(
                  padding: const EdgeInsets.all(8),
                  child: Row(
                    children: [
                      IconButton(
                        tooltip: 'Send image',
                        icon: const Icon(Icons.image),
                        onPressed: canSend ? _sendImage : null,
                      ),
                      Expanded(
                        child: TextField(
                          controller: _text,
                          enabled: canSend,
                          decoration: InputDecoration(
                            hintText: canSend ? 'Message' : 'Cannot send yet',
                          ),
                          onSubmitted: (_) => _send(),
                        ),
                      ),
                      IconButton(
                        tooltip: 'Send',
                        icon: const Icon(Icons.send),
                        onPressed: canSend ? _send : null,
                      ),
                    ],
                  ),
                ),
              ],
            ),
    );
  }
}
