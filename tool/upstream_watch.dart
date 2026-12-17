// What tool/check_upstream.dart decides, apart from the GitHub calls: the
// WhatsApp Web version as whatsmeow's Go and this repo's Dart write it,
// which Baileys releases are newer than the one the tests run, and the text
// of the three issues it keeps.

/// A WhatsApp Web version: three non-negative numbers.
final class WhatsAppWebVersion {
  WhatsAppWebVersion._(this.primary, this.secondary, this.tertiary);

  final int primary;
  final int secondary;
  final int tertiary;

  static final _go = RegExp(
    r'waVersion\s*=\s*WAVersionContainer\{\s*(\d+),\s*(\d+),\s*(\d+)\s*\}',
  );
  static final _dart = RegExp(
    r'whatsAppWebVersion\s*=\s*\[\s*(\d+),\s*(\d+),\s*(\d+)\s*\]',
  );

  /// The version in whatsmeow's store/clientpayload.go, or null when
  /// [source] no longer writes it the way this reads.
  static WhatsAppWebVersion? parseGo(String source) => _read(_go, source);

  /// The version in this repo's lib/src/registration/registration.dart, or
  /// null when [source] no longer writes it the way this reads.
  static WhatsAppWebVersion? parseDart(String source) => _read(_dart, source);

  static WhatsAppWebVersion? _read(RegExp pattern, String source) {
    final match = pattern.firstMatch(source);
    if (match == null) return null;
    final [a, b, c] = [for (var i = 1; i <= 3; i++) int.parse(match[i]!)];
    return WhatsAppWebVersion._(a, b, c);
  }

  @override
  bool operator ==(Object other) =>
      other is WhatsAppWebVersion &&
      other.primary == primary &&
      other.secondary == secondary &&
      other.tertiary == tertiary;

  @override
  int get hashCode => Object.hash(primary, secondary, tertiary);

  @override
  String toString() => '$primary.$secondary.$tertiary';
}

/// The version issue's body: what to change, and what follows. [source]
/// is the whatsmeow commit that last changed store/clientpayload.go.
String versionIssueBody({
  required WhatsAppWebVersion ours,
  required WhatsAppWebVersion theirs,
  required String? source,
}) => [
  'whatsmeow presents WhatsApp Web **$theirs**; this client presents '
      '**$ours** (`whatsAppWebVersion` in '
      '`lib/src/registration/registration.dart`).',
  '',
  'Source: ${source ?? "whatsmeow's `store/clientpayload.go`"}',
  '',
  'WhatsApp refuses a version it considers too old with login failure 405 '
      '(`LoginRefusalReason.clientOutdated`). For a session: set the '
      'version, run the tests and a live `log_in`, open the PR, and once it '
      "merges tell whatsapp_module, which keeps its own copy. The next run "
      'of `tool/check_upstream.dart` after the merge closes this issue; if '
      'whatsmeow moves again first, it rewrites this one.',
].join('\n');

/// One whatsmeow commit after the pin.
typedef UpstreamCommit = ({String sha, String date, String title, String url});

/// The standing issue's body: every whatsmeow commit since [pin], newest
/// last, and every file they touched.
String upstreamIssueBody({
  required String pin,
  required List<UpstreamCommit> commits,
  required List<String> files,
  required String checkedOn,
}) {
  final lines = [
    'whatsmeow has ${commits.length} commit${commits.length == 1 ? '' : 's'} '
        'since the pin in `upstream.json` '
        '([`${pin.substring(0, 7)}`](https://github.com/tulir/whatsmeow/commit/$pin)). '
        'Checked $checkedOn by `tool/check_upstream.dart`; this body is '
        'rewritten each run.',
    '',
    'For a session: read each one and port what a linked device needs. '
        'Then move `upstream.json` to the newest commit read, and tell '
        "whatsapp_module what changed, since it keeps its own copy. Once the pin "
        'is at whatsmeow\'s head, the next run closes this issue.',
    '',
    '## Commits',
    '',
    for (final commit in commits)
      '- [`${commit.sha.substring(0, 7)}`](${commit.url}) ${commit.date} '
          '${commit.title}',
    '',
    '<details><summary>${files.length} files touched</summary>',
    '',
    for (final file in files) '- `$file`',
    '',
    '</details>',
  ];
  return lines.join('\n');
}

/// The number of a full Baileys release. Release candidates and tags such
/// as `nightly` are not one.
final class BaileysVersion {
  BaileysVersion._(this.major, this.minor, this.patch);

  final int major;
  final int minor;
  final int patch;

  static final _pattern = RegExp(r'^v?(\d+)\.(\d+)\.(\d+)$');

  /// The version in [text], a release's tag or an exact npm version, or
  /// null when it is not a full release's.
  static BaileysVersion? parse(String text) {
    final match = _pattern.firstMatch(text);
    if (match == null) return null;
    final [a, b, c] = [for (var i = 1; i <= 3; i++) int.parse(match[i]!)];
    return BaileysVersion._(a, b, c);
  }

  bool operator >(BaileysVersion other) {
    if (major != other.major) return major > other.major;
    if (minor != other.minor) return minor > other.minor;
    return patch > other.patch;
  }

  @override
  String toString() => '$major.$minor.$patch';
}

/// One full Baileys release.
typedef BaileysRelease = ({BaileysVersion version, String date, String url});

/// The releases in [all] newer than [pin], oldest first. A later fix to an
/// older line, such as 6.7, is left out.
List<BaileysRelease> baileysReleasesSince(
  BaileysVersion pin,
  Iterable<BaileysRelease> all,
) => [
  for (final release in all)
    if (release.version > pin) release,
]..sort((a, b) => a.version > b.version ? 1 : -1);

/// The Baileys issue's body: every release newer than [pin], the version
/// the tests compare against.
String baileysIssueBody({
  required BaileysVersion pin,
  required List<BaileysRelease> releases,
  required String checkedOn,
}) => [
  'Baileys has ${releases.length} release${releases.length == 1 ? '' : 's'} '
      'since **$pin**, the one `test/baileys_oracle/package.json` pins and '
      'the tests compare against. Checked $checkedOn by '
      '`tool/check_upstream.dart`; this body is rewritten each run.',
  '',
  'For a session: read the notes and '
      '[security advisories](https://github.com/WhiskeySockets/Baileys/security/advisories), '
      'check each fix a linked device needs against this client and '
      'whatsmeow, and follow whatsmeow where the two differ. Then, in '
      '`test/baileys_oracle`, run `npm install --ignore-scripts '
      '--save-exact baileys@${releases.last.version}`, run the tests, and '
      'review any change to `baileys_differences.txt`. Once the pin is the '
      'newest release, the next run closes this issue.',
  '',
  '## Releases',
  '',
  for (final release in releases)
    '- [${release.version}](${release.url}) ${release.date}',
  '',
  '[Everything changed](https://github.com/WhiskeySockets/Baileys/compare/'
      'v$pin...v${releases.last.version})',
].join('\n');
