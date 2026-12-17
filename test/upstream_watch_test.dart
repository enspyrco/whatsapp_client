import 'dart:io';

import 'package:checked_json/checked_json.dart';
import 'package:whatsapp_client/src/registration/registration.dart';
import 'package:test/test.dart';

import '../tool/upstream_watch.dart';

void main() {
  final registration = File('lib/src/registration/registration.dart')
      .readAsStringSync();

  test("reads whatsmeow's waVersion line", () {
    final version = WhatsAppWebVersion.parseGo(
      'var waVersion = WAVersionContainer{2, 3000, 1058029178}\n',
    );
    expect('$version', '2.3000.1058029178');
  });

  test('reads the version registration.dart presents', () {
    expect(
      '${WhatsAppWebVersion.parseDart(registration)}',
      whatsAppWebVersion.join('.'),
    );
  });

  test('a source that no longer writes it reads as null', () {
    expect(WhatsAppWebVersion.parseGo('var other = 1'), isNull);
    expect(WhatsAppWebVersion.parseDart('const x = [1, 2, 3];'), isNull);
  });

  test('the version issue names both versions and its source', () {
    final ours = WhatsAppWebVersion.parseDart(registration)!;
    final theirs = WhatsAppWebVersion.parseGo(
      'waVersion = WAVersionContainer{2, 3000, 1058029178}',
    )!;
    expect(theirs, isNot(ours));
    final body = versionIssueBody(
      ours: ours,
      theirs: theirs,
      source: 'https://github.com/tulir/whatsmeow/commit/18e9419',
    );
    expect(body, contains('**2.3000.1058029178**'));
    expect(body, contains('**$ours**'));
    expect(body, contains('Source: https://github.com/tulir/whatsmeow/'));
  });

  test('the issue lists each commit with its link', () {
    final body = upstreamIssueBody(
      pin: '19d61352436f3aeb21ad2cf93c2e3599ac409415',
      commits: [
        (
          sha: 'abcdef0123456789',
          date: '2026-11-26',
          title: "message: don't request sender_drop messages from phone",
          url: 'https://github.com/tulir/whatsmeow/commit/abcdef0123456789',
        ),
      ],
      files: ['message.go'],
      checkedOn: '2026-12-11',
    );
    expect(body, contains('1 commit since'));
    expect(
      body,
      contains(
        '- [`abcdef0`](https://github.com/tulir/whatsmeow/commit/'
        'abcdef0123456789) 2026-11-26 message:',
      ),
    );
    expect(body, contains('- `message.go`'));
  });

  BaileysVersion baileys(String text) => BaileysVersion.parse(text)!;

  BaileysRelease release(String version) => (
    version: baileys(version),
    date: '2026-12-15',
    url: 'https://github.com/WhiskeySockets/Baileys/releases/tag/v$version',
  );

  test('reads the Baileys version the tests pin', () {
    final pinned = JsonObject.decode(
      File('test/baileys_oracle/package.json').readAsStringSync(),
    ).object('dependencies').string('baileys');
    expect('${BaileysVersion.parse(pinned)}', pinned);
  });

  test('only a full Baileys release has a version', () {
    expect('${BaileysVersion.parse('v7.2.3')}', '7.2.3');
    expect(BaileysVersion.parse('v7.0.0-rc14'), isNull);
    expect(BaileysVersion.parse('nightly'), isNull);
    expect(BaileysVersion.parse('^7.2.3'), isNull);
  });

  test('finds the Baileys releases newer than the pin, oldest first', () {
    final since = baileysReleasesSince(baileys('7.2.3'), [
      for (final version in ['7.10.0', '8.0.0', '6.7.25', '7.2.3', '7.2.4'])
        release(version),
    ]);
    expect(
      [for (final r in since) '${r.version}'],
      ['7.2.4', '7.10.0', '8.0.0'],
    );
  });

  test('the Baileys issue lists each release with its link', () {
    final body = baileysIssueBody(
      pin: baileys('7.2.3'),
      releases: [release('7.2.4'), release('7.3.0')],
      checkedOn: '2026-12-21',
    );
    expect(body, contains('2 releases since **7.2.3**'));
    expect(
      body,
      contains(
        '- [7.2.4](https://github.com/WhiskeySockets/Baileys/releases/tag/'
        'v7.2.4) 2026-12-15',
      ),
    );
    expect(body, contains('baileys@7.3.0'));
    expect(body, contains('compare/v7.2.3...v7.3.0'));
  });
}
