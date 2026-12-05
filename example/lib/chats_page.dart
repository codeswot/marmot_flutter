import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:marmot_flutter/marmot_flutter.dart';

import 'conversation_page.dart';
import 'main.dart';

String presentationText(PresentationTextFfi t) => switch (t) {
  PresentationTextFfi_Literal(:final text) => text,
  PresentationTextFfi_UnnamedGroup() => 'Group',
  PresentationTextFfi_UnavailableConversation() => 'Unavailable conversation',
};

class ChatsPage extends StatefulWidget {
  const ChatsPage({super.key, required this.marmot, required this.account});

  final Marmot marmot;
  final AccountSummaryFfi account;

  @override
  State<ChatsPage> createState() => _ChatsPageState();
}

class _ChatsPageState extends State<ChatsPage> {
  ChatListWindowSubscription? _window;
  StreamSubscription<ChatListWindowSnapshotFfi>? _sub;
  ChatListWindowSnapshotFfi? _snapshot;
  bool _ready = false;
  int _reopens = 0;
  Object? _error;

  String get _ref => widget.account.accountIdHex;

  @override
  void initState() {
    super.initState();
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
    super.dispose();
  }

  Future<void> _newGroup() async {
    final input = await showDialog<(String, String)>(
      context: context,
      builder: (_) => const _NewGroupDialog(),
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
        throw StateError('no group created: ${r.memberOutcomes}');
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final rows = _snapshot?.rows ?? const <PresentedChatRowFfi>[];
    return Scaffold(
      appBar: AppBar(title: Text('Chats: ${widget.account.label}')),
      body: _error != null
          ? Center(child: Text('Could not open the chat list: $_error'))
          : !_ready
          ? const Center(child: CircularProgressIndicator())
          : rows.isEmpty
          ? const Center(child: Text('No chats yet'))
          : ListView(
              children: [
                for (final p in rows)
                  ListTile(
                    title: Text(presentationText(p.presentation.title)),
                    subtitle: Text(
                      p.row.pendingConfirmation
                          ? 'Invitation'
                          : (p.row.lastMessage?.plaintext ?? ''),
                      maxLines: 1,
                    ),
                    onTap: p.row.pendingConfirmation
                        ? null
                        : () => Navigator.of(context).push(
                            MaterialPageRoute<void>(
                              builder: (context) => withMarmot(
                                context,
                                (marmot) => ConversationPage(
                                  marmot: marmot,
                                  account: widget.account,
                                  groupIdHex: p.row.groupIdHex,
                                ),
                              ),
                            ),
                          ),
                    trailing: p.row.pendingConfirmation
                        ? Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              TextButton(
                                onPressed: () => guarded(
                                  context,
                                  () => widget.marmot.acceptGroupInvite(
                                    accountRef: _ref,
                                    groupIdHex: p.row.groupIdHex,
                                  ),
                                ),
                                child: const Text('Accept'),
                              ),
                              TextButton(
                                onPressed: () => guarded(
                                  context,
                                  () => widget.marmot.declineGroupInvite(
                                    accountRef: _ref,
                                    groupIdHex: p.row.groupIdHex,
                                  ),
                                ),
                                child: const Text('Decline'),
                              ),
                            ],
                          )
                        : null,
                  ),
              ],
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: _newGroup,
        tooltip: 'New group',
        child: const Icon(Icons.group_add),
      ),
    );
  }
}

/// Owns its controllers, so they are disposed only after the dialog's exit animation.
class _NewGroupDialog extends StatefulWidget {
  const _NewGroupDialog();

  @override
  State<_NewGroupDialog> createState() => _NewGroupDialogState();
}

class _NewGroupDialogState extends State<_NewGroupDialog> {
  final _name = TextEditingController(text: 'New group');
  final _member = TextEditingController();

  @override
  void dispose() {
    _name.dispose();
    _member.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AlertDialog(
    title: const Text('New group'),
    content: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        TextField(
          controller: _name,
          decoration: const InputDecoration(labelText: 'Name'),
        ),
        TextField(
          controller: _member,
          decoration: const InputDecoration(labelText: 'Member npub'),
        ),
      ],
    ),
    actions: [
      TextButton(
        onPressed: () => Navigator.pop(context),
        child: const Text('Cancel'),
      ),
      TextButton(
        onPressed: () =>
            Navigator.pop(context, (_name.text, _member.text.trim())),
        child: const Text('Create'),
      ),
    ],
  );
}
