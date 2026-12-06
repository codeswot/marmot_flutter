import 'dart:io';

import 'package:material_ui/material_ui.dart';
import 'package:marmot_flutter/marmot_flutter.dart';

import 'chats_page.dart';
import 'main.dart';
import 'ui.dart';

/// The app's home: the chats of the active account. Wide windows list every account in a side
/// rail; phones switch accounts from the avatar at the top right. The last account shown is
/// remembered across launches.
class AccountsPage extends StatefulWidget {
  const AccountsPage({
    super.key,
    required this.marmot,
    required this.relay,
    required this.lastAccountFile,
  });

  final Marmot marmot;
  final String relay;
  final String lastAccountFile;

  @override
  State<AccountsPage> createState() => _AccountsPageState();
}

class _AccountsPageState extends State<AccountsPage> {
  late Future<List<Identity>> _accounts = _load();

  /// The active account's id; the first account when unset or signed out.
  String? _active;

  File get _lastAccount => File(widget.lastAccountFile);

  @override
  void initState() {
    super.initState();
    _refreshProfiles();
  }

  Future<List<Identity>> _load() async {
    if (_active == null && await _lastAccount.exists()) {
      _active = (await _lastAccount.readAsString()).trim();
    }
    final all = await widget.marmot.listAccounts();
    return [
      for (final a in all.where((a) => !a.signedOut))
        await Identity.load(widget.marmot, a),
    ];
  }

  void _reload() {
    setState(() {
      _accounts = _load();
    });
  }

  void _activate(String accountIdHex) {
    setState(() => _active = accountIdHex);
    _lastAccount.writeAsString(accountIdHex).ignore();
  }

  /// Fetches each account's published profile, then shows what arrived. An account that has
  /// published none, or a relay that can't be reached, keeps what is cached.
  Future<void> _refreshProfiles() async {
    try {
      final all = await widget.marmot.listAccounts();
      await Future.wait([
        for (final a in all.where((a) => !a.signedOut))
          widget.marmot
              .refreshProfile(accountIdHex: a.accountIdHex, relays: _relays)
              .catchError((Object _) {}),
      ]);
    } catch (_) {
      return; // the page shows its own error
    }
    if (mounted) _reload();
  }

  List<String> get _relays => [widget.relay];

  Future<void> _create() => guarded(context, () async {
    final a = await widget.marmot.createIdentity(
      defaultRelays: _relays,
      bootstrapRelays: _relays,
      inboxRelays: _relays,
    );
    _activate(a.accountIdHex);
    _reload();
  });

  Future<void> _login() async {
    final nsec = await showDialog<String>(
      context: context,
      builder: (_) => const _LoginDialog(),
    );
    if (nsec == null || nsec.isEmpty || !mounted) return;
    await guarded(context, () async {
      final a = await widget.marmot.login(
        identity: nsec,
        defaultRelays: _relays,
        bootstrapRelays: _relays,
        inboxRelays: _relays,
      );
      _activate(a.accountIdHex);
      _reload();
      await _refreshProfiles();
    });
  }

  Future<void> _editProfile(Identity me) async {
    final profile = await showDialog<UserProfileMetadataFfi>(
      context: context,
      builder: (_) => _ProfileDialog(me.profile),
    );
    if (profile == null || !mounted) return;
    await guarded(context, () async {
      await widget.marmot.publishUserProfile(
        accountRef: me.id,
        profile: profile,
        defaultRelays: _relays,
        bootstrapRelays: _relays,
      );
      _reload();
    });
  }

  Future<void> _signOut(Identity me) => guarded(context, () async {
    await widget.marmot.signOut(accountRef: me.id, deleteKeyPackages: false);
    _reload();
  });

  /// Edit profile, copy npub and sign out, for the active account.
  List<PopupMenuEntry<void Function()>> _accountMenu(Identity me) => [
    PopupMenuItem(
      value: () => _editProfile(me),
      child: const ListTile(
        leading: Icon(Icons.edit_outlined),
        title: Text('Edit profile'),
      ),
    ),
    PopupMenuItem(
      value: () => copyText(context, me.npub, 'npub'),
      child: const ListTile(
        leading: Icon(Icons.copy_rounded),
        title: Text('Copy npub'),
      ),
    ),
    PopupMenuItem(
      value: () => _signOut(me),
      child: const ListTile(
        leading: Icon(Icons.logout_rounded),
        title: Text('Sign out'),
      ),
    ),
  ];

  @override
  Widget build(BuildContext context) => FutureBuilder<List<Identity>>(
    future: _accounts,
    builder: (context, snap) {
      if (snap.hasError) {
        return Scaffold(
          body: EmptyState(
            icon: Icons.error_outline_rounded,
            message: '${snap.error}',
          ),
        );
      }
      final accounts = snap.data;
      if (accounts == null) {
        return const Scaffold(body: Center(child: CircularProgressIndicator()));
      }
      if (accounts.isEmpty) return _welcome();
      final me = accounts.firstWhere(
        (a) => a.id == _active,
        orElse: () => accounts.first,
      );
      final chats = ChatsPage(
        key: ValueKey('chats ${me.id}'),
        marmot: widget.marmot,
        me: me,
        accountButton: _accountButton(accounts, me),
      );
      if (MediaQuery.sizeOf(context).width < wideLayout) return chats;
      return Scaffold(
        body: Row(
          children: [
            _rail(accounts, me),
            const VerticalDivider(width: 1),
            Expanded(child: chats),
          ],
        ),
      );
    },
  );

