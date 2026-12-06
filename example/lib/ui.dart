import 'dart:io' show Platform;

import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:marmot_flutter/marmot_flutter.dart';
import 'package:qr_flutter/qr_flutter.dart';

/// One pane below [wideLayout]; above it, the list and the conversation side by side.
const wideLayout = 720.0;
const listPaneWidth = 400.0;

final desktop = Platform.isMacOS || Platform.isWindows || Platform.isLinux;

/// mobile_scanner has no Windows or Linux camera support.
final canScan = Platform.isAndroid || Platform.isIOS || Platform.isMacOS;

ThemeData exampleTheme(Brightness brightness) {
  final scheme = ColorScheme.fromSeed(
    seedColor: const Color(0xFF2E7D5B),
    brightness: brightness,
  );
  return ThemeData(
    colorScheme: scheme,
    scaffoldBackgroundColor: scheme.surface,
    appBarTheme: AppBarTheme(
      backgroundColor: scheme.surface,
      surfaceTintColor: Colors.transparent,
      scrolledUnderElevation: 0,
    ),
    dividerTheme: DividerThemeData(color: scheme.outlineVariant, space: 1),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: scheme.surfaceContainerHigh,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(24),
        borderSide: BorderSide.none,
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
    ),
    snackBarTheme: const SnackBarThemeData(behavior: SnackBarBehavior.floating),
  );
}

/// Light text on a colour derived from [seed], so a name keeps its colour everywhere.
Color seedColor(String seed, Brightness brightness) => HSLColor.fromAHSL(
  1,
  (seed.hashCode % 360).abs().toDouble(),
  0.5,
  brightness == Brightness.dark ? 0.7 : 0.38,
).toColor();

/// A round picture, or the first letter of [name] on a colour from [seed] while there is none.
class Avatar extends StatelessWidget {
  const Avatar({
    super.key,
    required this.name,
    required this.seed,
    this.image,
    this.size = 40,
  });

  final String name;
  final String seed;
  final Future<Uint8List?>? image;
  final double size;

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    final hue = (seed.hashCode % 360).abs().toDouble();
    final letter = name.trim().isEmpty
        ? '?'
        : String.fromCharCode(name.trim().runes.first).toUpperCase();
    final initials = CircleAvatar(
      radius: size / 2,
      backgroundColor: HSLColor.fromAHSL(
        1,
        hue,
        0.45,
        dark ? 0.3 : 0.84,
      ).toColor(),
      child: Text(
        letter,
        style: TextStyle(
          color: HSLColor.fromAHSL(1, hue, 0.55, dark ? 0.88 : 0.26).toColor(),
          fontWeight: FontWeight.w600,
          fontSize: size * 0.42,
        ),
      ),
    );
    final image = this.image;
    if (image == null) return initials;
    return FutureBuilder<Uint8List?>(
      future: image,
      builder: (context, snap) {
        final bytes = snap.data;
        if (bytes == null) return initials;
        return ClipOval(
          child: Image.memory(
            bytes,
            width: size,
            height: size,
            fit: BoxFit.cover,
            gaplessPlayback: true,
            errorBuilder: (_, _, _) => initials,
          ),
        );
      },
    );
  }
}

final _pictures = <String, Future<Uint8List?>>{};

/// A kind:0 `picture`, fetched once per URL through upstream's dial-safe download.
Future<Uint8List?>? profilePicture(Marmot marmot, String? url) {
  if (url == null || url.isEmpty) return null;
  return _pictures.putIfAbsent(
    url,
    () => marmot
        .downloadProfileImage(url: url, maxBytes: 4 << 20)
        .then<Uint8List?>((b) => b, onError: (Object _) => null),
  );
}

final _assets = <String, Future<Uint8List?>>{};

/// The picture for an `avatarAsset` from a chat row, conversation header or identity, from
/// upstream's avatar cache. A missing image is requested; the window delivers new metadata once
/// it is fetched, and that metadata loads here under a new key.
Future<Uint8List?>? avatarImage(
  Marmot marmot,
  String accountRef,
  AvatarAssetFfi? asset,
) {
  if (asset == null) return null;
  final key =
      '$accountRef ${asset.target} ${asset.reference} ${asset.availability} ${asset.contentRevision}';
  return _assets.putIfAbsent(key, () async {
    bool usable(AvatarAvailabilityFfi a) =>
        a == AvatarAvailabilityFfi.ready || a == AvatarAvailabilityFfi.stale;
    try {
      var reference = usable(asset.availability) ? asset.reference : null;
      if (reference == null) {
        final [requested] = await marmot.requestAvatarAssets(
          accountRef: accountRef,
          targets: [asset.target],
        );
        if (!usable(requested.availability)) return null;
        reference = requested.reference;
        if (reference == null) return null;
      }
      final [read] = await marmot.readAvatarAssets(
        accountRef: accountRef,
        references: [reference],
        maxBytes: 16 << 20,
      );
      return read.bytes.isEmpty ? null : read.bytes;
    } catch (_) {
      return null;
    }
  });
}

/// An account with its npub and the kind:0 profile cached for it, if any.
class Identity {
  const Identity(this.account, this.npub, this.profile);

