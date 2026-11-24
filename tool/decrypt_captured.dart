// Decrypts the <message> stanzas `log_in --save-messages` wrote into
// captured/, offline, with this machine's device credentials, and prints
// what each one is: its Signal kind, which pre-key it used, and which
// fields of the decrypted waE2E.Message are set. It never prints content
// and saves nothing: the sessions it builds last only while it runs, and
// no pre-key is deleted.
//
//   dart run tool/decrypt_captured.dart
import 'dart:io';
import 'dart:typed_data';

import 'package:is_whatsapp_linked_device/is_whatsapp_linked_device.dart';
import 'package:is_whatsapp_linked_device/src/proto/waE2E/WAWebProtobufsE2E.pb.dart'
    as e2e;
import 'package:is_whatsapp_linked_device/src/proto/waHistorySync/WAWebProtobufsHistorySync.pb.dart'
    as history;
import 'package:is_whatsapp_linked_device/src/session/incoming_message.dart';
import 'package:is_whatsapp_linked_device/src/session/message_plaintext.dart';
import 'package:is_whatsapp_linked_device/src/signal/key_agreement.dart';
import 'package:is_whatsapp_linked_device/src/signal/signal_decrypter.dart';
import 'package:is_whatsapp_linked_device/src/signal/signal_wire.dart';
import 'package:protobuf/protobuf.dart';

import 'device_credentials_file.dart';

Future<void> main() async {
  final file = deviceCredentialsFile(Platform.environment);
  final credentials = await file.load();
  if (credentials == null || credentials.account == null) {
    stdout.writeln('No linked device in ${file.file.path}.');
    exit(1);
  }
  final folder = Directory('${file.file.parent.path}/captured');
  if (!await folder.exists()) {
    stdout.writeln('Nothing captured: run log_in --save-messages first.');
    exit(1);
  }

  final messages = <(String, IncomingMessage)>[];
  for (final entity in folder.listSync()) {
    if (entity is! File || !entity.path.endsWith('.bin')) continue;
    final name = entity.uri.pathSegments.last;
    final message = IncomingMessage.parse(
      decodeBinaryNode(await entity.readAsBytes()),
    );
    if (message == null) {
      stdout.writeln('$name: not a <message> with an id and a sender');
      continue;
    }
    messages.add((name, message));
  }
  messages.sort((a, b) => _sentAt(a.$2).compareTo(_sentAt(b.$2)));

  final keys = credentials.keys;
  final held = credentials.oneTimePreKeys;
  final decrypter = SignalDecrypter(
    identity: keys.identity,
    signedPreKeyId: keys.signedPreKeyId,
    signedPreKey: await X25519KeyPair.of(keys.signedPreKey),
    oneTimePreKey: (id) async => switch (held[id]) {
      final key? => X25519KeyPair.of(key.keyPair),
      null => null,
    },
  );
  final sessions = <String, SessionRecord>{};
  var failed = 0;

  for (final (name, message) in messages) {
    stdout.writeln(
      '$name: <message> from ${message.sender}, sent ${_sentAt(message)}, '
      '${message.parts.length} parts, ${message.unknownParts} unknown',
    );
    for (final part in message.parts) {
      final sender = '${message.sender}';
      final String report;
      try {
        report = await _decrypt(decrypter, sessions, sender, part);
      } on SignalDecryptException catch (error) {
        failed++;
        stdout.writeln('  ${part.kind.wire} v${part.version}: FAILED $error');
        continue;
      }
      stdout.writeln('  ${part.kind.wire} v${part.version}: $report');
    }
  }
  stdout.writeln(
    '${messages.length} messages, $failed parts failed. Nothing was saved.',
  );
  exit(failed == 0 ? 0 : 1);
}

int _sentAt(IncomingMessage message) => switch (message.node.attributes['t']) {
  TextValue(:final text) => int.tryParse(text) ?? 0,
  JidValue() || null => 0,
};

