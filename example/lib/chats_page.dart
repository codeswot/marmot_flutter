import 'dart:async';

import 'package:flutter/material.dart';
import 'package:marmot_dart/marmot_dart.dart';

import 'conversation_page.dart';
import 'main.dart';

class ChatsPage extends StatefulWidget {
  const ChatsPage({super.key, required this.marmot, required this.account});

  final Marmot marmot;
  final AccountSummaryFfi account;

  @override
  State<ChatsPage> createState() => _ChatsPageState();
}

class _ChatsPageState extends State<ChatsPage> {
  final _rows = <String, ChatListRowFfi>{};
  StreamSubscription<ChatListSubscriptionUpdateFfi>? _sub;

  String get _ref => widget.account.label;

  @override
  void initState() {
    super.initState();
    _listen();
  }

  Future<void> _listen() async {
    final sub = await widget.marmot.subscribeChatList(
      accountRef: _ref,
      includeArchived: false,
    );
    if (!mounted) {
      sub.cancel();
      return;
    }
    // The subscription carries changes only: subscribed first, then the current rows are loaded.
    _sub = sub.watchUpdates().listen(
      (u) => setState(() {
        switch (u) {
          case ChatListSubscriptionUpdateFfi_Row(:final row):
            _rows[row.groupIdHex] = row;
          case ChatListSubscriptionUpdateFfi_RemoveRow(:final groupIdHex):
            _rows.remove(groupIdHex);
          case ChatListSubscriptionUpdateFfi_Snapshot(:final rows):
            _rows
              ..clear()
              ..addEntries(rows.map((r) => MapEntry(r.groupIdHex, r)));
        }
      }),
      onError: (Object e) {
        if (mounted) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text('$e')));
        }
      },
    );
    final current = await widget.marmot.chatList(
      accountRef: _ref,
      includeArchived: false,
    );
    if (!mounted) return;
    setState(() {
      for (final r in current) {
        _rows.putIfAbsent(r.groupIdHex, () => r);
      }
    });
  }

  @override
  void dispose() {
    _sub?.cancel();
    super.dispose();
  }

  Future<void> _newGroup() async {
    final name = TextEditingController(text: 'New group');
    final member = TextEditingController();
    final ok = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('New group'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: name,
              decoration: const InputDecoration(labelText: 'Name'),
            ),
            TextField(
              controller: member,
              decoration: const InputDecoration(labelText: 'Member npub'),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Create'),
          ),
        ],
      ),
    );
    if (ok != true || !mounted) return;
    await guarded(context, () async {
      final r = await widget.marmot.createGroup(
        accountRef: _ref,
        name: name.text,
        memberRefs: [member.text.trim()],
      );
      if (r.groupIdHex == null) {
        throw StateError('no group created: ${r.memberOutcomes}');
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final rows = _rows.values.toList()
      ..sort((a, b) => b.activitySortAt.compareTo(a.activitySortAt));
    return Scaffold(
      appBar: AppBar(title: Text('Chats: ${widget.account.label}')),
      body: ListView(
        children: [
          for (final r in rows)
            ListTile(
              title: Text(r.title.isEmpty ? r.groupName : r.title),
              subtitle: Text(
                r.pendingConfirmation
                    ? 'Invitation'
                    : (r.lastMessage?.plaintext ?? ''),
                maxLines: 1,
              ),
              onTap: r.pendingConfirmation
                  ? null
                  : () => Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => ConversationPage(
                          marmot: widget.marmot,
                          account: widget.account,
                          group: r,
                        ),
                      ),
                    ),
              trailing: r.pendingConfirmation
                  ? Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        TextButton(
                          onPressed: () => guarded(
                            context,
                            () => widget.marmot.acceptGroupInvite(
                              accountRef: _ref,
                              groupIdHex: r.groupIdHex,
                            ),
                          ),
                          child: const Text('Accept'),
                        ),
                        TextButton(
                          onPressed: () => guarded(
                            context,
                            () => widget.marmot.declineGroupInvite(
                              accountRef: _ref,
                              groupIdHex: r.groupIdHex,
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