  Widget _welcome() {
    final theme = Theme.of(context);
    return Scaffold(
      backgroundColor: theme.colorScheme.surfaceContainerLow,
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Card(
            elevation: 0,
            color: theme.colorScheme.surface,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(32, 36, 32, 28),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 380),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.forum_rounded,
                      size: 56,
                      color: theme.colorScheme.primary,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'Marmot',
                      style: theme.textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Create an identity or log in with an nsec to start chatting.',
                      textAlign: TextAlign.center,
                      style: theme.textTheme.bodyLarge?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(height: 28),
                    SizedBox(
                      width: double.infinity,
                      child: FilledButton.icon(
                        onPressed: _create,
                        icon: const Icon(Icons.person_add_alt_1_rounded),
                        label: const Text('Create identity'),
                      ),
                    ),
                    const SizedBox(height: 8),
                    SizedBox(
                      width: double.infinity,
                      child: OutlinedButton.icon(
                        onPressed: _login,
                        icon: const Icon(Icons.key_rounded),
                        label: const Text('Log in with nsec'),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  /// The active account's avatar: on phones it opens the account sheet; on wide windows, where
  /// the rail switches accounts, it opens the account menu.
  Widget _accountButton(List<Identity> accounts, Identity me) {
    if (MediaQuery.sizeOf(context).width >= wideLayout) {
      return PopupMenuButton<void Function()>(
        tooltip: 'Account',
        onSelected: (action) => action(),
        itemBuilder: (_) => _accountMenu(me),
        child: Padding(
          padding: const EdgeInsets.all(6),
          child: me.avatar(widget.marmot, size: 36),
        ),
      );
    }
    return IconButton(
      tooltip: 'Accounts',
      onPressed: () => _accountSheet(accounts, me),
      icon: me.avatar(widget.marmot, size: 34),
    );
  }

  /// Every account, the active one checked, then adding one and the active account's actions.
  Future<void> _accountSheet(List<Identity> accounts, Identity me) =>
      showModalBottomSheet<void>(
        context: context,
        showDragHandle: true,
        isScrollControlled: true,
        builder: (sheet) {
          void run(void Function() action) {
            Navigator.pop(sheet);
            action();
          }

          final theme = Theme.of(sheet);
          return SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.only(bottom: 8),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(24, 0, 24, 8),
                    child: Text('Accounts', style: theme.textTheme.titleMedium),
                  ),
                  for (final a in accounts)
                    ListTile(
                      key: ValueKey(a.id),
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 24,
                      ),
                      leading: a.avatar(widget.marmot, size: 44),
                      title: Text(
                        a.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(fontWeight: FontWeight.w600),
                      ),
                      subtitle: Text(
                        a.subtitle,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      trailing: a.id == me.id
                          ? Icon(
                              Icons.check_circle_rounded,
                              color: theme.colorScheme.primary,
                            )
                          : null,
                      onTap: () => run(() => _activate(a.id)),
                    ),
                  ListTile(
                    contentPadding: const EdgeInsets.symmetric(horizontal: 24),
                    leading: const Icon(Icons.person_add_alt_1_rounded),
                    title: const Text('Create identity'),
                    onTap: () => run(_create),
                  ),
                  ListTile(
                    contentPadding: const EdgeInsets.symmetric(horizontal: 24),
                    leading: const Icon(Icons.key_rounded),
                    title: const Text('Log in with nsec'),
                    onTap: () => run(_login),
                  ),
                  const Divider(height: 24),
                  ListTile(
                    contentPadding: const EdgeInsets.symmetric(horizontal: 24),
                    leading: const Icon(Icons.qr_code_rounded),
                    title: const Text('Share npub'),
                    onTap: () =>
                        run(() => showNpub(context, widget.marmot, me)),
                  ),
                  ListTile(
                    contentPadding: const EdgeInsets.symmetric(horizontal: 24),
                    leading: const Icon(Icons.edit_outlined),
                    title: const Text('Edit profile'),
                    onTap: () => run(() => _editProfile(me)),
                  ),
                  ListTile(
                    contentPadding: const EdgeInsets.symmetric(horizontal: 24),
                    leading: const Icon(Icons.copy_rounded),
                    title: const Text('Copy npub'),
                    onTap: () => run(() => copyText(context, me.npub, 'npub')),
                  ),
                  ListTile(
                    contentPadding: const EdgeInsets.symmetric(horizontal: 24),
                    leading: const Icon(Icons.logout_rounded),
                    title: const Text('Sign out'),
                    onTap: () => run(() => _signOut(me)),
                  ),
                ],
              ),
            ),
          );
        },
      );

  /// Every account, the active one marked, and adding one below them.
  Widget _rail(List<Identity> accounts, Identity me) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      width: 72,
      color: scheme.surfaceContainer,
      child: SafeArea(
        child: ListView(
          padding: const EdgeInsets.symmetric(vertical: 12),
          children: [
            for (final a in accounts) _railAccount(a, active: a.id == me.id),
            const SizedBox(height: 4),
            Center(
              child: PopupMenuButton<void Function()>(
                tooltip: 'Add account',
                onSelected: (action) => action(),
                icon: const Icon(Icons.add_rounded),
                style: IconButton.styleFrom(
                  backgroundColor: scheme.surfaceContainerHighest,
                  fixedSize: const Size(44, 44),
                ),
                itemBuilder: (_) => [
                  PopupMenuItem(
                    value: _create,
                    child: const ListTile(
                      leading: Icon(Icons.person_add_alt_1_rounded),
                      title: Text('Create identity'),
                    ),
                  ),
                  PopupMenuItem(
                    value: _login,
                    child: const ListTile(
                      leading: Icon(Icons.key_rounded),
                      title: Text('Log in with nsec'),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// An account's avatar with a bar on the left when it is the active one.
  Widget _railAccount(Identity a, {required bool active}) {
    final scheme = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          AnimatedContainer(
            duration: const Duration(milliseconds: 150),
            width: 4,
            height: active ? 36 : 0,
            decoration: BoxDecoration(
              color: scheme.primary,
              borderRadius: const BorderRadius.horizontal(
                right: Radius.circular(4),
              ),
            ),
          ),
          Expanded(
            child: Center(
              child: Tooltip(
                message: a.title,
                waitDuration: const Duration(milliseconds: 400),
                child: InkWell(
                  customBorder: const CircleBorder(),
                  onTap: active ? null : () => _activate(a.id),
                  child: Container(
                    padding: const EdgeInsets.all(2),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: active ? scheme.primary : Colors.transparent,
                        width: 2,
                      ),
                    ),
                    child: a.avatar(widget.marmot, size: 40),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(width: 4),
        ],
      ),
    );
  }
}

/// Owns its controller, so it is disposed only after the dialog's exit animation.
class _LoginDialog extends StatefulWidget {
  const _LoginDialog();

  @override
  State<_LoginDialog> createState() => _LoginDialogState();
}

class _LoginDialogState extends State<_LoginDialog> {
  final _nsec = TextEditingController();

  @override
  void dispose() {
    _nsec.dispose();
    super.dispose();
  }

  void _submit() => Navigator.pop(context, _nsec.text.trim());

  @override
  Widget build(BuildContext context) => AlertDialog(
    title: const Text('Log in with nsec'),
    content: SizedBox(
      width: 400,
      child: TextField(
        controller: _nsec,
        autofocus: true,
        obscureText: true,
        decoration: const InputDecoration(hintText: 'nsec1…'),
        onSubmitted: (_) => _submit(),
      ),
    ),
    actions: [
      TextButton(
        onPressed: () => Navigator.pop(context),
        child: const Text('Cancel'),
      ),
      FilledButton(onPressed: _submit, child: const Text('Log in')),
    ],
  );
}

/// Edits the display name and picture URL; every other profile field is kept.
class _ProfileDialog extends StatefulWidget {
  const _ProfileDialog(this.profile);

  final UserProfileMetadataFfi? profile;

  @override
  State<_ProfileDialog> createState() => _ProfileDialogState();
}

class _ProfileDialogState extends State<_ProfileDialog> {
  late final _name = TextEditingController(
    text: widget.profile?.displayName ?? widget.profile?.name,
  );
  late final _picture = TextEditingController(text: widget.profile?.picture);

  @override
  void dispose() {
    _name.dispose();
    _picture.dispose();
    super.dispose();
  }

  void _save() {
    String? value(TextEditingController c) =>
        c.text.trim().isEmpty ? null : c.text.trim();
    final current = widget.profile ?? const UserProfileMetadataFfi();
    Navigator.pop(
      context,
      current.copyWith(displayName: value(_name), picture: value(_picture)),
    );
  }

  @override
  Widget build(BuildContext context) => AlertDialog(
    title: const Text('Edit profile'),
    content: SizedBox(
      width: 400,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            controller: _name,
            autofocus: true,
            textCapitalization: TextCapitalization.words,
            decoration: const InputDecoration(labelText: 'Display name'),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _picture,
            keyboardType: TextInputType.url,
            decoration: const InputDecoration(
              labelText: 'Picture URL',
              hintText: 'https://…',
            ),
            onSubmitted: (_) => _save(),
          ),
        ],
      ),
    ),
    actions: [
      TextButton(
        onPressed: () => Navigator.pop(context),
        child: const Text('Cancel'),
      ),
      FilledButton(onPressed: _save, child: const Text('Publish')),
    ],
  );
}
