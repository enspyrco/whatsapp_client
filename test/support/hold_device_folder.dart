// Another process for the folder-lock tests: holds the folder named by its
// argument, prints `held` or `refused`, and keeps holding until killed.
import 'dart:io';

import 'package:whatsapp_client/src/storage/device_folder.dart';

Future<void> main(List<String> arguments) async {
  final held = await DeviceFolder.open(Directory(arguments.single));
  stdout.writeln(held == null ? 'refused' : 'held');
  await stdin.drain<void>();
}
