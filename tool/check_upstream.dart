// Compares this repo's main with whatsmeow and Baileys, through the GitHub
// API, and keeps three issues true:
//
//   GITHUB_TOKEN=… check_upstream [--dry-run]
//
// - upstream-version: open while whatsmeow's waVersion
//   (store/clientpayload.go) differs from whatsAppWebVersion on this repo's
//   main, saying which version to present; closed once they match.
// - upstream-whatsmeow: open while whatsmeow has commits after the pin in
//   upstream.json, listing them; closed once the pin is at whatsmeow's head.
// - upstream-baileys: open while Baileys has full releases newer than the
//   one test/baileys_oracle/package.json pins, listing them; closed once
//   the pin is the newest.
//
// It only reads code and writes issues, so its token needs no push. The
// labels must exist. It reads our version and pins from GitHub, not from
// the code it was built from, so a binary on a timer stays right after a
// bump merges. --dry-run reads everything and writes nothing. It exits 1
// on any failure.
import 'dart:convert';
import 'dart:io';

import 'package:checked_json/checked_json.dart';

import 'upstream_watch.dart';

const _ours = 'enspyrco/whatsapp_client';
const _theirs = 'tulir/whatsmeow';
const _baileys = 'WhiskeySockets/Baileys';
const _baileysPin = 'test/baileys_oracle/package.json';
const _registration = 'lib/src/registration/registration.dart';
const _clientPayload = 'store/clientpayload.go';
const _versionLabel = 'upstream-version';
const _commitsLabel = 'upstream-whatsmeow';
const _baileysLabel = 'upstream-baileys';

Future<void> main(List<String> arguments) async {
  const dryRunFlag = '--dry-run';
  final dryRun = arguments.contains(dryRunFlag);
  final token = Platform.environment['GITHUB_TOKEN'];
  // wire-ok: the command line, read where it arrives
  if (arguments.any((a) => a != dryRunFlag) || token == null) {
    stderr.writeln('usage: GITHUB_TOKEN=… check_upstream [--dry-run]');
    exit(64);
  }
  final github = GitHubApi(token);
  try {
    await checkUpstream(github, dryRun: dryRun, say: stdout.writeln);
  } on Exception catch (error) {
    stdout.writeln('check failed: $error');
    exit(1);
  } finally {
    github.close();
  }
}

/// One run: the version issue, the commits issue, then the Baileys issue.
/// [say] reports each step.
Future<void> checkUpstream(
  GitHubApi github, {
  required bool dryRun,
  required void Function(String) say,
}) async {
  final ours = WhatsAppWebVersion.parseDart(
    (await github.file(_ours, _registration)),
  );
  if (ours == null) throw const FormatException('no version in $_registration');
  final pin = JsonObject.decode((await github.file(_ours, 'upstream.json')))
      .string('whatsmeow');
  final theirs = WhatsAppWebVersion.parseGo(
    (await github.file(_theirs, _clientPayload)),
  );
  if (theirs == null) throw const FormatException('no waVersion upstream');
  say('version: ours $ours, whatsmeow $theirs');
  final versionIssue = _IssueUnderLabel(github, _versionLabel, dryRun, say);
  if (theirs == ours) {
    await versionIssue.close('our version matches whatsmeow\'s');
  } else {
    final changed = await github.list(
      '/repos/$_theirs/commits?path=$_clientPayload&per_page=1',
    );
    await versionIssue.write(
      title: 'Present WhatsApp Web $theirs, as whatsmeow does',
      body: versionIssueBody(
        ours: ours,
        theirs: theirs,
        source: changed.isEmpty ? null : changed.first.string('html_url'),
      ),
    );
  }

  final compare = await github.object('/repos/$_theirs/compare/$pin...main');
  final commits = [
    for (final commit in compare.objects('commits'))
      (
        sha: commit.string('sha'),
        date: commit
            .object('commit')
            .object('committer')
            .string('date')
            .substring(0, 10),
        title: const LineSplitter()
            .convert(commit.object('commit').string('message'))
            .first,
        url: commit.string('html_url'),
      ),
  ];
  final files = [
    for (final file in compare.objectsOrNull('files') ?? <JsonObject>[])
      file.string('filename'),
  ];
  say('whatsmeow: ${commits.length} commits since ${pin.substring(0, 7)}');
  final commitsIssue = _IssueUnderLabel(github, _commitsLabel, dryRun, say);
  if (commits.isEmpty) {
    await commitsIssue.close('the pin is at whatsmeow\'s head');
  } else {
    await commitsIssue.write(
      title: 'whatsmeow has commits to read since the pin',
      body: upstreamIssueBody(
        pin: pin,
        commits: commits,
        files: files,
        checkedOn: _today(),
      ),
    );
  }

  await _checkBaileys(github, dryRun: dryRun, say: say);
}

