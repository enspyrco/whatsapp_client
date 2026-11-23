// This is a generated file - do not edit.
//
// Generated from waCommon/WACommon.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:fixnum/fixnum.dart' as $fixnum;
import 'package:protobuf/protobuf.dart' as $pb;

import 'WACommon.pbenum.dart';

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

export 'WACommon.pbenum.dart';

class MessageKey extends $pb.GeneratedMessage {
  factory MessageKey({
    $core.String? remoteJID,
    $core.bool? fromMe,
    $core.String? iD,
    $core.String? participant,
  }) {
    final result = MessageKey._();
    if (remoteJID != null) result.remoteJID = remoteJID;
    if (fromMe != null) result.fromMe = fromMe;
    if (iD != null) result.iD = iD;
    if (participant != null) result.participant = participant;
    return result;
  }

  MessageKey._();

  factory MessageKey.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      MessageKey()..mergeFromBuffer(data, registry);
  factory MessageKey.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      MessageKey()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'MessageKey',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'WACommon'),
      createEmptyInstance: MessageKey.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'remoteJID', protoName: 'remoteJID')
    ..aOB(2, _omitFieldNames ? '' : 'fromMe', protoName: 'fromMe')
    ..aOS(3, _omitFieldNames ? '' : 'ID', protoName: 'ID')
    ..aOS(4, _omitFieldNames ? '' : 'participant')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  MessageKey clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  MessageKey copyWith(void Function(MessageKey) updates) =>
      super.copyWith((message) => updates(message as MessageKey)) as MessageKey;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use MessageKey() / MessageKey.new instead')
  static MessageKey create() => MessageKey._();
  static $pb.GeneratedMessage $_createMessage() => MessageKey._();
  @$core.override
  MessageKey createEmptyInstance() => MessageKey._();
  @$core.pragma('dart2js:noInline')
  static MessageKey getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<MessageKey>(MessageKey.$_createMessage);
  static MessageKey? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get remoteJID => $_getSZ(0);
  @$pb.TagNumber(1)
  set remoteJID($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasRemoteJID() => $_has(0);
  @$pb.TagNumber(1)
  void clearRemoteJID() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.bool get fromMe => $_getBF(1);
  @$pb.TagNumber(2)
  set fromMe($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasFromMe() => $_has(1);
  @$pb.TagNumber(2)
  void clearFromMe() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get iD => $_getSZ(2);
  @$pb.TagNumber(3)
  set iD($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasID() => $_has(2);
  @$pb.TagNumber(3)
  void clearID() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get participant => $_getSZ(3);
  @$pb.TagNumber(4)
  set participant($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasParticipant() => $_has(3);
  @$pb.TagNumber(4)
  void clearParticipant() => $_clearField(4);
}

class Command extends $pb.GeneratedMessage {
  factory Command({
    Command_CommandType? commandType,
    $core.int? offset,
    $core.int? length,
    $core.String? validationToken,
  }) {
    final result = Command._();
    if (commandType != null) result.commandType = commandType;
    if (offset != null) result.offset = offset;
    if (length != null) result.length = length;
    if (validationToken != null) result.validationToken = validationToken;
    return result;
  }

  Command._();

  factory Command.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Command()..mergeFromBuffer(data, registry);
  factory Command.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Command()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'Command',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'WACommon'),
      createEmptyInstance: Command.$_createMessage)
    ..aE<Command_CommandType>(1, _omitFieldNames ? '' : 'commandType',
        protoName: 'commandType', enumValues: Command_CommandType.values)
    ..aI(2, _omitFieldNames ? '' : 'offset', fieldType: $pb.PbFieldType.OU3)
    ..aI(3, _omitFieldNames ? '' : 'length', fieldType: $pb.PbFieldType.OU3)
    ..aOS(4, _omitFieldNames ? '' : 'validationToken',
        protoName: 'validationToken')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Command clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Command copyWith(void Function(Command) updates) =>
      super.copyWith((message) => updates(message as Command)) as Command;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Command() / Command.new instead')
  static Command create() => Command._();
  static $pb.GeneratedMessage $_createMessage() => Command._();
  @$core.override
  Command createEmptyInstance() => Command._();
  @$core.pragma('dart2js:noInline')
  static Command getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<Command>(Command.$_createMessage);
  static Command? _defaultInstance;

  @$pb.TagNumber(1)
  Command_CommandType get commandType => $_getN(0);
  @$pb.TagNumber(1)
  set commandType(Command_CommandType value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasCommandType() => $_has(0);
  @$pb.TagNumber(1)
  void clearCommandType() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get offset => $_getIZ(1);
  @$pb.TagNumber(2)
  set offset($core.int value) => $_setUnsignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasOffset() => $_has(1);
  @$pb.TagNumber(2)
  void clearOffset() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.int get length => $_getIZ(2);
  @$pb.TagNumber(3)
  set length($core.int value) => $_setUnsignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasLength() => $_has(2);
  @$pb.TagNumber(3)
  void clearLength() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get validationToken => $_getSZ(3);
  @$pb.TagNumber(4)
  set validationToken($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasValidationToken() => $_has(3);
  @$pb.TagNumber(4)
  void clearValidationToken() => $_clearField(4);
}

class Mention extends $pb.GeneratedMessage {
  factory Mention({
    Mention_MentionType? mentionType,
    $core.String? mentionedJID,
    $core.int? offset,
    $core.int? length,
  }) {
    final result = Mention._();
    if (mentionType != null) result.mentionType = mentionType;
    if (mentionedJID != null) result.mentionedJID = mentionedJID;
    if (offset != null) result.offset = offset;
    if (length != null) result.length = length;
    return result;
  }

  Mention._();

  factory Mention.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Mention()..mergeFromBuffer(data, registry);
  factory Mention.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Mention()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'Mention',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'WACommon'),
      createEmptyInstance: Mention.$_createMessage)
    ..aE<Mention_MentionType>(1, _omitFieldNames ? '' : 'mentionType',
        protoName: 'mentionType', enumValues: Mention_MentionType.values)
    ..aOS(2, _omitFieldNames ? '' : 'mentionedJID', protoName: 'mentionedJID')
    ..aI(3, _omitFieldNames ? '' : 'offset', fieldType: $pb.PbFieldType.OU3)
    ..aI(4, _omitFieldNames ? '' : 'length', fieldType: $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Mention clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Mention copyWith(void Function(Mention) updates) =>
      super.copyWith((message) => updates(message as Mention)) as Mention;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Mention() / Mention.new instead')
  static Mention create() => Mention._();
  static $pb.GeneratedMessage $_createMessage() => Mention._();
  @$core.override
  Mention createEmptyInstance() => Mention._();
  @$core.pragma('dart2js:noInline')
  static Mention getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<Mention>(Mention.$_createMessage);
  static Mention? _defaultInstance;

  @$pb.TagNumber(1)
  Mention_MentionType get mentionType => $_getN(0);
  @$pb.TagNumber(1)
  set mentionType(Mention_MentionType value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasMentionType() => $_has(0);
  @$pb.TagNumber(1)
  void clearMentionType() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get mentionedJID => $_getSZ(1);
  @$pb.TagNumber(2)
  set mentionedJID($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasMentionedJID() => $_has(1);
  @$pb.TagNumber(2)
  void clearMentionedJID() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.int get offset => $_getIZ(2);
  @$pb.TagNumber(3)
  set offset($core.int value) => $_setUnsignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasOffset() => $_has(2);
  @$pb.TagNumber(3)
  void clearOffset() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.int get length => $_getIZ(3);
  @$pb.TagNumber(4)
  set length($core.int value) => $_setUnsignedInt32(3, value);
  @$pb.TagNumber(4)
  $core.bool hasLength() => $_has(3);
  @$pb.TagNumber(4)
  void clearLength() => $_clearField(4);
}

class MessageText extends $pb.GeneratedMessage {
  factory MessageText({
    $core.String? text,
    $core.Iterable<$core.String>? mentionedJID,
    $core.Iterable<Command>? commands,
    $core.Iterable<Mention>? mentions,
  }) {
    final result = MessageText._();
    if (text != null) result.text = text;
    if (mentionedJID != null) result.mentionedJID.addAll(mentionedJID);
    if (commands != null) result.commands.addAll(commands);
    if (mentions != null) result.mentions.addAll(mentions);
    return result;
  }

  MessageText._();

  factory MessageText.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      MessageText()..mergeFromBuffer(data, registry);
  factory MessageText.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      MessageText()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'MessageText',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'WACommon'),
      createEmptyInstance: MessageText.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'text')
    ..pPS(2, _omitFieldNames ? '' : 'mentionedJID', protoName: 'mentionedJID')
    ..pPM<Command>(3, _omitFieldNames ? '' : 'commands',
        subBuilder: Command.$_createMessage)
    ..pPM<Mention>(4, _omitFieldNames ? '' : 'mentions',
        subBuilder: Mention.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  MessageText clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  MessageText copyWith(void Function(MessageText) updates) =>
      super.copyWith((message) => updates(message as MessageText))
          as MessageText;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use MessageText() / MessageText.new instead')
  static MessageText create() => MessageText._();
  static $pb.GeneratedMessage $_createMessage() => MessageText._();
  @$core.override
  MessageText createEmptyInstance() => MessageText._();
  @$core.pragma('dart2js:noInline')
  static MessageText getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<MessageText>(
          MessageText.$_createMessage);
  static MessageText? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get text => $_getSZ(0);
  @$pb.TagNumber(1)
  set text($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasText() => $_has(0);
  @$pb.TagNumber(1)
  void clearText() => $_clearField(1);

  @$pb.TagNumber(2)
  $pb.PbList<$core.String> get mentionedJID => $_getList(1);

  @$pb.TagNumber(3)
  $pb.PbList<Command> get commands => $_getList(2);

  @$pb.TagNumber(4)
  $pb.PbList<Mention> get mentions => $_getList(3);
}

class SubProtocol extends $pb.GeneratedMessage {
  factory SubProtocol({
    $core.List<$core.int>? payload,
    $core.int? version,
  }) {
    final result = SubProtocol._();
    if (payload != null) result.payload = payload;
    if (version != null) result.version = version;
    return result;
  }

  SubProtocol._();

  factory SubProtocol.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SubProtocol()..mergeFromBuffer(data, registry);
  factory SubProtocol.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SubProtocol()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SubProtocol',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'WACommon'),
      createEmptyInstance: SubProtocol.$_createMessage)
    ..a<$core.List<$core.int>>(
        1, _omitFieldNames ? '' : 'payload', $pb.PbFieldType.OY)
    ..aI(2, _omitFieldNames ? '' : 'version')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SubProtocol clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SubProtocol copyWith(void Function(SubProtocol) updates) =>
      super.copyWith((message) => updates(message as SubProtocol))
          as SubProtocol;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use SubProtocol() / SubProtocol.new instead')
  static SubProtocol create() => SubProtocol._();
  static $pb.GeneratedMessage $_createMessage() => SubProtocol._();
  @$core.override
  SubProtocol createEmptyInstance() => SubProtocol._();
  @$core.pragma('dart2js:noInline')
  static SubProtocol getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<SubProtocol>(
          SubProtocol.$_createMessage);
  static SubProtocol? _defaultInstance;

  @$pb.TagNumber(1)
  $core.List<$core.int> get payload => $_getN(0);
  @$pb.TagNumber(1)
  set payload($core.List<$core.int> value) => $_setBytes(0, value);
  @$pb.TagNumber(1)
  $core.bool hasPayload() => $_has(0);
  @$pb.TagNumber(1)
  void clearPayload() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get version => $_getIZ(1);
  @$pb.TagNumber(2)
  set version($core.int value) => $_setSignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasVersion() => $_has(1);
  @$pb.TagNumber(2)
  void clearVersion() => $_clearField(2);
}

class LimitSharing extends $pb.GeneratedMessage {
  factory LimitSharing({
    $core.bool? sharingLimited,
    LimitSharing_Trigger? trigger,
    $fixnum.Int64? limitSharingSettingTimestamp,
    $core.bool? initiatedByMe,
  }) {
    final result = LimitSharing._();
    if (sharingLimited != null) result.sharingLimited = sharingLimited;
    if (trigger != null) result.trigger = trigger;
    if (limitSharingSettingTimestamp != null)
      result.limitSharingSettingTimestamp = limitSharingSettingTimestamp;
    if (initiatedByMe != null) result.initiatedByMe = initiatedByMe;
    return result;
  }

  LimitSharing._();

  factory LimitSharing.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      LimitSharing()..mergeFromBuffer(data, registry);
  factory LimitSharing.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      LimitSharing()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'LimitSharing',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'WACommon'),
      createEmptyInstance: LimitSharing.$_createMessage)
    ..aOB(1, _omitFieldNames ? '' : 'sharingLimited',
        protoName: 'sharingLimited')
    ..aE<LimitSharing_Trigger>(2, _omitFieldNames ? '' : 'trigger',
        enumValues: LimitSharing_Trigger.values)
    ..aInt64(3, _omitFieldNames ? '' : 'limitSharingSettingTimestamp',
        protoName: 'limitSharingSettingTimestamp')
    ..aOB(4, _omitFieldNames ? '' : 'initiatedByMe', protoName: 'initiatedByMe')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  LimitSharing clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  LimitSharing copyWith(void Function(LimitSharing) updates) =>
      super.copyWith((message) => updates(message as LimitSharing))
          as LimitSharing;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use LimitSharing() / LimitSharing.new instead')
  static LimitSharing create() => LimitSharing._();
  static $pb.GeneratedMessage $_createMessage() => LimitSharing._();
  @$core.override
  LimitSharing createEmptyInstance() => LimitSharing._();
  @$core.pragma('dart2js:noInline')
  static LimitSharing getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<LimitSharing>(
          LimitSharing.$_createMessage);
  static LimitSharing? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get sharingLimited => $_getBF(0);
  @$pb.TagNumber(1)
  set sharingLimited($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSharingLimited() => $_has(0);
  @$pb.TagNumber(1)
  void clearSharingLimited() => $_clearField(1);

  @$pb.TagNumber(2)
  LimitSharing_Trigger get trigger => $_getN(1);
  @$pb.TagNumber(2)
  set trigger(LimitSharing_Trigger value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasTrigger() => $_has(1);
  @$pb.TagNumber(2)
  void clearTrigger() => $_clearField(2);

  @$pb.TagNumber(3)
  $fixnum.Int64 get limitSharingSettingTimestamp => $_getI64(2);
  @$pb.TagNumber(3)
  set limitSharingSettingTimestamp($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(3)
  $core.bool hasLimitSharingSettingTimestamp() => $_has(2);
  @$pb.TagNumber(3)
  void clearLimitSharingSettingTimestamp() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.bool get initiatedByMe => $_getBF(3);
  @$pb.TagNumber(4)
  set initiatedByMe($core.bool value) => $_setBool(3, value);
  @$pb.TagNumber(4)
  $core.bool hasInitiatedByMe() => $_has(3);
  @$pb.TagNumber(4)
  void clearInitiatedByMe() => $_clearField(4);
}

class ACP2Setting extends $pb.GeneratedMessage {
  factory ACP2Setting({
    $core.bool? enabled,
    LimitSharing_Trigger? trigger,
    $fixnum.Int64? settingTimestamp,
    $core.bool? initiatedByMe,
  }) {
    final result = ACP2Setting._();
    if (enabled != null) result.enabled = enabled;
    if (trigger != null) result.trigger = trigger;
    if (settingTimestamp != null) result.settingTimestamp = settingTimestamp;
    if (initiatedByMe != null) result.initiatedByMe = initiatedByMe;
    return result;
  }

  ACP2Setting._();

  factory ACP2Setting.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ACP2Setting()..mergeFromBuffer(data, registry);
  factory ACP2Setting.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ACP2Setting()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ACP2Setting',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'WACommon'),
      createEmptyInstance: ACP2Setting.$_createMessage)
    ..aOB(1, _omitFieldNames ? '' : 'enabled')
    ..aE<LimitSharing_Trigger>(2, _omitFieldNames ? '' : 'trigger',
        enumValues: LimitSharing_Trigger.values)
    ..aInt64(3, _omitFieldNames ? '' : 'settingTimestamp',
        protoName: 'settingTimestamp')
    ..aOB(4, _omitFieldNames ? '' : 'initiatedByMe', protoName: 'initiatedByMe')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ACP2Setting clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ACP2Setting copyWith(void Function(ACP2Setting) updates) =>
      super.copyWith((message) => updates(message as ACP2Setting))
          as ACP2Setting;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ACP2Setting() / ACP2Setting.new instead')
  static ACP2Setting create() => ACP2Setting._();
  static $pb.GeneratedMessage $_createMessage() => ACP2Setting._();
  @$core.override
  ACP2Setting createEmptyInstance() => ACP2Setting._();
  @$core.pragma('dart2js:noInline')
  static ACP2Setting getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ACP2Setting>(
          ACP2Setting.$_createMessage);
  static ACP2Setting? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get enabled => $_getBF(0);
  @$pb.TagNumber(1)
  set enabled($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasEnabled() => $_has(0);
  @$pb.TagNumber(1)
  void clearEnabled() => $_clearField(1);

  @$pb.TagNumber(2)
  LimitSharing_Trigger get trigger => $_getN(1);
  @$pb.TagNumber(2)
  set trigger(LimitSharing_Trigger value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasTrigger() => $_has(1);
  @$pb.TagNumber(2)
  void clearTrigger() => $_clearField(2);

  @$pb.TagNumber(3)
  $fixnum.Int64 get settingTimestamp => $_getI64(2);
  @$pb.TagNumber(3)
  set settingTimestamp($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(3)
  $core.bool hasSettingTimestamp() => $_has(2);
  @$pb.TagNumber(3)
  void clearSettingTimestamp() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.bool get initiatedByMe => $_getBF(3);
  @$pb.TagNumber(4)
  set initiatedByMe($core.bool value) => $_setBool(3, value);
  @$pb.TagNumber(4)
  $core.bool hasInitiatedByMe() => $_has(3);
  @$pb.TagNumber(4)
  void clearInitiatedByMe() => $_clearField(4);
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
