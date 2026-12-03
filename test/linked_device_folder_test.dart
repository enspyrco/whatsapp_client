import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:is_whatsapp_linked_device/src/storage/linked_device_folder.dart';
import 'package:test/test.dart';

/// A second process holding [folder]; its first line is `held` or
/// `refused`.
Future<(Process, String)> _holdElsewhere(Directory folder) async {
  final process = await Process.start(Platform.resolvedExecutable, [
    'run',
    'test/support/hold_linked_device_folder.dart',
    folder.path,
  ]);
  final first = await process.stdout
      .transform(utf8.decoder)
      .transform(const LineSplitter())
      .first
      .timeout(const Duration(seconds: 60));
  return (process, first);
}

void main() {
  late Directory dir;
  late Directory folder;

  setUp(() async {
    dir = await Directory.systemTemp.createTemp('linked_device_folder');
    folder = Directory('${dir.path}/whatsapp');
  });
  tearDown(() => dir.delete(recursive: true));

  test('creates the folder owner-only', () async {
    final held = await LinkedDeviceFolder.open(folder);
    expect(held, isNotNull);
    expect((await folder.stat()).mode & 0x1ff, 0x1c0); // rwx------
    await held!.release();
  });

  test('a second open in this process is refused until released', () async {
    final first = await LinkedDeviceFolder.open(folder);
    expect(first, isNotNull);
    expect(await LinkedDeviceFolder.open(folder), isNull);
    await first!.release();
    final again = await LinkedDeviceFolder.open(folder);
    expect(again, isNotNull);
    await again!.release();
  });

  test('the same folder by another path is the same folder', () async {
    final first = await LinkedDeviceFolder.open(folder);
    final link = await Link('${dir.path}/alias').create(folder.path);
    expect(await LinkedDeviceFolder.open(Directory(link.path)), isNull);
    await first!.release();
  });

  test('another process is refused while this one holds it', () async {
    final held = await LinkedDeviceFolder.open(folder);
    final (other, answer) = await _holdElsewhere(folder);
    other.kill();
    await other.exitCode;
    expect(answer, 'refused');
    await held!.release();
  });

  test('this process is refused while another holds it, and not once '
      'that one dies', () async {
    await folder.create();
    final (other, answer) = await _holdElsewhere(folder);
    expect(answer, 'held');
    expect(await LinkedDeviceFolder.open(folder), isNull);
    other.kill(ProcessSignal.sigkill);
    await other.exitCode;
    final after = await LinkedDeviceFolder.open(folder);
    expect(after, isNotNull);
    await after!.release();
  });
}