Future<void> _checkBaileys(
  GitHubApi github, {
  required bool dryRun,
  required void Function(String) say,
}) async {
  final pinned = JsonObject.decode(await github.file(_ours, _baileysPin))
      .object('dependencies')
      .string('baileys');
  final pin =
      BaileysVersion.parse(pinned) ??
      (throw FormatException('not a full release in $_baileysPin', pinned));
  final releases = baileysReleasesSince(pin, [
    for (final release in await github.list(
      '/repos/$_baileys/releases?per_page=100',
    ))
      if (BaileysVersion.parse(release.string('tag_name')) case final version?)
        (
          version: version,
          date: release.string('published_at').substring(0, 10),
          url: release.string('html_url'),
        ),
  ]);
  say('Baileys: ${releases.length} releases since $pin');
  final issue = _IssueUnderLabel(github, _baileysLabel, dryRun, say);
  if (releases.isEmpty) {
    await issue.close('the tests compare against the newest Baileys');
    return;
  }
  await issue.write(
    title: 'Baileys ${releases.last.version} is out; the tests use $pin',
    body: baileysIssueBody(pin: pin, releases: releases, checkedOn: _today()),
  );
}

String _today() => DateTime.now().toUtc().toIso8601String().substring(0, 10);

/// The one open issue under [label]: opened, rewritten or closed.
final class _IssueUnderLabel {
  _IssueUnderLabel(this._github, this._label, this._dryRun, this._say);

  final GitHubApi _github;
  final String _label;
  final bool _dryRun;
  final void Function(String) _say;

  Future<JsonObject?> _open() async {
    for (final issue in await _github.list(
      '/repos/$_ours/issues?labels=$_label&state=open',
    )) {
      if (!issue.has('pull_request')) return issue;
    }
    return null;
  }

  /// Opens it with [title] and [body], or rewrites the open one. A new
  /// issue notifies; a rewrite does not, so a changed title is the signal.
  Future<void> write({required String title, required String body}) async {
    final existing = await _open();
    if (_dryRun) {
      _say('would ${existing == null ? 'open' : 'rewrite'} $_label: $title');
      return;
    }
    if (existing == null) {
      final issue = await _github.write('POST', '/repos/$_ours/issues', {
        'title': title,
        'body': body,
        'labels': [_label],
      });
      _say('opened ${issue.string('html_url')}');
      return;
    }
    await _github.write(
      'PATCH',
      '/repos/$_ours/issues/${existing.integer('number')}',
      {'title': title, 'body': body},
    );
    _say('rewrote ${existing.string('html_url')}');
  }

  /// Closes the open one, when there is one, saying [why].
  Future<void> close(String why) async {
    final existing = await _open();
    if (existing == null) return;
    _say('closing ${existing.string('html_url')}: $why');
    if (_dryRun) return;
    await _github.write(
      'PATCH',
      '/repos/$_ours/issues/${existing.integer('number')}',
      {'state': 'closed', 'state_reason': 'completed'},
    );
  }
}

/// A GitHub API answer that was not a success.
final class GitHubFailure implements Exception {
  const GitHubFailure(this.method, this.path, this.status, this.body);

  final String method;
  final String path;
  final int status;
  final String body;

  @override
  String toString() =>
      '$method $path: $status '
      '${body.length > 300 ? body.substring(0, 300) : body}';
}

/// The GitHub REST API, as [_token].
final class GitHubApi {
  GitHubApi(this._token, {HttpClient? client})
    : _client = client ?? HttpClient();

  final String _token;
  final HttpClient _client;

  Future<String> _read(String method, String path, [Object? json]) async {
    final request = await _client.openUrl(
      method,
      Uri.parse('https://api.github.com$path'),
    );
    request.headers
      ..set('Accept', 'application/vnd.github+json')
      ..set('X-GitHub-Api-Version', '2022-11-28')
      ..set('User-Agent', 'check_upstream')
      ..set('Authorization', 'Bearer $_token');
    if (json != null) {
      request.headers.contentType = ContentType.json;
      request.write(jsonEncode(json));
    }
    final response = await request.close();
    final body = await response.transform(utf8.decoder).join();
    if (response.statusCode < 200 || response.statusCode > 299) {
      throw GitHubFailure(method, path, response.statusCode, body);
    }
    return body;
  }

  Future<JsonObject> object(String path) async =>
      JsonObject.decode(await _read('GET', path));

  Future<List<JsonObject>> list(String path) async {
    final decoded = decodeJsonRefusingDuplicateKeysAndUnsafeIntegers(
      await _read('GET', path),
    );
    if (decoded is! List<Object?>) throw FormatException('not a list: $path');
    return [
      for (final element in decoded)
        JsonObject.parse(element) ??
            (throw FormatException('not an object in $path')),
    ];
  }

  /// [path] on [repo]'s main.
  Future<String> file(String repo, String path) async {
    final json = await object('/repos/$repo/contents/$path?ref=main');
    final encoded = json.string('content').replaceAll('\n', '');
    return utf8.decode(base64.decode(encoded));
  }

  Future<JsonObject> write(String method, String path, Object json) async =>
      JsonObject.decode(await _read(method, path, json));

  void close() => _client.close();
}
