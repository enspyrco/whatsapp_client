// Another process for the folder-lock tests: holds the folder named by its
// argument, prints `held` or `refused`, and keeps holding until killed.
import 'dart:io';

import 'package:is_whatsapp_linked_device/src/storage/linked_device_folder.dart';

Future<void> main(List<String> arguments) async {
  final held = await LinkedDeviceFolder.open(Directory(arguments.single));
  stdout.writeln(held == null ? 'refused' : 'held');
  await stdin.drain<void>();
}