  final AccountSummaryFfi account;
  final String npub;
  final UserProfileMetadataFfi? profile;

  static Future<Identity> load(Marmot marmot, AccountSummaryFfi a) async =>
      Identity(
        a,
        await marmot.npub(accountIdHex: a.accountIdHex) ?? a.accountIdHex,
        await marmot.userProfile(accountIdHex: a.accountIdHex),
      );

  String get id => account.accountIdHex;

  /// The profile's display name, else its name.
  String? get name {
    for (final s in [profile?.displayName, profile?.name]) {
      if (s != null && s.trim().isNotEmpty) return s.trim();
    }
    return null;
  }

  /// The name when the profile has one, otherwise the npub.
  String get title => name ?? shortNpub(npub);

  /// The npub under a name; the account label under an npub.
  String get subtitle => name != null ? shortNpub(npub) : account.label;

  Widget avatar(Marmot marmot, {double size = 40}) => Avatar(
    name: name ?? account.label,
    seed: id,
    image: profilePicture(marmot, profile?.picture),
    size: size,
  );
}

/// `npub1abcdefg…uvwxyz`.
String shortNpub(String npub) => npub.length <= 24
    ? npub
    : '${npub.substring(0, 12)}…${npub.substring(npub.length - 8)}';

Future<void> copyText(BuildContext context, String text, String what) async {
  await Clipboard.setData(ClipboardData(text: text));
  if (!context.mounted) return;
  ScaffoldMessenger.of(
    context,
  ).showSnackBar(SnackBar(content: Text('$what copied')));
}

/// Shows the account's npub as a QR code with a copy button: a bottom sheet on phones, a dialog
/// on wider screens.
Future<void> showNpub(BuildContext context, Marmot marmot, Identity me) {
  final content = _NpubCard(marmot: marmot, me: me);
  if (MediaQuery.sizeOf(context).width < wideLayout) {
    return showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      isScrollControlled: true,
      builder: (_) => SafeArea(child: SingleChildScrollView(child: content)),
    );
  }
  return showDialog<void>(
    context: context,
    builder: (_) => Dialog(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 420),
        child: SingleChildScrollView(
          padding: const EdgeInsets.only(top: 24),
          child: content,
        ),
      ),
    ),
  );
}

class _NpubCard extends StatelessWidget {
  const _NpubCard({required this.marmot, required this.me});

  final Marmot marmot;
  final Identity me;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          me.avatar(marmot, size: 64),
          const SizedBox(height: 12),
          Text(
            me.name ?? 'Your npub',
            style: theme.textTheme.titleLarge,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 4),
          Text(
            'Scan this code from another device to add this account to a group.',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 20),
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              // A QR code needs a light quiet zone, in dark mode too.
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
            ),
            child: QrImageView(
              data: me.npub,
              size: 232,
              padding: EdgeInsets.zero,
              eyeStyle: const QrEyeStyle(
                eyeShape: QrEyeShape.circle,
                color: Color(0xFF14261D),
              ),
              dataModuleStyle: const QrDataModuleStyle(
                dataModuleShape: QrDataModuleShape.circle,
                color: Color(0xFF14261D),
              ),
            ),
          ),
          const SizedBox(height: 20),
          SelectableText(
            me.npub,
            textAlign: TextAlign.center,
            style: theme.textTheme.bodySmall?.copyWith(
              fontFamily: 'monospace',
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 16),
          FilledButton.icon(
            onPressed: () => copyText(context, me.npub, 'npub'),
            icon: const Icon(Icons.copy_rounded),
            label: const Text('Copy npub'),
          ),
        ],
      ),
    );
  }
}

/// `14:05` today, `Mon` this week, `12/3` before that. [seconds] is Unix time.
String shortTime(int seconds) {
  final t = DateTime.fromMillisecondsSinceEpoch(seconds * 1000);
  final now = DateTime.now();
  final today = DateTime(now.year, now.month, now.day);
  final day = DateTime(t.year, t.month, t.day);
  if (day == today) return clockTime(seconds);
  final days = today.difference(day).inDays;
  if (days == 1) return 'Yesterday';
  if (days < 7) {
    return const ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'][t.weekday -
        1];
  }
  return '${t.day}/${t.month}/${t.year % 100}';
}

/// `14:05`. [seconds] is Unix time.
String clockTime(int seconds) {
  final t = DateTime.fromMillisecondsSinceEpoch(seconds * 1000);
  return '${t.hour.toString().padLeft(2, '0')}:${t.minute.toString().padLeft(2, '0')}';
}

/// A centred icon, a line of text and an optional action, for empty and error states.
class EmptyState extends StatelessWidget {
  const EmptyState({
    super.key,
    required this.icon,
    required this.message,
    this.action,
  });

  final IconData icon;
  final String message;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 56, color: theme.colorScheme.outline),
            const SizedBox(height: 16),
            ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 360),
              child: Text(
                message,
                textAlign: TextAlign.center,
                style: theme.textTheme.bodyLarge?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ),
            if (action != null) ...[const SizedBox(height: 20), action!],
          ],
        ),
      ),
    );
  }
}
