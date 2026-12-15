// What a decrypted message is, without what it says: which fields are set,
// and for a protocol message its type and a few sizes.
import 'dart:io';

import 'package:whatsapp_client/src/proto/waE2E/WAWebProtobufsE2E.pb.dart'
    as e2e;
import 'package:whatsapp_client/src/proto/waHistorySync/WAWebProtobufsHistorySync.pb.dart'
    as history;
import 'package:protobuf/protobuf.dart';

/// [plaintext] read as a waE2E.Message and described.
String describePlaintext(List<int> plaintext) {
  try {
    return describeMessage(e2e.Message.fromBuffer(plaintext));
  } on InvalidProtocolBufferException catch (error) {
    return 'not a waE2E.Message ($error)';
  }
}

/// Which fields of [message] are set, and for a protocol message its type
/// and a few sizes: never any content.
String describeMessage(e2e.Message message) {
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
    if (protocol.hasPeerDataOperationRequestResponseMessage()) {
      final answer = protocol.peerDataOperationRequestResponseMessage;
      details.add(
        '${answer.peerDataOperationRequestType.name} answer to '
        '${answer.stanzaID}, ${answer.peerDataOperationResult.length} results',
      );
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
