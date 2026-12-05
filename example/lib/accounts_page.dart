import 'package:material_ui/material_ui.dart';
import 'package:marmot_flutter/marmot_flutter.dart';

import 'chats_page.dart';
import 'main.dart';

class AccountsPage extends StatefulWidget {
  const AccountsPage({super.key, required this.marmot, required this.relay});

  final Marmot marmot;
  final String relay;

  @override
  State<AccountsPage> createState() => _AccountsPageState();
}

class _AccountsPageState extends State<AccountsPage> {
  final _nsec = TextEditingController();
  late Future<List<AccountSummaryFfi>> _accounts = widget.marmot.listAccounts();

  void _reload() {
    setState(() {
      _accounts = widget.marmot.listAccounts();
    });
  }

  List<String> get _relays => [widget.relay];

  @override
  void dispose() {
    _nsec.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Accounts')),
    body: Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(8),
          child: Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _nsec,
                  obscureText: true,
                  decoration: const InputDecoration(labelText: 'nsec'),
                ),
              ),
              TextButton(
                onPressed: () => guarded(context, () async {
                  await widget.marmot.login(
                    identity: _nsec.text.trim(),
                    defaultRelays: _relays,
                    bootstrapRelays: _relays,
                    inboxRelays: _relays,
                  );
                  _nsec.clear();
                  _reload();
                }),
                child: const Text('Log in'),
              ),
            ],
          ),
        ),
        Expanded(
          child: FutureBuilder<List<AccountSummaryFfi>>(
            future: _accounts,
            builder: (context, snap) {
              if (snap.hasError) return Center(child: Text('${snap.error}'));
              final accounts = (snap.data ?? [])
                  .where((a) => !a.signedOut)
                  .toList();
              return ListView(
                children: [
                  for (final a in accounts)
                    ListTile(
                      title: Text(a.label),
                      subtitle: Text(
                        a.accountIdHex,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      onTap: () => Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (context) => withMarmot(
                            context,
                            (marmot) => ChatsPage(marmot: marmot, account: a),
                          ),
                        ),
                      ),
                      trailing: IconButton(
                        tooltip: 'Sign out',
                        icon: const Icon(Icons.logout),
                        onPressed: () => guarded(context, () async {
                          await widget.marmot.signOut(
                            accountRef: a.label,
                            deleteKeyPackages: false,
                          );
                          _reload();
                        }),
                      ),
                    ),
                ],
              );
            },
          ),
        ),
      ],
    ),
    floatingActionButton: FloatingActionButton.extended(
      onPressed: () => guarded(context, () async {
        await widget.marmot.createIdentity(
          defaultRelays: _relays,
          bootstrapRelays: _relays,
          inboxRelays: _relays,
        );
        _reload();
      }),
      icon: const Icon(Icons.add),
      label: const Text('Create identity'),
    ),
  );
}
