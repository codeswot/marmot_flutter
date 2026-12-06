import 'dart:async';

import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:marmot_flutter/marmot_flutter.dart';

import 'conversation_page.dart';
import 'main.dart';
import 'scan_page.dart';
import 'ui.dart';

String presentationText(PresentationTextFfi t) => switch (t) {
  PresentationTextFfi_Literal(:final text) => text,
  PresentationTextFfi_UnnamedGroup() => 'Group',
  PresentationTextFfi_UnavailableConversation() => 'Unavailable conversation',
};

class ChatsPage extends StatefulWidget {
  const ChatsPage({
    super.key,
    required this.marmot,
    required this.me,
    this.accountButton,
  });

  final Marmot marmot;
  final Identity me;

  /// Opens account switching and the account's actions; shown at the end of the app bar.
  final Widget? accountButton;

  @override
  State<ChatsPage> createState() => _ChatsPageState();
}

class _ChatsPageState extends State<ChatsPage> {
  final _search = TextEditingController();
  ChatListWindowSubscription? _window;
  StreamSubscription<ChatListWindowSnapshotFfi>? _sub;
  ChatListWindowSnapshotFfi? _snapshot;
  bool _ready = false;
  int _reopens = 0;
  Object? _error;

  /// The conversation shown next to the list on wide screens.
  String? _selected;

  String get _ref => widget.me.id;

  @override
  void initState() {
    super.initState();
    _search.addListener(() => setState(() {}));
    _open();
  }