Future<String> _decrypt(
  SignalDecrypter decrypter,
  Map<String, SessionRecord> sessions,
  String sender,
  EncryptedPart part,
) async {
  final Decrypted decrypted;
  final String header;
  switch (part.kind) {
    case EncryptionKind.preKeyMessage:
      if (PreKeySignalMessage.usesKyber(part.ciphertext)) {
        return 'carries a Kyber (PQXDH) key, which this device cannot read';
      }
      final message = PreKeySignalMessage.parse(part.ciphertext);
      if (message == null) return 'not a readable PreKeySignalMessage';
      header =
          'pre-key ${message.preKeyId ?? 'none (signed pre-key only)'}, '
          'signed pre-key ${message.signedPreKeyId}, '
          'counter ${message.message.counter}';
      decrypted = await decrypter.decryptPreKeyMessage(
        sessions[sender],
        message,
      );
    case EncryptionKind.message:
      final message = SignalMessage.parse(part.ciphertext);
      if (message == null) return 'not a readable SignalMessage';
      header = 'counter ${message.counter}';
      decrypted = await decrypter.decryptMessage(sessions[sender], message);
    case EncryptionKind.senderKeyMessage:
      return 'a group sender-key message: not read yet';
  }
  sessions[sender] = decrypted.session;
  final plaintext = unpadPlaintext(decrypted.plaintext, part.version);
  if (plaintext == null) return '$header; decrypted, but the padding is wrong';
  if (part.version != 2) {
    return '$header; decrypted, ${plaintext.length} bytes of version '
        '${part.version}';
  }
  return '$header; decrypted: ${_describe(plaintext)}';
}

/// Which fields of the waE2E.Message are set, and for a protocol message
/// its type and a few sizes: never any content.
String _describe(Uint8List plaintext) {
  final e2e.Message message;
  try {
    message = e2e.Message.fromBuffer(plaintext);
  } on InvalidProtocolBufferException catch (error) {
    return 'not a waE2E.Message ($error)';
  }
  final fields = [
    for (final field in message.info_.byIndex)
      if (message.hasField(field.tagNumber)) field.name,
  ];
  final unknown = message.unknownFields.asMap().keys.toList();
  final details = <String>[];
  if (message.hasProtocolMessage()) {
    final protocol = message.protocolMessage;
    details.add('protocol type ${protocol.type.name}');
    if (protocol.hasHistorySyncNotification()) {
      final sync = protocol.historySyncNotification;
      final set = [
        for (final field in sync.info_.byIndex)
          if (sync.hasField(field.tagNumber)) field.name,
      ];
      details.add(
        'history sync ${sync.syncType.name}, ${sync.fileLength} bytes, '
        'chunk ${sync.chunkOrder}, notification fields $set',
      );
      if (sync.hasInitialHistBootstrapInlinePayload()) {
        details.add(_describeInline(sync.initialHistBootstrapInlinePayload));
      }
    }
    if (protocol.hasAppStateSyncKeyShare()) {
      details.add(
        '${protocol.appStateSyncKeyShare.keys.length} app-state keys',
      );
    }
  }
  return [
    'fields $fields',
    if (unknown.isNotEmpty) 'unknown field numbers $unknown',
    ...details,
  ].join('; ');
}

/// Sizes and counts from a history sync carried inside the notification,
/// which is a zlib-compressed waHistorySync.HistorySync: never any content.
String _describeInline(List<int> payload) {
  final List<int> raw;
  try {
    raw = zlib.decode(payload);
  } on FormatException catch (error) {
    return 'inline payload of ${payload.length} bytes, not zlib ($error)';
  }
  final history.HistorySync sync;
  try {
    sync = history.HistorySync.fromBuffer(raw);
  } on InvalidProtocolBufferException catch (error) {
    return 'inline payload ${payload.length} bytes, ${raw.length} unzipped, '
        'not a HistorySync ($error)';
  }
  final fields = [
    for (final field in sync.info_.byIndex)
      if (sync.hasField(field.tagNumber)) field.name,
  ];
  final messages = sync.conversations.fold<int>(
    0,
    (total, conversation) => total + conversation.messages.length,
  );
  return 'inline payload ${payload.length} bytes, ${raw.length} unzipped: '
      'HistorySync ${sync.syncType.name}, fields $fields, '
      '${sync.conversations.length} conversations holding $messages messages, '
      '${sync.pushnames.length} push names, '
      '${sync.phoneNumberToLidMappings.length} phone-to-LID mappings';
}