  void _fail(Object e) {
    if (!mounted) return;
    // Upstream: ChatPresentationNotReady is retryable. The stream ended, so reopen the window.
    if (e is MarmotKitError_ChatPresentationNotReady && _reopens++ < 3) {
      _closeWindow();
      _open();
      return;
    }
    setState(() => _error = e);
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('$e')));
  }

  /// Every window result replaces the whole list; an equal or older sequence (a command result and
  /// its stream echo can arrive in either order) is ignored.
  void _install(ChatListWindowSnapshotFfi s) {
    final cur = _snapshot;
    if (cur != null &&
        cur.subscriptionGeneration == s.subscriptionGeneration &&
        s.sequence <= cur.sequence) {
      return;
    }
    setState(() => _snapshot = s);
  }

  Future<void> _open() async {
    try {
      final window = await widget.marmot.openChatListWindow(
        accountRef: _ref,
        view: ChatListViewFfi.chats,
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
    _search.dispose();
    super.dispose();
  }

  Future<void> _newGroup() async {
    final input = await showDialog<(String, String)>(
      context: context,
      builder: (_) => _NewGroupDialog(marmot: widget.marmot),
    );
    if (input == null || !mounted) return;
    final (groupName, memberRef) = input;
    await guarded(context, () async {
      final r = await widget.marmot.createGroup(
        accountRef: _ref,
        name: groupName,
        memberRefs: [memberRef],
      );
      if (r.groupIdHex == null) {
        throw StateError('No group created: ${r.memberOutcomes}');
      }
    });
  }

  ConversationPage _conversation(
    Marmot marmot,
    String groupIdHex, {
    required bool embedded,
  }) => ConversationPage(
    key: ValueKey(groupIdHex),
    marmot: marmot,
    account: widget.me.account,
    groupIdHex: groupIdHex,
    embedded: embedded,
  );

  void _select(String groupIdHex, {required bool wide}) {
    if (wide) {
      setState(() => _selected = groupIdHex);
      return;
    }
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (context) => withMarmot(
          context,
          (marmot) => _conversation(marmot, groupIdHex, embedded: false),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    if (width < wideLayout) return _listPane(wide: false);
    final selected = _selected;
    return Scaffold(
      body: Row(
        children: [
          SizedBox(
            width: width >= 1100 ? listPaneWidth : 340,
            child: _listPane(wide: true),
          ),
          const VerticalDivider(width: 1),
          Expanded(
            child: selected == null
                ? _noChatSelected()
                : _conversation(widget.marmot, selected, embedded: true),
          ),
        ],
      ),
    );
  }

  Widget _noChatSelected() {
    final theme = Theme.of(context);
    return ColoredBox(
      color: theme.colorScheme.surfaceContainerLowest,
      child: EmptyState(
        icon: Icons.forum_outlined,
        message:
            'Pick a chat on the left, or start a group with someone\'s npub.',
        action: FilledButton.tonalIcon(
          onPressed: _newGroup,
          icon: const Icon(Icons.group_add_outlined),
          label: const Text('New group'),
        ),
      ),
    );
  }

  /// The account's name or npub, and the line under it.
  Widget _identity(ThemeData theme) {
    final me = widget.me;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          me.title,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w700,
          ),
        ),
        Text(
          me.subtitle,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: theme.textTheme.bodySmall?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
      ],
    );
  }

  Widget _listPane({required bool wide}) {
    final theme = Theme.of(context);
    final me = widget.me;
    final query = _search.text.trim().toLowerCase();
    final rows = [
      for (final p in _snapshot?.rows ?? const <PresentedChatRowFfi>[])
        if (query.isEmpty ||
            presentationText(
              p.presentation.title,
            ).toLowerCase().contains(query))
          p,
    ];
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 64,
        titleSpacing: 16,
        title: _identity(theme),
        actions: [
          if (wide)
            IconButton(
              tooltip: 'New group',
              icon: const Icon(Icons.add_comment_outlined),
              onPressed: _newGroup,
            ),
          IconButton(
            tooltip: 'Share npub',
            icon: const Icon(Icons.qr_code_rounded),
            onPressed: () => showNpub(context, widget.marmot, me),
          ),
          ?widget.accountButton,
          const SizedBox(width: 8),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 4, 12, 8),
            child: TextField(
              controller: _search,
              textInputAction: TextInputAction.search,
              decoration: InputDecoration(
                hintText: 'Search',
                isDense: true,
                prefixIcon: const Icon(Icons.search_rounded),
                suffixIcon: _search.text.isEmpty
                    ? null
                    : IconButton(
                        tooltip: 'Clear search',
                        icon: const Icon(Icons.close_rounded),
                        onPressed: _search.clear,
                      ),
              ),
            ),
          ),
          Expanded(
            child: _error != null
                ? EmptyState(
                    icon: Icons.error_outline_rounded,
                    message: 'Could not open the chat list.\n$_error',
                  )
                : !_ready
                ? const Center(child: CircularProgressIndicator())
                : rows.isEmpty
                ? EmptyState(
                    icon: query.isEmpty
                        ? Icons.forum_outlined
                        : Icons.search_off_rounded,
                    message: query.isEmpty
                        ? 'No chats yet. Start a group and invite someone by their npub.'
                        : 'No chats match "${_search.text.trim()}".',
                  )
                : ListView.builder(
                    padding: EdgeInsets.only(bottom: wide ? 8 : 88),
                    itemCount: rows.length,
                    itemBuilder: (context, i) => _row(rows[i], wide: wide),
                  ),
          ),
        ],
      ),
      floatingActionButton: wide
          ? null
          : FloatingActionButton(
              onPressed: _newGroup,
              tooltip: 'New group',
              child: const Icon(Icons.add_comment_rounded),
            ),
    );
  }

  Widget _row(PresentedChatRowFfi p, {required bool wide}) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final row = p.row;
    final title = presentationText(p.presentation.title);
    final last = row.lastMessage;
    final invite = row.pendingConfirmation;
    final unread = row.hasUnread && !invite;
    final selected = wide && _selected == row.groupIdHex;
    final muted = scheme.onSurfaceVariant;

    final String preview;
    if (invite) {
      preview = 'Invited you to join';
    } else if (p.preview case SelectedChatPreviewFfi_Draft(:final draft)) {
      preview = 'Draft: ${draft.text}';
    } else if (last == null) {
      preview = '';
    } else if (last.deleted) {
      preview = 'Message deleted';
    } else {
      final body = last.plaintext.isNotEmpty
          ? last.plaintext
          : last.attachmentKind != null
          ? 'Photo'
          : '';
      final who = last.sender == _ref
          ? null
          : row.conversationKind == ChatConversationKindFfi.group
          ? last.senderDisplayName
          : null;
      preview = who == null ? body : '$who: $body';
    }

    final IconData? sent = last == null || last.sender != _ref
        ? null
        : switch (last.deliveryState) {
            ChatListMessageDeliveryStateFfi.pending => Icons.schedule_rounded,
            ChatListMessageDeliveryStateFfi.delivered => Icons.done_rounded,
            ChatListMessageDeliveryStateFfi.failed =>
              Icons.error_outline_rounded,
            ChatListMessageDeliveryStateFfi.notApplicable => null,
          };

    return Material(
      color: selected ? scheme.surfaceContainerHighest : Colors.transparent,
      child: InkWell(
        onTap: invite ? null : () => _select(row.groupIdHex, wide: wide),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 10, 16, 10),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Avatar(
                name: title,
                seed: row.groupIdHex,
                image: avatarImage(widget.marmot, _ref, p.avatarAsset),
                size: 52,
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            title,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: theme.textTheme.titleMedium?.copyWith(
                              fontWeight: unread
                                  ? FontWeight.w700
                                  : FontWeight.w500,
                            ),
                          ),
                        ),
                        if (last != null && !invite)
                          Text(
                            shortTime(last.timelineAt),
                            style: theme.textTheme.labelSmall?.copyWith(
                              color: unread ? scheme.primary : muted,
                              fontWeight: unread ? FontWeight.w700 : null,
                            ),
                          ),
                      ],
                    ),
                    const SizedBox(height: 3),
                    Row(
                      children: [
                        if (sent != null) ...[
                          Icon(
                            sent,
                            size: 16,
                            color:
                                last?.deliveryState ==
                                    ChatListMessageDeliveryStateFfi.failed
                                ? scheme.error
                                : muted,
                          ),
                          const SizedBox(width: 3),
                        ],
                        Expanded(
                          child: Text(
                            preview,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: theme.textTheme.bodyMedium?.copyWith(
                              color: invite
                                  ? scheme.primary
                                  : unread
                                  ? scheme.onSurface
                                  : muted,
                            ),
                          ),
                        ),
                        if (unread && row.unreadCount > 0)
                          Container(
                            margin: const EdgeInsets.only(left: 8),
                            constraints: const BoxConstraints(minWidth: 22),
                            padding: const EdgeInsets.symmetric(
                              horizontal: 6,
                              vertical: 2,
                            ),
                            decoration: BoxDecoration(
                              color: scheme.primary,
                              borderRadius: BorderRadius.circular(11),
                            ),
                            child: Text(
                              '${row.unreadCount}',
                              textAlign: TextAlign.center,
                              style: theme.textTheme.labelSmall?.copyWith(
                                color: scheme.onPrimary,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                      ],
                    ),
                    if (invite)
                      Padding(
                        padding: const EdgeInsets.only(top: 8),
                        child: Row(
                          children: [
                            FilledButton(
                              onPressed: () => guarded(
                                context,
                                () => widget.marmot.acceptGroupInvite(
                                  accountRef: _ref,
                                  groupIdHex: row.groupIdHex,
                                ),
                              ),
                              child: const Text('Accept'),
                            ),
                            const SizedBox(width: 8),
                            OutlinedButton(
                              onPressed: () => guarded(
                                context,
                                () => widget.marmot.declineGroupInvite(
                                  accountRef: _ref,
                                  groupIdHex: row.groupIdHex,
                                ),
                              ),
                              child: const Text('Decline'),
                            ),
                          ],
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Owns its controllers, so they are disposed only after the dialog's exit animation.
class _NewGroupDialog extends StatefulWidget {
  const _NewGroupDialog({required this.marmot});

  final Marmot marmot;

  @override
  State<_NewGroupDialog> createState() => _NewGroupDialogState();
}

class _NewGroupDialogState extends State<_NewGroupDialog> {
  final _name = TextEditingController(text: 'New group');
  final _member = TextEditingController();
  String? _memberError;

  @override
  void dispose() {
    _name.dispose();
    _member.dispose();
    super.dispose();
  }

  Future<void> _paste() async {
    final text = (await Clipboard.getData(Clipboard.kTextPlain))?.text;
    if (text != null && mounted) {
      setState(() {
        _member.text = text.trim();
        _memberError = null;
      });
    }
  }

  Future<void> _scan() async {
    final npub = await scanNpub(context, widget.marmot);
    if (npub != null && mounted) {
      setState(() {
        _member.text = npub;
        _memberError = null;
      });
    }
  }

  /// Accepts anything upstream reads as a public key (npub, nprofile, `nostr:` URI, hex).
  Future<void> _create() async {
    final ref = _member.text.trim();
    final hex = ref.isEmpty
        ? null
        : await widget.marmot.accountIdHex(reference: ref);
    if (!mounted) return;
    if (hex == null) {
      setState(() => _memberError = 'Enter or scan an npub');
      return;
    }
    Navigator.pop(context, (_name.text.trim(), hex));
  }

  @override
  Widget build(BuildContext context) => AlertDialog(
    title: const Text('New group'),
    content: SizedBox(
      width: 400,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            controller: _name,
            textCapitalization: TextCapitalization.sentences,
            decoration: const InputDecoration(labelText: 'Name'),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _member,
            onChanged: (_) {
              if (_memberError != null) setState(() => _memberError = null);
            },
            decoration: InputDecoration(
              labelText: 'Member npub',
              errorText: _memberError,
              suffixIcon: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (canScan)
                    IconButton(
                      tooltip: 'Scan QR code',
                      icon: const Icon(Icons.qr_code_scanner_rounded),
                      onPressed: _scan,
                    ),
                  IconButton(
                    tooltip: 'Paste',
                    icon: const Icon(Icons.content_paste_rounded),
                    onPressed: _paste,
                  ),
                  const SizedBox(width: 4),
                ],
              ),
            ),
            onSubmitted: (_) => _create(),
          ),
        ],
      ),
    ),
    actions: [
      TextButton(
        onPressed: () => Navigator.pop(context),
        child: const Text('Cancel'),
      ),
      FilledButton(onPressed: _create, child: const Text('Create')),
    ],
  );
}
