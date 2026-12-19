// This is a generated file - do not edit.
//
// Generated from waSyncAction/WAWebProtobufSyncAction.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:fixnum/fixnum.dart' as $fixnum;
import 'package:protobuf/protobuf.dart' as $pb;

import '../waChatLockSettings/WAWebProtobufsChatLockSettings.pb.dart' as $0;
import '../waCommon/WACommon.pb.dart' as $2;
import '../waDeviceCapabilities/WAWebProtobufsDeviceCapabilities.pb.dart' as $1;
import 'WAWebProtobufSyncAction.pbenum.dart';

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

export 'WAWebProtobufSyncAction.pbenum.dart';

class CallLogRecord_ParticipantInfo extends $pb.GeneratedMessage {
  factory CallLogRecord_ParticipantInfo({
    $core.String? userJID,
    CallLogRecord_CallResult? callResult,
    CallLogRecord_GuestInfo? guestInfo,
  }) {
    final result = CallLogRecord_ParticipantInfo._();
    if (userJID != null) result.userJID = userJID;
    if (callResult != null) result.callResult = callResult;
    if (guestInfo != null) result.guestInfo = guestInfo;
    return result;
  }

  CallLogRecord_ParticipantInfo._();

  factory CallLogRecord_ParticipantInfo.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CallLogRecord_ParticipantInfo()..mergeFromBuffer(data, registry);
  factory CallLogRecord_ParticipantInfo.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CallLogRecord_ParticipantInfo()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CallLogRecord.ParticipantInfo',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufSyncAction'),
      createEmptyInstance: CallLogRecord_ParticipantInfo.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'userJID', protoName: 'userJID')
    ..aE<CallLogRecord_CallResult>(2, _omitFieldNames ? '' : 'callResult',
        protoName: 'callResult', enumValues: CallLogRecord_CallResult.values)
    ..aOM<CallLogRecord_GuestInfo>(3, _omitFieldNames ? '' : 'guestInfo',
        protoName: 'guestInfo',
        subBuilder: CallLogRecord_GuestInfo.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CallLogRecord_ParticipantInfo clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CallLogRecord_ParticipantInfo copyWith(
          void Function(CallLogRecord_ParticipantInfo) updates) =>
      super.copyWith(
              (message) => updates(message as CallLogRecord_ParticipantInfo))
          as CallLogRecord_ParticipantInfo;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use CallLogRecord_ParticipantInfo() / CallLogRecord_ParticipantInfo.new instead')
  static CallLogRecord_ParticipantInfo create() =>
      CallLogRecord_ParticipantInfo._();
  static $pb.GeneratedMessage $_createMessage() =>
      CallLogRecord_ParticipantInfo._();
  @$core.override
  CallLogRecord_ParticipantInfo createEmptyInstance() =>
      CallLogRecord_ParticipantInfo._();
  @$core.pragma('dart2js:noInline')
  static CallLogRecord_ParticipantInfo getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<CallLogRecord_ParticipantInfo>(
          CallLogRecord_ParticipantInfo.$_createMessage);
  static CallLogRecord_ParticipantInfo? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get userJID => $_getSZ(0);
  @$pb.TagNumber(1)
  set userJID($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasUserJID() => $_has(0);
  @$pb.TagNumber(1)
  void clearUserJID() => $_clearField(1);

  @$pb.TagNumber(2)
  CallLogRecord_CallResult get callResult => $_getN(1);
  @$pb.TagNumber(2)
  set callResult(CallLogRecord_CallResult value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasCallResult() => $_has(1);
  @$pb.TagNumber(2)
  void clearCallResult() => $_clearField(2);

  @$pb.TagNumber(3)
  CallLogRecord_GuestInfo get guestInfo => $_getN(2);
  @$pb.TagNumber(3)
  set guestInfo(CallLogRecord_GuestInfo value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasGuestInfo() => $_has(2);
  @$pb.TagNumber(3)
  void clearGuestInfo() => $_clearField(3);
  @$pb.TagNumber(3)
  CallLogRecord_GuestInfo ensureGuestInfo() => $_ensure(2);
}

class CallLogRecord_GuestInfo extends $pb.GeneratedMessage {
  factory CallLogRecord_GuestInfo({
    $core.String? pushName,
  }) {
    final result = CallLogRecord_GuestInfo._();
    if (pushName != null) result.pushName = pushName;
    return result;
  }

  CallLogRecord_GuestInfo._();

  factory CallLogRecord_GuestInfo.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CallLogRecord_GuestInfo()..mergeFromBuffer(data, registry);
  factory CallLogRecord_GuestInfo.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CallLogRecord_GuestInfo()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CallLogRecord.GuestInfo',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufSyncAction'),
      createEmptyInstance: CallLogRecord_GuestInfo.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'pushName', protoName: 'pushName')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CallLogRecord_GuestInfo clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CallLogRecord_GuestInfo copyWith(
          void Function(CallLogRecord_GuestInfo) updates) =>
      super.copyWith((message) => updates(message as CallLogRecord_GuestInfo))
          as CallLogRecord_GuestInfo;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use CallLogRecord_GuestInfo() / CallLogRecord_GuestInfo.new instead')
  static CallLogRecord_GuestInfo create() => CallLogRecord_GuestInfo._();
  static $pb.GeneratedMessage $_createMessage() => CallLogRecord_GuestInfo._();
  @$core.override
  CallLogRecord_GuestInfo createEmptyInstance() => CallLogRecord_GuestInfo._();
  @$core.pragma('dart2js:noInline')
  static CallLogRecord_GuestInfo getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<CallLogRecord_GuestInfo>(
          CallLogRecord_GuestInfo.$_createMessage);
  static CallLogRecord_GuestInfo? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get pushName => $_getSZ(0);
  @$pb.TagNumber(1)
  set pushName($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasPushName() => $_has(0);
  @$pb.TagNumber(1)
  void clearPushName() => $_clearField(1);
}

class CallLogRecord extends $pb.GeneratedMessage {
  factory CallLogRecord({
    CallLogRecord_CallResult? callResult,
    $core.bool? isDndMode,
    CallLogRecord_SilenceReason? silenceReason,
    $fixnum.Int64? duration,
    $fixnum.Int64? startTime,
    $core.bool? isIncoming,
    $core.bool? isVideo,
    $core.bool? isCallLink,
    $core.String? callLinkToken,
    $core.String? scheduledCallID,
    $core.String? callID,
    $core.String? callCreatorJID,
    $core.String? groupJID,
    $core.Iterable<CallLogRecord_ParticipantInfo>? participants,
    CallLogRecord_CallType? callType,
  }) {
    final result = CallLogRecord._();
    if (callResult != null) result.callResult = callResult;
    if (isDndMode != null) result.isDndMode = isDndMode;
    if (silenceReason != null) result.silenceReason = silenceReason;
    if (duration != null) result.duration = duration;
    if (startTime != null) result.startTime = startTime;
    if (isIncoming != null) result.isIncoming = isIncoming;
    if (isVideo != null) result.isVideo = isVideo;
    if (isCallLink != null) result.isCallLink = isCallLink;
    if (callLinkToken != null) result.callLinkToken = callLinkToken;
    if (scheduledCallID != null) result.scheduledCallID = scheduledCallID;
    if (callID != null) result.callID = callID;
    if (callCreatorJID != null) result.callCreatorJID = callCreatorJID;
    if (groupJID != null) result.groupJID = groupJID;
    if (participants != null) result.participants.addAll(participants);
    if (callType != null) result.callType = callType;
    return result;
  }

  CallLogRecord._();

  factory CallLogRecord.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CallLogRecord()..mergeFromBuffer(data, registry);
  factory CallLogRecord.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CallLogRecord()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CallLogRecord',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufSyncAction'),
      createEmptyInstance: CallLogRecord.$_createMessage)
    ..aE<CallLogRecord_CallResult>(1, _omitFieldNames ? '' : 'callResult',
        protoName: 'callResult', enumValues: CallLogRecord_CallResult.values)
    ..aOB(2, _omitFieldNames ? '' : 'isDndMode', protoName: 'isDndMode')
    ..aE<CallLogRecord_SilenceReason>(3, _omitFieldNames ? '' : 'silenceReason',
        protoName: 'silenceReason',
        enumValues: CallLogRecord_SilenceReason.values)
    ..aInt64(4, _omitFieldNames ? '' : 'duration')
    ..aInt64(5, _omitFieldNames ? '' : 'startTime', protoName: 'startTime')
    ..aOB(6, _omitFieldNames ? '' : 'isIncoming', protoName: 'isIncoming')
    ..aOB(7, _omitFieldNames ? '' : 'isVideo', protoName: 'isVideo')
    ..aOB(8, _omitFieldNames ? '' : 'isCallLink', protoName: 'isCallLink')
    ..aOS(9, _omitFieldNames ? '' : 'callLinkToken', protoName: 'callLinkToken')
    ..aOS(10, _omitFieldNames ? '' : 'scheduledCallID',
        protoName: 'scheduledCallID')
    ..aOS(11, _omitFieldNames ? '' : 'callID', protoName: 'callID')
    ..aOS(12, _omitFieldNames ? '' : 'callCreatorJID',
        protoName: 'callCreatorJID')
    ..aOS(13, _omitFieldNames ? '' : 'groupJID', protoName: 'groupJID')
    ..pPM<CallLogRecord_ParticipantInfo>(
        14, _omitFieldNames ? '' : 'participants',
        subBuilder: CallLogRecord_ParticipantInfo.$_createMessage)
    ..aE<CallLogRecord_CallType>(15, _omitFieldNames ? '' : 'callType',
        protoName: 'callType', enumValues: CallLogRecord_CallType.values)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CallLogRecord clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CallLogRecord copyWith(void Function(CallLogRecord) updates) =>
      super.copyWith((message) => updates(message as CallLogRecord))
          as CallLogRecord;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use CallLogRecord() / CallLogRecord.new instead')
  static CallLogRecord create() => CallLogRecord._();
  static $pb.GeneratedMessage $_createMessage() => CallLogRecord._();
  @$core.override
  CallLogRecord createEmptyInstance() => CallLogRecord._();
  @$core.pragma('dart2js:noInline')
  static CallLogRecord getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<CallLogRecord>(
          CallLogRecord.$_createMessage);
  static CallLogRecord? _defaultInstance;

  @$pb.TagNumber(1)
  CallLogRecord_CallResult get callResult => $_getN(0);
  @$pb.TagNumber(1)
  set callResult(CallLogRecord_CallResult value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasCallResult() => $_has(0);
  @$pb.TagNumber(1)
  void clearCallResult() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.bool get isDndMode => $_getBF(1);
  @$pb.TagNumber(2)
  set isDndMode($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasIsDndMode() => $_has(1);
  @$pb.TagNumber(2)
  void clearIsDndMode() => $_clearField(2);

  @$pb.TagNumber(3)
  CallLogRecord_SilenceReason get silenceReason => $_getN(2);
  @$pb.TagNumber(3)
  set silenceReason(CallLogRecord_SilenceReason value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasSilenceReason() => $_has(2);
  @$pb.TagNumber(3)
  void clearSilenceReason() => $_clearField(3);

  @$pb.TagNumber(4)
  $fixnum.Int64 get duration => $_getI64(3);
  @$pb.TagNumber(4)
  set duration($fixnum.Int64 value) => $_setInt64(3, value);
  @$pb.TagNumber(4)
  $core.bool hasDuration() => $_has(3);
  @$pb.TagNumber(4)
  void clearDuration() => $_clearField(4);

  @$pb.TagNumber(5)
  $fixnum.Int64 get startTime => $_getI64(4);
  @$pb.TagNumber(5)
  set startTime($fixnum.Int64 value) => $_setInt64(4, value);
  @$pb.TagNumber(5)
  $core.bool hasStartTime() => $_has(4);
  @$pb.TagNumber(5)
  void clearStartTime() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.bool get isIncoming => $_getBF(5);
  @$pb.TagNumber(6)
  set isIncoming($core.bool value) => $_setBool(5, value);
  @$pb.TagNumber(6)
  $core.bool hasIsIncoming() => $_has(5);
  @$pb.TagNumber(6)
  void clearIsIncoming() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.bool get isVideo => $_getBF(6);
  @$pb.TagNumber(7)
  set isVideo($core.bool value) => $_setBool(6, value);
  @$pb.TagNumber(7)
  $core.bool hasIsVideo() => $_has(6);
  @$pb.TagNumber(7)
  void clearIsVideo() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.bool get isCallLink => $_getBF(7);
  @$pb.TagNumber(8)
  set isCallLink($core.bool value) => $_setBool(7, value);
  @$pb.TagNumber(8)
  $core.bool hasIsCallLink() => $_has(7);
  @$pb.TagNumber(8)
  void clearIsCallLink() => $_clearField(8);

  @$pb.TagNumber(9)
  $core.String get callLinkToken => $_getSZ(8);
  @$pb.TagNumber(9)
  set callLinkToken($core.String value) => $_setString(8, value);
  @$pb.TagNumber(9)
  $core.bool hasCallLinkToken() => $_has(8);
  @$pb.TagNumber(9)
  void clearCallLinkToken() => $_clearField(9);

  @$pb.TagNumber(10)
  $core.String get scheduledCallID => $_getSZ(9);
  @$pb.TagNumber(10)
  set scheduledCallID($core.String value) => $_setString(9, value);
  @$pb.TagNumber(10)
  $core.bool hasScheduledCallID() => $_has(9);
  @$pb.TagNumber(10)
  void clearScheduledCallID() => $_clearField(10);

  @$pb.TagNumber(11)
  $core.String get callID => $_getSZ(10);
  @$pb.TagNumber(11)
  set callID($core.String value) => $_setString(10, value);
  @$pb.TagNumber(11)
  $core.bool hasCallID() => $_has(10);
  @$pb.TagNumber(11)
  void clearCallID() => $_clearField(11);

  @$pb.TagNumber(12)
  $core.String get callCreatorJID => $_getSZ(11);
  @$pb.TagNumber(12)
  set callCreatorJID($core.String value) => $_setString(11, value);
  @$pb.TagNumber(12)
  $core.bool hasCallCreatorJID() => $_has(11);
  @$pb.TagNumber(12)
  void clearCallCreatorJID() => $_clearField(12);

  @$pb.TagNumber(13)
  $core.String get groupJID => $_getSZ(12);
  @$pb.TagNumber(13)
  set groupJID($core.String value) => $_setString(12, value);
  @$pb.TagNumber(13)
  $core.bool hasGroupJID() => $_has(12);
  @$pb.TagNumber(13)
  void clearGroupJID() => $_clearField(13);

  @$pb.TagNumber(14)
  $pb.PbList<CallLogRecord_ParticipantInfo> get participants => $_getList(13);

  @$pb.TagNumber(15)
  CallLogRecord_CallType get callType => $_getN(14);
  @$pb.TagNumber(15)
  set callType(CallLogRecord_CallType value) => $_setField(15, value);
  @$pb.TagNumber(15)
  $core.bool hasCallType() => $_has(14);
  @$pb.TagNumber(15)
  void clearCallType() => $_clearField(15);
}

class CommunityNestingStateAction extends $pb.GeneratedMessage {
  factory CommunityNestingStateAction({
    CommunityNestingStateAction_NestingState? nestingState,
  }) {
    final result = CommunityNestingStateAction._();
    if (nestingState != null) result.nestingState = nestingState;
    return result;
  }

  CommunityNestingStateAction._();

  factory CommunityNestingStateAction.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CommunityNestingStateAction()..mergeFromBuffer(data, registry);
  factory CommunityNestingStateAction.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CommunityNestingStateAction()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CommunityNestingStateAction',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufSyncAction'),
      createEmptyInstance: CommunityNestingStateAction.$_createMessage)
    ..aE<CommunityNestingStateAction_NestingState>(
        1, _omitFieldNames ? '' : 'nestingState',
        protoName: 'nestingState',
        enumValues: CommunityNestingStateAction_NestingState.values)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CommunityNestingStateAction clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CommunityNestingStateAction copyWith(
          void Function(CommunityNestingStateAction) updates) =>
      super.copyWith(
              (message) => updates(message as CommunityNestingStateAction))
          as CommunityNestingStateAction;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use CommunityNestingStateAction() / CommunityNestingStateAction.new instead')
  static CommunityNestingStateAction create() =>
      CommunityNestingStateAction._();
  static $pb.GeneratedMessage $_createMessage() =>
      CommunityNestingStateAction._();
  @$core.override
  CommunityNestingStateAction createEmptyInstance() =>
      CommunityNestingStateAction._();
  @$core.pragma('dart2js:noInline')
  static CommunityNestingStateAction getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<CommunityNestingStateAction>(
          CommunityNestingStateAction.$_createMessage);
  static CommunityNestingStateAction? _defaultInstance;

  @$pb.TagNumber(1)
  CommunityNestingStateAction_NestingState get nestingState => $_getN(0);
  @$pb.TagNumber(1)
  set nestingState(CommunityNestingStateAction_NestingState value) =>
      $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasNestingState() => $_has(0);
  @$pb.TagNumber(1)
  void clearNestingState() => $_clearField(1);
}

class ChannelsFolderChatPreferenceAction extends $pb.GeneratedMessage {
  factory ChannelsFolderChatPreferenceAction({
    ChannelsFolderChatPreferenceAction_ChannelsFolderChatPreference? preference,
  }) {
    final result = ChannelsFolderChatPreferenceAction._();
    if (preference != null) result.preference = preference;
    return result;
  }

  ChannelsFolderChatPreferenceAction._();

  factory ChannelsFolderChatPreferenceAction.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ChannelsFolderChatPreferenceAction()..mergeFromBuffer(data, registry);
  factory ChannelsFolderChatPreferenceAction.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ChannelsFolderChatPreferenceAction()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ChannelsFolderChatPreferenceAction',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufSyncAction'),
      createEmptyInstance: ChannelsFolderChatPreferenceAction.$_createMessage)
    ..aE<ChannelsFolderChatPreferenceAction_ChannelsFolderChatPreference>(
        1, _omitFieldNames ? '' : 'preference',
        enumValues:
            ChannelsFolderChatPreferenceAction_ChannelsFolderChatPreference
                .values)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ChannelsFolderChatPreferenceAction clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ChannelsFolderChatPreferenceAction copyWith(
          void Function(ChannelsFolderChatPreferenceAction) updates) =>
      super.copyWith((message) =>
              updates(message as ChannelsFolderChatPreferenceAction))
          as ChannelsFolderChatPreferenceAction;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ChannelsFolderChatPreferenceAction() / ChannelsFolderChatPreferenceAction.new instead')
  static ChannelsFolderChatPreferenceAction create() =>
      ChannelsFolderChatPreferenceAction._();
  static $pb.GeneratedMessage $_createMessage() =>
      ChannelsFolderChatPreferenceAction._();
  @$core.override
  ChannelsFolderChatPreferenceAction createEmptyInstance() =>
      ChannelsFolderChatPreferenceAction._();
  @$core.pragma('dart2js:noInline')
  static ChannelsFolderChatPreferenceAction getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ChannelsFolderChatPreferenceAction>(
          ChannelsFolderChatPreferenceAction.$_createMessage);
  static ChannelsFolderChatPreferenceAction? _defaultInstance;

  @$pb.TagNumber(1)
  ChannelsFolderChatPreferenceAction_ChannelsFolderChatPreference
      get preference => $_getN(0);
  @$pb.TagNumber(1)
  set preference(
          ChannelsFolderChatPreferenceAction_ChannelsFolderChatPreference
              value) =>
      $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasPreference() => $_has(0);
  @$pb.TagNumber(1)
  void clearPreference() => $_clearField(1);
}

class BusinessFolderChatPreferenceAction extends $pb.GeneratedMessage {
  factory BusinessFolderChatPreferenceAction({
    BusinessFolderChatPreferenceAction_BusinessFolderChatPreference? preference,
  }) {
    final result = BusinessFolderChatPreferenceAction._();
    if (preference != null) result.preference = preference;
    return result;
  }

  BusinessFolderChatPreferenceAction._();

  factory BusinessFolderChatPreferenceAction.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BusinessFolderChatPreferenceAction()..mergeFromBuffer(data, registry);
  factory BusinessFolderChatPreferenceAction.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BusinessFolderChatPreferenceAction()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'BusinessFolderChatPreferenceAction',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufSyncAction'),
      createEmptyInstance: BusinessFolderChatPreferenceAction.$_createMessage)
    ..aE<BusinessFolderChatPreferenceAction_BusinessFolderChatPreference>(
        1, _omitFieldNames ? '' : 'preference',
        enumValues:
            BusinessFolderChatPreferenceAction_BusinessFolderChatPreference
                .values)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BusinessFolderChatPreferenceAction clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BusinessFolderChatPreferenceAction copyWith(
          void Function(BusinessFolderChatPreferenceAction) updates) =>
      super.copyWith((message) =>
              updates(message as BusinessFolderChatPreferenceAction))
          as BusinessFolderChatPreferenceAction;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use BusinessFolderChatPreferenceAction() / BusinessFolderChatPreferenceAction.new instead')
  static BusinessFolderChatPreferenceAction create() =>
      BusinessFolderChatPreferenceAction._();
  static $pb.GeneratedMessage $_createMessage() =>
      BusinessFolderChatPreferenceAction._();
  @$core.override
  BusinessFolderChatPreferenceAction createEmptyInstance() =>
      BusinessFolderChatPreferenceAction._();
  @$core.pragma('dart2js:noInline')
  static BusinessFolderChatPreferenceAction getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<BusinessFolderChatPreferenceAction>(
          BusinessFolderChatPreferenceAction.$_createMessage);
  static BusinessFolderChatPreferenceAction? _defaultInstance;

  @$pb.TagNumber(1)
  BusinessFolderChatPreferenceAction_BusinessFolderChatPreference
      get preference => $_getN(0);
  @$pb.TagNumber(1)
  set preference(
          BusinessFolderChatPreferenceAction_BusinessFolderChatPreference
              value) =>
      $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasPreference() => $_has(0);
  @$pb.TagNumber(1)
  void clearPreference() => $_clearField(1);
}

class GroupHistoryToggleAction extends $pb.GeneratedMessage {
  factory GroupHistoryToggleAction({
    GroupHistoryToggleAction_GroupHistoryToggleMode? groupHistoryToggleMode,
  }) {
    final result = GroupHistoryToggleAction._();
    if (groupHistoryToggleMode != null)
      result.groupHistoryToggleMode = groupHistoryToggleMode;
    return result;
  }

  GroupHistoryToggleAction._();

  factory GroupHistoryToggleAction.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GroupHistoryToggleAction()..mergeFromBuffer(data, registry);
  factory GroupHistoryToggleAction.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GroupHistoryToggleAction()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GroupHistoryToggleAction',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufSyncAction'),
      createEmptyInstance: GroupHistoryToggleAction.$_createMessage)
    ..aE<GroupHistoryToggleAction_GroupHistoryToggleMode>(
        1, _omitFieldNames ? '' : 'groupHistoryToggleMode',
        protoName: 'groupHistoryToggleMode',
        enumValues: GroupHistoryToggleAction_GroupHistoryToggleMode.values)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GroupHistoryToggleAction clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GroupHistoryToggleAction copyWith(
          void Function(GroupHistoryToggleAction) updates) =>
      super.copyWith((message) => updates(message as GroupHistoryToggleAction))
          as GroupHistoryToggleAction;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use GroupHistoryToggleAction() / GroupHistoryToggleAction.new instead')
  static GroupHistoryToggleAction create() => GroupHistoryToggleAction._();
  static $pb.GeneratedMessage $_createMessage() => GroupHistoryToggleAction._();
  @$core.override
  GroupHistoryToggleAction createEmptyInstance() =>
      GroupHistoryToggleAction._();
  @$core.pragma('dart2js:noInline')
  static GroupHistoryToggleAction getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GroupHistoryToggleAction>(
          GroupHistoryToggleAction.$_createMessage);
  static GroupHistoryToggleAction? _defaultInstance;

  @$pb.TagNumber(1)
  GroupHistoryToggleAction_GroupHistoryToggleMode get groupHistoryToggleMode =>
      $_getN(0);
  @$pb.TagNumber(1)
  set groupHistoryToggleMode(
          GroupHistoryToggleAction_GroupHistoryToggleMode value) =>
      $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasGroupHistoryToggleMode() => $_has(0);
  @$pb.TagNumber(1)
  void clearGroupHistoryToggleMode() => $_clearField(1);
}

class WASARootSecretAction_RootSecretEntry extends $pb.GeneratedMessage {
  factory WASARootSecretAction_RootSecretEntry({
    $core.String? iD,
    $core.List<$core.int>? rootSecret,
    $fixnum.Int64? epoch,
    WASARootSecretAction_RootSecretEntry_Status? status,
  }) {
    final result = WASARootSecretAction_RootSecretEntry._();
    if (iD != null) result.iD = iD;
    if (rootSecret != null) result.rootSecret = rootSecret;
    if (epoch != null) result.epoch = epoch;
    if (status != null) result.status = status;
    return result;
  }

  WASARootSecretAction_RootSecretEntry._();

  factory WASARootSecretAction_RootSecretEntry.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      WASARootSecretAction_RootSecretEntry()..mergeFromBuffer(data, registry);
  factory WASARootSecretAction_RootSecretEntry.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      WASARootSecretAction_RootSecretEntry()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'WASARootSecretAction.RootSecretEntry',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufSyncAction'),
      createEmptyInstance: WASARootSecretAction_RootSecretEntry.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'ID', protoName: 'ID')
    ..a<$core.List<$core.int>>(
        2, _omitFieldNames ? '' : 'rootSecret', $pb.PbFieldType.OY,
        protoName: 'rootSecret')
    ..aInt64(3, _omitFieldNames ? '' : 'epoch')
    ..aE<WASARootSecretAction_RootSecretEntry_Status>(
        4, _omitFieldNames ? '' : 'status',
        enumValues: WASARootSecretAction_RootSecretEntry_Status.values)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  WASARootSecretAction_RootSecretEntry clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  WASARootSecretAction_RootSecretEntry copyWith(
          void Function(WASARootSecretAction_RootSecretEntry) updates) =>
      super.copyWith((message) =>
              updates(message as WASARootSecretAction_RootSecretEntry))
          as WASARootSecretAction_RootSecretEntry;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use WASARootSecretAction_RootSecretEntry() / WASARootSecretAction_RootSecretEntry.new instead')
  static WASARootSecretAction_RootSecretEntry create() =>
      WASARootSecretAction_RootSecretEntry._();
  static $pb.GeneratedMessage $_createMessage() =>
      WASARootSecretAction_RootSecretEntry._();
  @$core.override
  WASARootSecretAction_RootSecretEntry createEmptyInstance() =>
      WASARootSecretAction_RootSecretEntry._();
  @$core.pragma('dart2js:noInline')
  static WASARootSecretAction_RootSecretEntry getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<
              WASARootSecretAction_RootSecretEntry>(
          WASARootSecretAction_RootSecretEntry.$_createMessage);
  static WASARootSecretAction_RootSecretEntry? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get iD => $_getSZ(0);
  @$pb.TagNumber(1)
  set iD($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasID() => $_has(0);
  @$pb.TagNumber(1)
  void clearID() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.List<$core.int> get rootSecret => $_getN(1);
  @$pb.TagNumber(2)
  set rootSecret($core.List<$core.int> value) => $_setBytes(1, value);
  @$pb.TagNumber(2)
  $core.bool hasRootSecret() => $_has(1);
  @$pb.TagNumber(2)
  void clearRootSecret() => $_clearField(2);

  @$pb.TagNumber(3)
  $fixnum.Int64 get epoch => $_getI64(2);
  @$pb.TagNumber(3)
  set epoch($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(3)
  $core.bool hasEpoch() => $_has(2);
  @$pb.TagNumber(3)
  void clearEpoch() => $_clearField(3);

  @$pb.TagNumber(4)
  WASARootSecretAction_RootSecretEntry_Status get status => $_getN(3);
  @$pb.TagNumber(4)
  set status(WASARootSecretAction_RootSecretEntry_Status value) =>
      $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasStatus() => $_has(3);
  @$pb.TagNumber(4)
  void clearStatus() => $_clearField(4);
}

class WASARootSecretAction extends $pb.GeneratedMessage {
  factory WASARootSecretAction({
    $core.Iterable<WASARootSecretAction_RootSecretEntry>? secrets,
  }) {
    final result = WASARootSecretAction._();
    if (secrets != null) result.secrets.addAll(secrets);
    return result;
  }

  WASARootSecretAction._();

  factory WASARootSecretAction.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      WASARootSecretAction()..mergeFromBuffer(data, registry);
  factory WASARootSecretAction.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      WASARootSecretAction()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'WASARootSecretAction',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufSyncAction'),
      createEmptyInstance: WASARootSecretAction.$_createMessage)
    ..pPM<WASARootSecretAction_RootSecretEntry>(
        1, _omitFieldNames ? '' : 'secrets',
        subBuilder: WASARootSecretAction_RootSecretEntry.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  WASARootSecretAction clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  WASARootSecretAction copyWith(void Function(WASARootSecretAction) updates) =>
      super.copyWith((message) => updates(message as WASARootSecretAction))
          as WASARootSecretAction;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use WASARootSecretAction() / WASARootSecretAction.new instead')
  static WASARootSecretAction create() => WASARootSecretAction._();
  static $pb.GeneratedMessage $_createMessage() => WASARootSecretAction._();
  @$core.override
  WASARootSecretAction createEmptyInstance() => WASARootSecretAction._();
  @$core.pragma('dart2js:noInline')
  static WASARootSecretAction getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<WASARootSecretAction>(
          WASARootSecretAction.$_createMessage);
  static WASARootSecretAction? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<WASARootSecretAction_RootSecretEntry> get secrets => $_getList(0);
}

class SettingsSyncAction extends $pb.GeneratedMessage {
  factory SettingsSyncAction({
    $core.bool? startAtLogin,
    $core.bool? minimizeToTray,
    $core.String? language,
    $core.bool? replaceTextWithEmoji,
    SettingsSyncAction_DisplayMode? bannerNotificationDisplayMode,
    SettingsSyncAction_DisplayMode? unreadCounterBadgeDisplayMode,
    $core.bool? isMessagesNotificationEnabled,
    $core.bool? isCallsNotificationEnabled,
    $core.bool? isReactionsNotificationEnabled,
    $core.bool? isStatusReactionsNotificationEnabled,
    $core.bool? isTextPreviewForNotificationEnabled,
    $core.int? defaultNotificationToneID,
    $core.int? groupDefaultNotificationToneID,
    $core.int? appTheme,
    $core.int? wallpaperID,
    $core.bool? isDoodleWallpaperEnabled,
    $core.int? fontSize,
    $core.bool? isPhotosAutodownloadEnabled,
    $core.bool? isAudiosAutodownloadEnabled,
    $core.bool? isVideosAutodownloadEnabled,
    $core.bool? isDocumentsAutodownloadEnabled,
    $core.bool? disableLinkPreviews,
    $core.int? notificationToneID,
    SettingsSyncAction_MediaQualitySetting? mediaUploadQuality,
    $core.bool? isSpellCheckEnabled,
    $core.bool? isEnterToSendEnabled,
    $core.bool? isGroupMessageNotificationEnabled,
    $core.bool? isGroupReactionsNotificationEnabled,
    $core.bool? isStatusNotificationEnabled,
    $core.int? statusNotificationToneID,
    $core.bool? shouldPlaySoundForCallNotification,
    $core.String? chatThemeID,
    $core.String? colorSchemeID,
    $core.String? stockWallpaperImageID,
    SettingsSyncAction_MediaAutoDownloadQualitySetting?
        mediaAutoDownloadQuality,
  }) {
    final result = SettingsSyncAction._();
    if (startAtLogin != null) result.startAtLogin = startAtLogin;
    if (minimizeToTray != null) result.minimizeToTray = minimizeToTray;
    if (language != null) result.language = language;
    if (replaceTextWithEmoji != null)
      result.replaceTextWithEmoji = replaceTextWithEmoji;
    if (bannerNotificationDisplayMode != null)
      result.bannerNotificationDisplayMode = bannerNotificationDisplayMode;
    if (unreadCounterBadgeDisplayMode != null)
      result.unreadCounterBadgeDisplayMode = unreadCounterBadgeDisplayMode;
    if (isMessagesNotificationEnabled != null)
      result.isMessagesNotificationEnabled = isMessagesNotificationEnabled;
    if (isCallsNotificationEnabled != null)
      result.isCallsNotificationEnabled = isCallsNotificationEnabled;
    if (isReactionsNotificationEnabled != null)
      result.isReactionsNotificationEnabled = isReactionsNotificationEnabled;
    if (isStatusReactionsNotificationEnabled != null)
      result.isStatusReactionsNotificationEnabled =
          isStatusReactionsNotificationEnabled;
    if (isTextPreviewForNotificationEnabled != null)
      result.isTextPreviewForNotificationEnabled =
          isTextPreviewForNotificationEnabled;
    if (defaultNotificationToneID != null)
      result.defaultNotificationToneID = defaultNotificationToneID;
    if (groupDefaultNotificationToneID != null)
      result.groupDefaultNotificationToneID = groupDefaultNotificationToneID;
    if (appTheme != null) result.appTheme = appTheme;
    if (wallpaperID != null) result.wallpaperID = wallpaperID;
    if (isDoodleWallpaperEnabled != null)
      result.isDoodleWallpaperEnabled = isDoodleWallpaperEnabled;
    if (fontSize != null) result.fontSize = fontSize;
    if (isPhotosAutodownloadEnabled != null)
      result.isPhotosAutodownloadEnabled = isPhotosAutodownloadEnabled;
    if (isAudiosAutodownloadEnabled != null)
      result.isAudiosAutodownloadEnabled = isAudiosAutodownloadEnabled;
    if (isVideosAutodownloadEnabled != null)
      result.isVideosAutodownloadEnabled = isVideosAutodownloadEnabled;
    if (isDocumentsAutodownloadEnabled != null)
      result.isDocumentsAutodownloadEnabled = isDocumentsAutodownloadEnabled;
    if (disableLinkPreviews != null)
      result.disableLinkPreviews = disableLinkPreviews;
    if (notificationToneID != null)
      result.notificationToneID = notificationToneID;
    if (mediaUploadQuality != null)
      result.mediaUploadQuality = mediaUploadQuality;
    if (isSpellCheckEnabled != null)
      result.isSpellCheckEnabled = isSpellCheckEnabled;
    if (isEnterToSendEnabled != null)
      result.isEnterToSendEnabled = isEnterToSendEnabled;
    if (isGroupMessageNotificationEnabled != null)
      result.isGroupMessageNotificationEnabled =
          isGroupMessageNotificationEnabled;
    if (isGroupReactionsNotificationEnabled != null)
      result.isGroupReactionsNotificationEnabled =
          isGroupReactionsNotificationEnabled;
    if (isStatusNotificationEnabled != null)
      result.isStatusNotificationEnabled = isStatusNotificationEnabled;
    if (statusNotificationToneID != null)
      result.statusNotificationToneID = statusNotificationToneID;
    if (shouldPlaySoundForCallNotification != null)
      result.shouldPlaySoundForCallNotification =
          shouldPlaySoundForCallNotification;
    if (chatThemeID != null) result.chatThemeID = chatThemeID;
    if (colorSchemeID != null) result.colorSchemeID = colorSchemeID;
    if (stockWallpaperImageID != null)
      result.stockWallpaperImageID = stockWallpaperImageID;
    if (mediaAutoDownloadQuality != null)
      result.mediaAutoDownloadQuality = mediaAutoDownloadQuality;
    return result;
  }

  SettingsSyncAction._();

  factory SettingsSyncAction.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SettingsSyncAction()..mergeFromBuffer(data, registry);
  factory SettingsSyncAction.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SettingsSyncAction()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SettingsSyncAction',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufSyncAction'),
      createEmptyInstance: SettingsSyncAction.$_createMessage)
    ..aOB(1, _omitFieldNames ? '' : 'startAtLogin', protoName: 'startAtLogin')
    ..aOB(2, _omitFieldNames ? '' : 'minimizeToTray',
        protoName: 'minimizeToTray')
    ..aOS(3, _omitFieldNames ? '' : 'language')
    ..aOB(4, _omitFieldNames ? '' : 'replaceTextWithEmoji',
        protoName: 'replaceTextWithEmoji')
    ..aE<SettingsSyncAction_DisplayMode>(
        5, _omitFieldNames ? '' : 'bannerNotificationDisplayMode',
        protoName: 'bannerNotificationDisplayMode',
        enumValues: SettingsSyncAction_DisplayMode.values)
    ..aE<SettingsSyncAction_DisplayMode>(
        6, _omitFieldNames ? '' : 'unreadCounterBadgeDisplayMode',
        protoName: 'unreadCounterBadgeDisplayMode',
        enumValues: SettingsSyncAction_DisplayMode.values)
    ..aOB(7, _omitFieldNames ? '' : 'isMessagesNotificationEnabled',
        protoName: 'isMessagesNotificationEnabled')
    ..aOB(8, _omitFieldNames ? '' : 'isCallsNotificationEnabled',
        protoName: 'isCallsNotificationEnabled')
    ..aOB(9, _omitFieldNames ? '' : 'isReactionsNotificationEnabled',
        protoName: 'isReactionsNotificationEnabled')
    ..aOB(10, _omitFieldNames ? '' : 'isStatusReactionsNotificationEnabled',
        protoName: 'isStatusReactionsNotificationEnabled')
    ..aOB(11, _omitFieldNames ? '' : 'isTextPreviewForNotificationEnabled',
        protoName: 'isTextPreviewForNotificationEnabled')
    ..aI(12, _omitFieldNames ? '' : 'defaultNotificationToneID',
        protoName: 'defaultNotificationToneID')
    ..aI(13, _omitFieldNames ? '' : 'groupDefaultNotificationToneID',
        protoName: 'groupDefaultNotificationToneID')
    ..aI(14, _omitFieldNames ? '' : 'appTheme', protoName: 'appTheme')
    ..aI(15, _omitFieldNames ? '' : 'wallpaperID', protoName: 'wallpaperID')
    ..aOB(16, _omitFieldNames ? '' : 'isDoodleWallpaperEnabled',
        protoName: 'isDoodleWallpaperEnabled')
    ..aI(17, _omitFieldNames ? '' : 'fontSize', protoName: 'fontSize')
    ..aOB(18, _omitFieldNames ? '' : 'isPhotosAutodownloadEnabled',
        protoName: 'isPhotosAutodownloadEnabled')
    ..aOB(19, _omitFieldNames ? '' : 'isAudiosAutodownloadEnabled',
        protoName: 'isAudiosAutodownloadEnabled')
    ..aOB(20, _omitFieldNames ? '' : 'isVideosAutodownloadEnabled',
        protoName: 'isVideosAutodownloadEnabled')
    ..aOB(21, _omitFieldNames ? '' : 'isDocumentsAutodownloadEnabled',
        protoName: 'isDocumentsAutodownloadEnabled')
    ..aOB(22, _omitFieldNames ? '' : 'disableLinkPreviews',
        protoName: 'disableLinkPreviews')
    ..aI(23, _omitFieldNames ? '' : 'notificationToneID',
        protoName: 'notificationToneID')
    ..aE<SettingsSyncAction_MediaQualitySetting>(
        24, _omitFieldNames ? '' : 'mediaUploadQuality',
        protoName: 'mediaUploadQuality',
        enumValues: SettingsSyncAction_MediaQualitySetting.values)
    ..aOB(25, _omitFieldNames ? '' : 'isSpellCheckEnabled',
        protoName: 'isSpellCheckEnabled')
    ..aOB(26, _omitFieldNames ? '' : 'isEnterToSendEnabled',
        protoName: 'isEnterToSendEnabled')
    ..aOB(27, _omitFieldNames ? '' : 'isGroupMessageNotificationEnabled',
        protoName: 'isGroupMessageNotificationEnabled')
    ..aOB(28, _omitFieldNames ? '' : 'isGroupReactionsNotificationEnabled',
        protoName: 'isGroupReactionsNotificationEnabled')
    ..aOB(29, _omitFieldNames ? '' : 'isStatusNotificationEnabled',
        protoName: 'isStatusNotificationEnabled')
    ..aI(30, _omitFieldNames ? '' : 'statusNotificationToneID',
        protoName: 'statusNotificationToneID')
    ..aOB(31, _omitFieldNames ? '' : 'shouldPlaySoundForCallNotification',
        protoName: 'shouldPlaySoundForCallNotification')
    ..aOS(32, _omitFieldNames ? '' : 'chatThemeID', protoName: 'chatThemeID')
    ..aOS(33, _omitFieldNames ? '' : 'colorSchemeID',
        protoName: 'colorSchemeID')
    ..aOS(34, _omitFieldNames ? '' : 'stockWallpaperImageID',
        protoName: 'stockWallpaperImageID')
    ..aE<SettingsSyncAction_MediaAutoDownloadQualitySetting>(
        35, _omitFieldNames ? '' : 'mediaAutoDownloadQuality',
        protoName: 'mediaAutoDownloadQuality',
        enumValues: SettingsSyncAction_MediaAutoDownloadQualitySetting.values)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SettingsSyncAction clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SettingsSyncAction copyWith(void Function(SettingsSyncAction) updates) =>
      super.copyWith((message) => updates(message as SettingsSyncAction))
          as SettingsSyncAction;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use SettingsSyncAction() / SettingsSyncAction.new instead')
  static SettingsSyncAction create() => SettingsSyncAction._();
  static $pb.GeneratedMessage $_createMessage() => SettingsSyncAction._();
  @$core.override
  SettingsSyncAction createEmptyInstance() => SettingsSyncAction._();
  @$core.pragma('dart2js:noInline')
  static SettingsSyncAction getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SettingsSyncAction>(
          SettingsSyncAction.$_createMessage);
  static SettingsSyncAction? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get startAtLogin => $_getBF(0);
  @$pb.TagNumber(1)
  set startAtLogin($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasStartAtLogin() => $_has(0);
  @$pb.TagNumber(1)
  void clearStartAtLogin() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.bool get minimizeToTray => $_getBF(1);
  @$pb.TagNumber(2)
  set minimizeToTray($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasMinimizeToTray() => $_has(1);
  @$pb.TagNumber(2)
  void clearMinimizeToTray() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get language => $_getSZ(2);
  @$pb.TagNumber(3)
  set language($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasLanguage() => $_has(2);
  @$pb.TagNumber(3)
  void clearLanguage() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.bool get replaceTextWithEmoji => $_getBF(3);
  @$pb.TagNumber(4)
  set replaceTextWithEmoji($core.bool value) => $_setBool(3, value);
  @$pb.TagNumber(4)
  $core.bool hasReplaceTextWithEmoji() => $_has(3);
  @$pb.TagNumber(4)
  void clearReplaceTextWithEmoji() => $_clearField(4);

  @$pb.TagNumber(5)
  SettingsSyncAction_DisplayMode get bannerNotificationDisplayMode => $_getN(4);
  @$pb.TagNumber(5)
  set bannerNotificationDisplayMode(SettingsSyncAction_DisplayMode value) =>
      $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasBannerNotificationDisplayMode() => $_has(4);
  @$pb.TagNumber(5)
  void clearBannerNotificationDisplayMode() => $_clearField(5);

  @$pb.TagNumber(6)
  SettingsSyncAction_DisplayMode get unreadCounterBadgeDisplayMode => $_getN(5);
  @$pb.TagNumber(6)
  set unreadCounterBadgeDisplayMode(SettingsSyncAction_DisplayMode value) =>
      $_setField(6, value);
  @$pb.TagNumber(6)
  $core.bool hasUnreadCounterBadgeDisplayMode() => $_has(5);
  @$pb.TagNumber(6)
  void clearUnreadCounterBadgeDisplayMode() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.bool get isMessagesNotificationEnabled => $_getBF(6);
  @$pb.TagNumber(7)
  set isMessagesNotificationEnabled($core.bool value) => $_setBool(6, value);
  @$pb.TagNumber(7)
  $core.bool hasIsMessagesNotificationEnabled() => $_has(6);
  @$pb.TagNumber(7)
  void clearIsMessagesNotificationEnabled() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.bool get isCallsNotificationEnabled => $_getBF(7);
  @$pb.TagNumber(8)
  set isCallsNotificationEnabled($core.bool value) => $_setBool(7, value);
  @$pb.TagNumber(8)
  $core.bool hasIsCallsNotificationEnabled() => $_has(7);
  @$pb.TagNumber(8)
  void clearIsCallsNotificationEnabled() => $_clearField(8);

  @$pb.TagNumber(9)
  $core.bool get isReactionsNotificationEnabled => $_getBF(8);
  @$pb.TagNumber(9)
  set isReactionsNotificationEnabled($core.bool value) => $_setBool(8, value);
  @$pb.TagNumber(9)
  $core.bool hasIsReactionsNotificationEnabled() => $_has(8);
  @$pb.TagNumber(9)
  void clearIsReactionsNotificationEnabled() => $_clearField(9);

  @$pb.TagNumber(10)
  $core.bool get isStatusReactionsNotificationEnabled => $_getBF(9);
  @$pb.TagNumber(10)
  set isStatusReactionsNotificationEnabled($core.bool value) =>
      $_setBool(9, value);
  @$pb.TagNumber(10)
  $core.bool hasIsStatusReactionsNotificationEnabled() => $_has(9);
  @$pb.TagNumber(10)
  void clearIsStatusReactionsNotificationEnabled() => $_clearField(10);

  @$pb.TagNumber(11)
  $core.bool get isTextPreviewForNotificationEnabled => $_getBF(10);
  @$pb.TagNumber(11)
  set isTextPreviewForNotificationEnabled($core.bool value) =>
      $_setBool(10, value);
  @$pb.TagNumber(11)
  $core.bool hasIsTextPreviewForNotificationEnabled() => $_has(10);
  @$pb.TagNumber(11)
  void clearIsTextPreviewForNotificationEnabled() => $_clearField(11);

  @$pb.TagNumber(12)
  $core.int get defaultNotificationToneID => $_getIZ(11);
  @$pb.TagNumber(12)
  set defaultNotificationToneID($core.int value) => $_setSignedInt32(11, value);
  @$pb.TagNumber(12)
  $core.bool hasDefaultNotificationToneID() => $_has(11);
  @$pb.TagNumber(12)
  void clearDefaultNotificationToneID() => $_clearField(12);

  @$pb.TagNumber(13)
  $core.int get groupDefaultNotificationToneID => $_getIZ(12);
  @$pb.TagNumber(13)
  set groupDefaultNotificationToneID($core.int value) =>
      $_setSignedInt32(12, value);
  @$pb.TagNumber(13)
  $core.bool hasGroupDefaultNotificationToneID() => $_has(12);
  @$pb.TagNumber(13)
  void clearGroupDefaultNotificationToneID() => $_clearField(13);

  @$pb.TagNumber(14)
  $core.int get appTheme => $_getIZ(13);
  @$pb.TagNumber(14)
  set appTheme($core.int value) => $_setSignedInt32(13, value);
  @$pb.TagNumber(14)
  $core.bool hasAppTheme() => $_has(13);
  @$pb.TagNumber(14)
  void clearAppTheme() => $_clearField(14);

  @$pb.TagNumber(15)
  $core.int get wallpaperID => $_getIZ(14);
  @$pb.TagNumber(15)
  set wallpaperID($core.int value) => $_setSignedInt32(14, value);
  @$pb.TagNumber(15)
  $core.bool hasWallpaperID() => $_has(14);
  @$pb.TagNumber(15)
  void clearWallpaperID() => $_clearField(15);

  @$pb.TagNumber(16)
  $core.bool get isDoodleWallpaperEnabled => $_getBF(15);
  @$pb.TagNumber(16)
  set isDoodleWallpaperEnabled($core.bool value) => $_setBool(15, value);
  @$pb.TagNumber(16)
  $core.bool hasIsDoodleWallpaperEnabled() => $_has(15);
  @$pb.TagNumber(16)
  void clearIsDoodleWallpaperEnabled() => $_clearField(16);

  @$pb.TagNumber(17)
  $core.int get fontSize => $_getIZ(16);
  @$pb.TagNumber(17)
  set fontSize($core.int value) => $_setSignedInt32(16, value);
  @$pb.TagNumber(17)
  $core.bool hasFontSize() => $_has(16);
  @$pb.TagNumber(17)
  void clearFontSize() => $_clearField(17);

  @$pb.TagNumber(18)
  $core.bool get isPhotosAutodownloadEnabled => $_getBF(17);
  @$pb.TagNumber(18)
  set isPhotosAutodownloadEnabled($core.bool value) => $_setBool(17, value);
  @$pb.TagNumber(18)
  $core.bool hasIsPhotosAutodownloadEnabled() => $_has(17);
  @$pb.TagNumber(18)
  void clearIsPhotosAutodownloadEnabled() => $_clearField(18);

  @$pb.TagNumber(19)
  $core.bool get isAudiosAutodownloadEnabled => $_getBF(18);
  @$pb.TagNumber(19)
  set isAudiosAutodownloadEnabled($core.bool value) => $_setBool(18, value);
  @$pb.TagNumber(19)
  $core.bool hasIsAudiosAutodownloadEnabled() => $_has(18);
  @$pb.TagNumber(19)
  void clearIsAudiosAutodownloadEnabled() => $_clearField(19);

  @$pb.TagNumber(20)
  $core.bool get isVideosAutodownloadEnabled => $_getBF(19);
  @$pb.TagNumber(20)
  set isVideosAutodownloadEnabled($core.bool value) => $_setBool(19, value);
  @$pb.TagNumber(20)
  $core.bool hasIsVideosAutodownloadEnabled() => $_has(19);
  @$pb.TagNumber(20)
  void clearIsVideosAutodownloadEnabled() => $_clearField(20);

  @$pb.TagNumber(21)
  $core.bool get isDocumentsAutodownloadEnabled => $_getBF(20);
  @$pb.TagNumber(21)
  set isDocumentsAutodownloadEnabled($core.bool value) => $_setBool(20, value);
  @$pb.TagNumber(21)
  $core.bool hasIsDocumentsAutodownloadEnabled() => $_has(20);
  @$pb.TagNumber(21)
  void clearIsDocumentsAutodownloadEnabled() => $_clearField(21);

  @$pb.TagNumber(22)
  $core.bool get disableLinkPreviews => $_getBF(21);
  @$pb.TagNumber(22)
  set disableLinkPreviews($core.bool value) => $_setBool(21, value);
  @$pb.TagNumber(22)
  $core.bool hasDisableLinkPreviews() => $_has(21);
  @$pb.TagNumber(22)
  void clearDisableLinkPreviews() => $_clearField(22);

  @$pb.TagNumber(23)
  $core.int get notificationToneID => $_getIZ(22);
  @$pb.TagNumber(23)
  set notificationToneID($core.int value) => $_setSignedInt32(22, value);
  @$pb.TagNumber(23)
  $core.bool hasNotificationToneID() => $_has(22);
  @$pb.TagNumber(23)
  void clearNotificationToneID() => $_clearField(23);

  @$pb.TagNumber(24)
  SettingsSyncAction_MediaQualitySetting get mediaUploadQuality => $_getN(23);
  @$pb.TagNumber(24)
  set mediaUploadQuality(SettingsSyncAction_MediaQualitySetting value) =>
      $_setField(24, value);
  @$pb.TagNumber(24)
  $core.bool hasMediaUploadQuality() => $_has(23);
  @$pb.TagNumber(24)
  void clearMediaUploadQuality() => $_clearField(24);

  @$pb.TagNumber(25)
  $core.bool get isSpellCheckEnabled => $_getBF(24);
  @$pb.TagNumber(25)
  set isSpellCheckEnabled($core.bool value) => $_setBool(24, value);
  @$pb.TagNumber(25)
  $core.bool hasIsSpellCheckEnabled() => $_has(24);
  @$pb.TagNumber(25)
  void clearIsSpellCheckEnabled() => $_clearField(25);

  @$pb.TagNumber(26)
  $core.bool get isEnterToSendEnabled => $_getBF(25);
  @$pb.TagNumber(26)
  set isEnterToSendEnabled($core.bool value) => $_setBool(25, value);
  @$pb.TagNumber(26)
  $core.bool hasIsEnterToSendEnabled() => $_has(25);
  @$pb.TagNumber(26)
  void clearIsEnterToSendEnabled() => $_clearField(26);

  @$pb.TagNumber(27)
  $core.bool get isGroupMessageNotificationEnabled => $_getBF(26);
  @$pb.TagNumber(27)
  set isGroupMessageNotificationEnabled($core.bool value) =>
      $_setBool(26, value);
  @$pb.TagNumber(27)
  $core.bool hasIsGroupMessageNotificationEnabled() => $_has(26);
  @$pb.TagNumber(27)
  void clearIsGroupMessageNotificationEnabled() => $_clearField(27);

  @$pb.TagNumber(28)
  $core.bool get isGroupReactionsNotificationEnabled => $_getBF(27);
  @$pb.TagNumber(28)
  set isGroupReactionsNotificationEnabled($core.bool value) =>
      $_setBool(27, value);
  @$pb.TagNumber(28)
  $core.bool hasIsGroupReactionsNotificationEnabled() => $_has(27);
  @$pb.TagNumber(28)
  void clearIsGroupReactionsNotificationEnabled() => $_clearField(28);

  @$pb.TagNumber(29)
  $core.bool get isStatusNotificationEnabled => $_getBF(28);
  @$pb.TagNumber(29)
  set isStatusNotificationEnabled($core.bool value) => $_setBool(28, value);
  @$pb.TagNumber(29)
  $core.bool hasIsStatusNotificationEnabled() => $_has(28);
  @$pb.TagNumber(29)
  void clearIsStatusNotificationEnabled() => $_clearField(29);

  @$pb.TagNumber(30)
  $core.int get statusNotificationToneID => $_getIZ(29);
  @$pb.TagNumber(30)
  set statusNotificationToneID($core.int value) => $_setSignedInt32(29, value);
  @$pb.TagNumber(30)
  $core.bool hasStatusNotificationToneID() => $_has(29);
  @$pb.TagNumber(30)
  void clearStatusNotificationToneID() => $_clearField(30);

  @$pb.TagNumber(31)
  $core.bool get shouldPlaySoundForCallNotification => $_getBF(30);
  @$pb.TagNumber(31)
  set shouldPlaySoundForCallNotification($core.bool value) =>
      $_setBool(30, value);
  @$pb.TagNumber(31)
  $core.bool hasShouldPlaySoundForCallNotification() => $_has(30);
  @$pb.TagNumber(31)
  void clearShouldPlaySoundForCallNotification() => $_clearField(31);

  @$pb.TagNumber(32)
  $core.String get chatThemeID => $_getSZ(31);
  @$pb.TagNumber(32)
  set chatThemeID($core.String value) => $_setString(31, value);
  @$pb.TagNumber(32)
  $core.bool hasChatThemeID() => $_has(31);
  @$pb.TagNumber(32)
  void clearChatThemeID() => $_clearField(32);

  @$pb.TagNumber(33)
  $core.String get colorSchemeID => $_getSZ(32);
  @$pb.TagNumber(33)
  set colorSchemeID($core.String value) => $_setString(32, value);
  @$pb.TagNumber(33)
  $core.bool hasColorSchemeID() => $_has(32);
  @$pb.TagNumber(33)
  void clearColorSchemeID() => $_clearField(33);

  @$pb.TagNumber(34)
  $core.String get stockWallpaperImageID => $_getSZ(33);
  @$pb.TagNumber(34)
  set stockWallpaperImageID($core.String value) => $_setString(33, value);
  @$pb.TagNumber(34)
  $core.bool hasStockWallpaperImageID() => $_has(33);
  @$pb.TagNumber(34)
  void clearStockWallpaperImageID() => $_clearField(34);

  @$pb.TagNumber(35)
  SettingsSyncAction_MediaAutoDownloadQualitySetting
      get mediaAutoDownloadQuality => $_getN(34);
  @$pb.TagNumber(35)
  set mediaAutoDownloadQuality(
          SettingsSyncAction_MediaAutoDownloadQualitySetting value) =>
      $_setField(35, value);
  @$pb.TagNumber(35)
  $core.bool hasMediaAutoDownloadQuality() => $_has(34);
  @$pb.TagNumber(35)
  void clearMediaAutoDownloadQuality() => $_clearField(35);
}

class InteractiveMessageAction extends $pb.GeneratedMessage {
  factory InteractiveMessageAction({
    InteractiveMessageAction_InteractiveMessageActionMode? type,
    $core.String? agmID,
  }) {
    final result = InteractiveMessageAction._();
    if (type != null) result.type = type;
    if (agmID != null) result.agmID = agmID;
    return result;
  }

  InteractiveMessageAction._();

  factory InteractiveMessageAction.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      InteractiveMessageAction()..mergeFromBuffer(data, registry);
  factory InteractiveMessageAction.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      InteractiveMessageAction()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'InteractiveMessageAction',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufSyncAction'),
      createEmptyInstance: InteractiveMessageAction.$_createMessage)
    ..aE<InteractiveMessageAction_InteractiveMessageActionMode>(
        1, _omitFieldNames ? '' : 'type',
        fieldType: $pb.PbFieldType.QE,
        enumValues:
            InteractiveMessageAction_InteractiveMessageActionMode.values)
    ..aOS(2, _omitFieldNames ? '' : 'agmID', protoName: 'agmID');

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  InteractiveMessageAction clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  InteractiveMessageAction copyWith(
          void Function(InteractiveMessageAction) updates) =>
      super.copyWith((message) => updates(message as InteractiveMessageAction))
          as InteractiveMessageAction;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use InteractiveMessageAction() / InteractiveMessageAction.new instead')
  static InteractiveMessageAction create() => InteractiveMessageAction._();
  static $pb.GeneratedMessage $_createMessage() => InteractiveMessageAction._();
  @$core.override
  InteractiveMessageAction createEmptyInstance() =>
      InteractiveMessageAction._();
  @$core.pragma('dart2js:noInline')
  static InteractiveMessageAction getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<InteractiveMessageAction>(
          InteractiveMessageAction.$_createMessage);
  static InteractiveMessageAction? _defaultInstance;

  @$pb.TagNumber(1)
  InteractiveMessageAction_InteractiveMessageActionMode get type => $_getN(0);
  @$pb.TagNumber(1)
  set type(InteractiveMessageAction_InteractiveMessageActionMode value) =>
      $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasType() => $_has(0);
  @$pb.TagNumber(1)
  void clearType() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get agmID => $_getSZ(1);
  @$pb.TagNumber(2)
  set agmID($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasAgmID() => $_has(1);
  @$pb.TagNumber(2)
  void clearAgmID() => $_clearField(2);
}

class PrivateProcessingSettingAction extends $pb.GeneratedMessage {
  factory PrivateProcessingSettingAction({
    PrivateProcessingSettingAction_PrivateProcessingStatus?
        privateProcessingStatus,
  }) {
    final result = PrivateProcessingSettingAction._();
    if (privateProcessingStatus != null)
      result.privateProcessingStatus = privateProcessingStatus;
    return result;
  }

  PrivateProcessingSettingAction._();

  factory PrivateProcessingSettingAction.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PrivateProcessingSettingAction()..mergeFromBuffer(data, registry);
  factory PrivateProcessingSettingAction.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PrivateProcessingSettingAction()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PrivateProcessingSettingAction',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufSyncAction'),
      createEmptyInstance: PrivateProcessingSettingAction.$_createMessage)
    ..aE<PrivateProcessingSettingAction_PrivateProcessingStatus>(
        1, _omitFieldNames ? '' : 'privateProcessingStatus',
        protoName: 'privateProcessingStatus',
        enumValues:
            PrivateProcessingSettingAction_PrivateProcessingStatus.values)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PrivateProcessingSettingAction clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PrivateProcessingSettingAction copyWith(
          void Function(PrivateProcessingSettingAction) updates) =>
      super.copyWith(
              (message) => updates(message as PrivateProcessingSettingAction))
          as PrivateProcessingSettingAction;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use PrivateProcessingSettingAction() / PrivateProcessingSettingAction.new instead')
  static PrivateProcessingSettingAction create() =>
      PrivateProcessingSettingAction._();
  static $pb.GeneratedMessage $_createMessage() =>
      PrivateProcessingSettingAction._();
  @$core.override
  PrivateProcessingSettingAction createEmptyInstance() =>
      PrivateProcessingSettingAction._();
  @$core.pragma('dart2js:noInline')
  static PrivateProcessingSettingAction getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<PrivateProcessingSettingAction>(
          PrivateProcessingSettingAction.$_createMessage);
  static PrivateProcessingSettingAction? _defaultInstance;

  @$pb.TagNumber(1)
  PrivateProcessingSettingAction_PrivateProcessingStatus
      get privateProcessingStatus => $_getN(0);
  @$pb.TagNumber(1)
  set privateProcessingStatus(
          PrivateProcessingSettingAction_PrivateProcessingStatus value) =>
      $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasPrivateProcessingStatus() => $_has(0);
  @$pb.TagNumber(1)
  void clearPrivateProcessingStatus() => $_clearField(1);
}

class AvatarUpdatedAction extends $pb.GeneratedMessage {
  factory AvatarUpdatedAction({
    AvatarUpdatedAction_AvatarEventType? eventType,
    $core.Iterable<StickerAction>? recentAvatarStickers,
  }) {
    final result = AvatarUpdatedAction._();
    if (eventType != null) result.eventType = eventType;
    if (recentAvatarStickers != null)
      result.recentAvatarStickers.addAll(recentAvatarStickers);
    return result;
  }

  AvatarUpdatedAction._();

  factory AvatarUpdatedAction.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AvatarUpdatedAction()..mergeFromBuffer(data, registry);
  factory AvatarUpdatedAction.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AvatarUpdatedAction()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'AvatarUpdatedAction',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufSyncAction'),
      createEmptyInstance: AvatarUpdatedAction.$_createMessage)
    ..aE<AvatarUpdatedAction_AvatarEventType>(
        1, _omitFieldNames ? '' : 'eventType',
        protoName: 'eventType',
        enumValues: AvatarUpdatedAction_AvatarEventType.values)
    ..pPM<StickerAction>(2, _omitFieldNames ? '' : 'recentAvatarStickers',
        protoName: 'recentAvatarStickers',
        subBuilder: StickerAction.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AvatarUpdatedAction clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AvatarUpdatedAction copyWith(void Function(AvatarUpdatedAction) updates) =>
      super.copyWith((message) => updates(message as AvatarUpdatedAction))
          as AvatarUpdatedAction;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core
      .Deprecated('Use AvatarUpdatedAction() / AvatarUpdatedAction.new instead')
  static AvatarUpdatedAction create() => AvatarUpdatedAction._();
  static $pb.GeneratedMessage $_createMessage() => AvatarUpdatedAction._();
  @$core.override
  AvatarUpdatedAction createEmptyInstance() => AvatarUpdatedAction._();
  @$core.pragma('dart2js:noInline')
  static AvatarUpdatedAction getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<AvatarUpdatedAction>(
          AvatarUpdatedAction.$_createMessage);
  static AvatarUpdatedAction? _defaultInstance;

  @$pb.TagNumber(1)
  AvatarUpdatedAction_AvatarEventType get eventType => $_getN(0);
  @$pb.TagNumber(1)
  set eventType(AvatarUpdatedAction_AvatarEventType value) =>
      $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasEventType() => $_has(0);
  @$pb.TagNumber(1)
  void clearEventType() => $_clearField(1);

  @$pb.TagNumber(2)
  $pb.PbList<StickerAction> get recentAvatarStickers => $_getList(1);
}

class BizAISettingsNudgeAction extends $pb.GeneratedMessage {
  factory BizAISettingsNudgeAction({
    BizAISettingsNudgeAction_BizAISettingsCategory? category,
    $fixnum.Int64? version,
    $fixnum.Int64? updatedAtMS,
  }) {
    final result = BizAISettingsNudgeAction._();
    if (category != null) result.category = category;
    if (version != null) result.version = version;
    if (updatedAtMS != null) result.updatedAtMS = updatedAtMS;
    return result;
  }

  BizAISettingsNudgeAction._();

  factory BizAISettingsNudgeAction.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BizAISettingsNudgeAction()..mergeFromBuffer(data, registry);
  factory BizAISettingsNudgeAction.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BizAISettingsNudgeAction()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'BizAISettingsNudgeAction',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufSyncAction'),
      createEmptyInstance: BizAISettingsNudgeAction.$_createMessage)
    ..aE<BizAISettingsNudgeAction_BizAISettingsCategory>(
        1, _omitFieldNames ? '' : 'category',
        enumValues: BizAISettingsNudgeAction_BizAISettingsCategory.values)
    ..aInt64(2, _omitFieldNames ? '' : 'version')
    ..aInt64(3, _omitFieldNames ? '' : 'updatedAtMS', protoName: 'updatedAtMS')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BizAISettingsNudgeAction clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BizAISettingsNudgeAction copyWith(
          void Function(BizAISettingsNudgeAction) updates) =>
      super.copyWith((message) => updates(message as BizAISettingsNudgeAction))
          as BizAISettingsNudgeAction;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use BizAISettingsNudgeAction() / BizAISettingsNudgeAction.new instead')
  static BizAISettingsNudgeAction create() => BizAISettingsNudgeAction._();
  static $pb.GeneratedMessage $_createMessage() => BizAISettingsNudgeAction._();
  @$core.override
  BizAISettingsNudgeAction createEmptyInstance() =>
      BizAISettingsNudgeAction._();
  @$core.pragma('dart2js:noInline')
  static BizAISettingsNudgeAction getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<BizAISettingsNudgeAction>(
          BizAISettingsNudgeAction.$_createMessage);
  static BizAISettingsNudgeAction? _defaultInstance;

  @$pb.TagNumber(1)
  BizAISettingsNudgeAction_BizAISettingsCategory get category => $_getN(0);
  @$pb.TagNumber(1)
  set category(BizAISettingsNudgeAction_BizAISettingsCategory value) =>
      $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasCategory() => $_has(0);
  @$pb.TagNumber(1)
  void clearCategory() => $_clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get version => $_getI64(1);
  @$pb.TagNumber(2)
  set version($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasVersion() => $_has(1);
  @$pb.TagNumber(2)
  void clearVersion() => $_clearField(2);

  @$pb.TagNumber(3)
  $fixnum.Int64 get updatedAtMS => $_getI64(2);
  @$pb.TagNumber(3)
  set updatedAtMS($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(3)
  $core.bool hasUpdatedAtMS() => $_has(2);
  @$pb.TagNumber(3)
  void clearUpdatedAtMS() => $_clearField(3);
}

class MaibaAIFeaturesControlAction extends $pb.GeneratedMessage {
  factory MaibaAIFeaturesControlAction({
    MaibaAIFeaturesControlAction_MaibaAIFeatureStatus? aiFeatureStatus,
    MaibaAIFeaturesControlAction_MaibaAIReplyMode? aiReplyMode,
  }) {
    final result = MaibaAIFeaturesControlAction._();
    if (aiFeatureStatus != null) result.aiFeatureStatus = aiFeatureStatus;
    if (aiReplyMode != null) result.aiReplyMode = aiReplyMode;
    return result;
  }

  MaibaAIFeaturesControlAction._();

  factory MaibaAIFeaturesControlAction.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      MaibaAIFeaturesControlAction()..mergeFromBuffer(data, registry);
  factory MaibaAIFeaturesControlAction.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      MaibaAIFeaturesControlAction()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'MaibaAIFeaturesControlAction',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufSyncAction'),
      createEmptyInstance: MaibaAIFeaturesControlAction.$_createMessage)
    ..aE<MaibaAIFeaturesControlAction_MaibaAIFeatureStatus>(
        1, _omitFieldNames ? '' : 'aiFeatureStatus',
        protoName: 'aiFeatureStatus',
        enumValues: MaibaAIFeaturesControlAction_MaibaAIFeatureStatus.values)
    ..aE<MaibaAIFeaturesControlAction_MaibaAIReplyMode>(
        2, _omitFieldNames ? '' : 'aiReplyMode',
        protoName: 'aiReplyMode',
        enumValues: MaibaAIFeaturesControlAction_MaibaAIReplyMode.values)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  MaibaAIFeaturesControlAction clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  MaibaAIFeaturesControlAction copyWith(
          void Function(MaibaAIFeaturesControlAction) updates) =>
      super.copyWith(
              (message) => updates(message as MaibaAIFeaturesControlAction))
          as MaibaAIFeaturesControlAction;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use MaibaAIFeaturesControlAction() / MaibaAIFeaturesControlAction.new instead')
  static MaibaAIFeaturesControlAction create() =>
      MaibaAIFeaturesControlAction._();
  static $pb.GeneratedMessage $_createMessage() =>
      MaibaAIFeaturesControlAction._();
  @$core.override
  MaibaAIFeaturesControlAction createEmptyInstance() =>
      MaibaAIFeaturesControlAction._();
  @$core.pragma('dart2js:noInline')
  static MaibaAIFeaturesControlAction getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<MaibaAIFeaturesControlAction>(
          MaibaAIFeaturesControlAction.$_createMessage);
  static MaibaAIFeaturesControlAction? _defaultInstance;

  @$pb.TagNumber(1)
  MaibaAIFeaturesControlAction_MaibaAIFeatureStatus get aiFeatureStatus =>
      $_getN(0);
  @$pb.TagNumber(1)
  set aiFeatureStatus(
          MaibaAIFeaturesControlAction_MaibaAIFeatureStatus value) =>
      $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasAiFeatureStatus() => $_has(0);
  @$pb.TagNumber(1)
  void clearAiFeatureStatus() => $_clearField(1);

  @$pb.TagNumber(2)
  MaibaAIFeaturesControlAction_MaibaAIReplyMode get aiReplyMode => $_getN(1);
  @$pb.TagNumber(2)
  set aiReplyMode(MaibaAIFeaturesControlAction_MaibaAIReplyMode value) =>
      $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasAiReplyMode() => $_has(1);
  @$pb.TagNumber(2)
  void clearAiReplyMode() => $_clearField(2);
}

class PaymentTosAction extends $pb.GeneratedMessage {
  factory PaymentTosAction({
    PaymentTosAction_PaymentNotice? paymentNotice,
    $core.bool? accepted,
  }) {
    final result = PaymentTosAction._();
    if (paymentNotice != null) result.paymentNotice = paymentNotice;
    if (accepted != null) result.accepted = accepted;
    return result;
  }

  PaymentTosAction._();

  factory PaymentTosAction.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PaymentTosAction()..mergeFromBuffer(data, registry);
  factory PaymentTosAction.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PaymentTosAction()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PaymentTosAction',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufSyncAction'),
      createEmptyInstance: PaymentTosAction.$_createMessage)
    ..aE<PaymentTosAction_PaymentNotice>(
        1, _omitFieldNames ? '' : 'paymentNotice',
        protoName: 'paymentNotice',
        fieldType: $pb.PbFieldType.QE,
        enumValues: PaymentTosAction_PaymentNotice.values)
    ..a<$core.bool>(2, _omitFieldNames ? '' : 'accepted', $pb.PbFieldType.QB);

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PaymentTosAction clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PaymentTosAction copyWith(void Function(PaymentTosAction) updates) =>
      super.copyWith((message) => updates(message as PaymentTosAction))
          as PaymentTosAction;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use PaymentTosAction() / PaymentTosAction.new instead')
  static PaymentTosAction create() => PaymentTosAction._();
  static $pb.GeneratedMessage $_createMessage() => PaymentTosAction._();
  @$core.override
  PaymentTosAction createEmptyInstance() => PaymentTosAction._();
  @$core.pragma('dart2js:noInline')
  static PaymentTosAction getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<PaymentTosAction>(
          PaymentTosAction.$_createMessage);
  static PaymentTosAction? _defaultInstance;

  @$pb.TagNumber(1)
  PaymentTosAction_PaymentNotice get paymentNotice => $_getN(0);
  @$pb.TagNumber(1)
  set paymentNotice(PaymentTosAction_PaymentNotice value) =>
      $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasPaymentNotice() => $_has(0);
  @$pb.TagNumber(1)
  void clearPaymentNotice() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.bool get accepted => $_getBF(1);
  @$pb.TagNumber(2)
  set accepted($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasAccepted() => $_has(1);
  @$pb.TagNumber(2)
  void clearAccepted() => $_clearField(2);
}

class NotificationActivitySettingAction extends $pb.GeneratedMessage {
  factory NotificationActivitySettingAction({
    NotificationActivitySettingAction_NotificationActivitySetting?
        notificationActivitySetting,
  }) {
    final result = NotificationActivitySettingAction._();
    if (notificationActivitySetting != null)
      result.notificationActivitySetting = notificationActivitySetting;
    return result;
  }

  NotificationActivitySettingAction._();

  factory NotificationActivitySettingAction.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      NotificationActivitySettingAction()..mergeFromBuffer(data, registry);
  factory NotificationActivitySettingAction.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      NotificationActivitySettingAction()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'NotificationActivitySettingAction',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufSyncAction'),
      createEmptyInstance: NotificationActivitySettingAction.$_createMessage)
    ..aE<NotificationActivitySettingAction_NotificationActivitySetting>(
        1, _omitFieldNames ? '' : 'notificationActivitySetting',
        protoName: 'notificationActivitySetting',
        enumValues:
            NotificationActivitySettingAction_NotificationActivitySetting
                .values)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  NotificationActivitySettingAction clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  NotificationActivitySettingAction copyWith(
          void Function(NotificationActivitySettingAction) updates) =>
      super.copyWith((message) =>
              updates(message as NotificationActivitySettingAction))
          as NotificationActivitySettingAction;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use NotificationActivitySettingAction() / NotificationActivitySettingAction.new instead')
  static NotificationActivitySettingAction create() =>
      NotificationActivitySettingAction._();
  static $pb.GeneratedMessage $_createMessage() =>
      NotificationActivitySettingAction._();
  @$core.override
  NotificationActivitySettingAction createEmptyInstance() =>
      NotificationActivitySettingAction._();
  @$core.pragma('dart2js:noInline')
  static NotificationActivitySettingAction getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<NotificationActivitySettingAction>(
          NotificationActivitySettingAction.$_createMessage);
  static NotificationActivitySettingAction? _defaultInstance;

  @$pb.TagNumber(1)
  NotificationActivitySettingAction_NotificationActivitySetting
      get notificationActivitySetting => $_getN(0);
  @$pb.TagNumber(1)
  set notificationActivitySetting(
          NotificationActivitySettingAction_NotificationActivitySetting
              value) =>
      $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasNotificationActivitySetting() => $_has(0);
  @$pb.TagNumber(1)
  void clearNotificationActivitySetting() => $_clearField(1);
}

class WaffleAccountLinkStateAction extends $pb.GeneratedMessage {
  factory WaffleAccountLinkStateAction({
    WaffleAccountLinkStateAction_AccountLinkState? linkState,
  }) {
    final result = WaffleAccountLinkStateAction._();
    if (linkState != null) result.linkState = linkState;
    return result;
  }

  WaffleAccountLinkStateAction._();

  factory WaffleAccountLinkStateAction.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      WaffleAccountLinkStateAction()..mergeFromBuffer(data, registry);
  factory WaffleAccountLinkStateAction.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      WaffleAccountLinkStateAction()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'WaffleAccountLinkStateAction',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufSyncAction'),
      createEmptyInstance: WaffleAccountLinkStateAction.$_createMessage)
    ..aE<WaffleAccountLinkStateAction_AccountLinkState>(
        2, _omitFieldNames ? '' : 'linkState',
        protoName: 'linkState',
        enumValues: WaffleAccountLinkStateAction_AccountLinkState.values)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  WaffleAccountLinkStateAction clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  WaffleAccountLinkStateAction copyWith(
          void Function(WaffleAccountLinkStateAction) updates) =>
      super.copyWith(
              (message) => updates(message as WaffleAccountLinkStateAction))
          as WaffleAccountLinkStateAction;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use WaffleAccountLinkStateAction() / WaffleAccountLinkStateAction.new instead')
  static WaffleAccountLinkStateAction create() =>
      WaffleAccountLinkStateAction._();
  static $pb.GeneratedMessage $_createMessage() =>
      WaffleAccountLinkStateAction._();
  @$core.override
  WaffleAccountLinkStateAction createEmptyInstance() =>
      WaffleAccountLinkStateAction._();
  @$core.pragma('dart2js:noInline')
  static WaffleAccountLinkStateAction getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<WaffleAccountLinkStateAction>(
          WaffleAccountLinkStateAction.$_createMessage);
  static WaffleAccountLinkStateAction? _defaultInstance;

  @$pb.TagNumber(2)
  WaffleAccountLinkStateAction_AccountLinkState get linkState => $_getN(0);
  @$pb.TagNumber(2)
  set linkState(WaffleAccountLinkStateAction_AccountLinkState value) =>
      $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasLinkState() => $_has(0);
  @$pb.TagNumber(2)
  void clearLinkState() => $_clearField(2);
}

class MerchantPaymentPartnerAction extends $pb.GeneratedMessage {
  factory MerchantPaymentPartnerAction({
    MerchantPaymentPartnerAction_Status? status,
    $core.String? country,
    $core.String? gatewayName,
    $core.String? credentialID,
  }) {
    final result = MerchantPaymentPartnerAction._();
    if (status != null) result.status = status;
    if (country != null) result.country = country;
    if (gatewayName != null) result.gatewayName = gatewayName;
    if (credentialID != null) result.credentialID = credentialID;
    return result;
  }

  MerchantPaymentPartnerAction._();

  factory MerchantPaymentPartnerAction.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      MerchantPaymentPartnerAction()..mergeFromBuffer(data, registry);
  factory MerchantPaymentPartnerAction.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      MerchantPaymentPartnerAction()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'MerchantPaymentPartnerAction',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufSyncAction'),
      createEmptyInstance: MerchantPaymentPartnerAction.$_createMessage)
    ..aE<MerchantPaymentPartnerAction_Status>(
        1, _omitFieldNames ? '' : 'status',
        fieldType: $pb.PbFieldType.QE,
        enumValues: MerchantPaymentPartnerAction_Status.values)
    ..aQS(2, _omitFieldNames ? '' : 'country')
    ..aOS(3, _omitFieldNames ? '' : 'gatewayName', protoName: 'gatewayName')
    ..aOS(4, _omitFieldNames ? '' : 'credentialID', protoName: 'credentialID');

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  MerchantPaymentPartnerAction clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  MerchantPaymentPartnerAction copyWith(
          void Function(MerchantPaymentPartnerAction) updates) =>
      super.copyWith(
              (message) => updates(message as MerchantPaymentPartnerAction))
          as MerchantPaymentPartnerAction;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use MerchantPaymentPartnerAction() / MerchantPaymentPartnerAction.new instead')
  static MerchantPaymentPartnerAction create() =>
      MerchantPaymentPartnerAction._();
  static $pb.GeneratedMessage $_createMessage() =>
      MerchantPaymentPartnerAction._();
  @$core.override
  MerchantPaymentPartnerAction createEmptyInstance() =>
      MerchantPaymentPartnerAction._();
  @$core.pragma('dart2js:noInline')
  static MerchantPaymentPartnerAction getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<MerchantPaymentPartnerAction>(
          MerchantPaymentPartnerAction.$_createMessage);
  static MerchantPaymentPartnerAction? _defaultInstance;

  @$pb.TagNumber(1)
  MerchantPaymentPartnerAction_Status get status => $_getN(0);
  @$pb.TagNumber(1)
  set status(MerchantPaymentPartnerAction_Status value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasStatus() => $_has(0);
  @$pb.TagNumber(1)
  void clearStatus() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get country => $_getSZ(1);
  @$pb.TagNumber(2)
  set country($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasCountry() => $_has(1);
  @$pb.TagNumber(2)
  void clearCountry() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get gatewayName => $_getSZ(2);
  @$pb.TagNumber(3)
  set gatewayName($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasGatewayName() => $_has(2);
  @$pb.TagNumber(3)
  void clearGatewayName() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get credentialID => $_getSZ(3);
  @$pb.TagNumber(4)
  set credentialID($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasCredentialID() => $_has(3);
  @$pb.TagNumber(4)
  void clearCredentialID() => $_clearField(4);
}

class NoteEditAction extends $pb.GeneratedMessage {
  factory NoteEditAction({
    NoteEditAction_NoteType? type,
    $core.String? chatJID,
    $fixnum.Int64? createdAt,
    $core.bool? deleted,
    $core.String? unstructuredContent,
  }) {
    final result = NoteEditAction._();
    if (type != null) result.type = type;
    if (chatJID != null) result.chatJID = chatJID;
    if (createdAt != null) result.createdAt = createdAt;
    if (deleted != null) result.deleted = deleted;
    if (unstructuredContent != null)
      result.unstructuredContent = unstructuredContent;
    return result;
  }

  NoteEditAction._();

  factory NoteEditAction.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      NoteEditAction()..mergeFromBuffer(data, registry);
  factory NoteEditAction.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      NoteEditAction()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'NoteEditAction',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufSyncAction'),
      createEmptyInstance: NoteEditAction.$_createMessage)
    ..aE<NoteEditAction_NoteType>(1, _omitFieldNames ? '' : 'type',
        enumValues: NoteEditAction_NoteType.values)
    ..aOS(2, _omitFieldNames ? '' : 'chatJID', protoName: 'chatJID')
    ..aInt64(3, _omitFieldNames ? '' : 'createdAt', protoName: 'createdAt')
    ..aOB(4, _omitFieldNames ? '' : 'deleted')
    ..aOS(5, _omitFieldNames ? '' : 'unstructuredContent',
        protoName: 'unstructuredContent')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  NoteEditAction clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  NoteEditAction copyWith(void Function(NoteEditAction) updates) =>
      super.copyWith((message) => updates(message as NoteEditAction))
          as NoteEditAction;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use NoteEditAction() / NoteEditAction.new instead')
  static NoteEditAction create() => NoteEditAction._();
  static $pb.GeneratedMessage $_createMessage() => NoteEditAction._();
  @$core.override
  NoteEditAction createEmptyInstance() => NoteEditAction._();
  @$core.pragma('dart2js:noInline')
  static NoteEditAction getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<NoteEditAction>(
          NoteEditAction.$_createMessage);
  static NoteEditAction? _defaultInstance;

  @$pb.TagNumber(1)
  NoteEditAction_NoteType get type => $_getN(0);
  @$pb.TagNumber(1)
  set type(NoteEditAction_NoteType value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasType() => $_has(0);
  @$pb.TagNumber(1)
  void clearType() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get chatJID => $_getSZ(1);
  @$pb.TagNumber(2)
  set chatJID($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasChatJID() => $_has(1);
  @$pb.TagNumber(2)
  void clearChatJID() => $_clearField(2);

  @$pb.TagNumber(3)
  $fixnum.Int64 get createdAt => $_getI64(2);
  @$pb.TagNumber(3)
  set createdAt($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(3)
  $core.bool hasCreatedAt() => $_has(2);
  @$pb.TagNumber(3)
  void clearCreatedAt() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.bool get deleted => $_getBF(3);
  @$pb.TagNumber(4)
  set deleted($core.bool value) => $_setBool(3, value);
  @$pb.TagNumber(4)
  $core.bool hasDeleted() => $_has(3);
  @$pb.TagNumber(4)
  void clearDeleted() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get unstructuredContent => $_getSZ(4);
  @$pb.TagNumber(5)
  set unstructuredContent($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasUnstructuredContent() => $_has(4);
  @$pb.TagNumber(5)
  void clearUnstructuredContent() => $_clearField(5);
}

class StatusPrivacyAction_CustomList extends $pb.GeneratedMessage {
  factory StatusPrivacyAction_CustomList({
    $core.String? listID,
    $core.String? name,
    $core.String? emoji,
    $core.bool? isSelected,
    $core.Iterable<$core.String>? userJID,
  }) {
    final result = StatusPrivacyAction_CustomList._();
    if (listID != null) result.listID = listID;
    if (name != null) result.name = name;
    if (emoji != null) result.emoji = emoji;
    if (isSelected != null) result.isSelected = isSelected;
    if (userJID != null) result.userJID.addAll(userJID);
    return result;
  }

  StatusPrivacyAction_CustomList._();

  factory StatusPrivacyAction_CustomList.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      StatusPrivacyAction_CustomList()..mergeFromBuffer(data, registry);
  factory StatusPrivacyAction_CustomList.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      StatusPrivacyAction_CustomList()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'StatusPrivacyAction.CustomList',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufSyncAction'),
      createEmptyInstance: StatusPrivacyAction_CustomList.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'listID', protoName: 'listID')
    ..aOS(2, _omitFieldNames ? '' : 'name')
    ..aOS(3, _omitFieldNames ? '' : 'emoji')
    ..aOB(4, _omitFieldNames ? '' : 'isSelected', protoName: 'isSelected')
    ..pPS(5, _omitFieldNames ? '' : 'userJID', protoName: 'userJID')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  StatusPrivacyAction_CustomList clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  StatusPrivacyAction_CustomList copyWith(
          void Function(StatusPrivacyAction_CustomList) updates) =>
      super.copyWith(
              (message) => updates(message as StatusPrivacyAction_CustomList))
          as StatusPrivacyAction_CustomList;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use StatusPrivacyAction_CustomList() / StatusPrivacyAction_CustomList.new instead')
  static StatusPrivacyAction_CustomList create() =>
      StatusPrivacyAction_CustomList._();
  static $pb.GeneratedMessage $_createMessage() =>
      StatusPrivacyAction_CustomList._();
  @$core.override
  StatusPrivacyAction_CustomList createEmptyInstance() =>
      StatusPrivacyAction_CustomList._();
  @$core.pragma('dart2js:noInline')
  static StatusPrivacyAction_CustomList getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<StatusPrivacyAction_CustomList>(
          StatusPrivacyAction_CustomList.$_createMessage);
  static StatusPrivacyAction_CustomList? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get listID => $_getSZ(0);
  @$pb.TagNumber(1)
  set listID($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasListID() => $_has(0);
  @$pb.TagNumber(1)
  void clearListID() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get name => $_getSZ(1);
  @$pb.TagNumber(2)
  set name($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasName() => $_has(1);
  @$pb.TagNumber(2)
  void clearName() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get emoji => $_getSZ(2);
  @$pb.TagNumber(3)
  set emoji($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasEmoji() => $_has(2);
  @$pb.TagNumber(3)
  void clearEmoji() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.bool get isSelected => $_getBF(3);
  @$pb.TagNumber(4)
  set isSelected($core.bool value) => $_setBool(3, value);
  @$pb.TagNumber(4)
  $core.bool hasIsSelected() => $_has(3);
  @$pb.TagNumber(4)
  void clearIsSelected() => $_clearField(4);

  @$pb.TagNumber(5)
  $pb.PbList<$core.String> get userJID => $_getList(4);
}

class StatusPrivacyAction extends $pb.GeneratedMessage {
  factory StatusPrivacyAction({
    StatusPrivacyAction_StatusDistributionMode? mode,
    $core.Iterable<$core.String>? userJID,
    $core.bool? shareToFb,
    $core.bool? shareToIg,
    $core.Iterable<StatusPrivacyAction_CustomList>? customLists,
    $core.Iterable<StatusPrivacyAction_StatusDistributionMode>? modes,
  }) {
    final result = StatusPrivacyAction._();
    if (mode != null) result.mode = mode;
    if (userJID != null) result.userJID.addAll(userJID);
    if (shareToFb != null) result.shareToFb = shareToFb;
    if (shareToIg != null) result.shareToIg = shareToIg;
    if (customLists != null) result.customLists.addAll(customLists);
    if (modes != null) result.modes.addAll(modes);
    return result;
  }

  StatusPrivacyAction._();

  factory StatusPrivacyAction.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      StatusPrivacyAction()..mergeFromBuffer(data, registry);
  factory StatusPrivacyAction.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      StatusPrivacyAction()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'StatusPrivacyAction',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufSyncAction'),
      createEmptyInstance: StatusPrivacyAction.$_createMessage)
    ..aE<StatusPrivacyAction_StatusDistributionMode>(
        1, _omitFieldNames ? '' : 'mode',
        enumValues: StatusPrivacyAction_StatusDistributionMode.values)
    ..pPS(2, _omitFieldNames ? '' : 'userJID', protoName: 'userJID')
    ..aOB(3, _omitFieldNames ? '' : 'shareToFb', protoName: 'shareToFb')
    ..aOB(4, _omitFieldNames ? '' : 'shareToIg', protoName: 'shareToIg')
    ..pPM<StatusPrivacyAction_CustomList>(
        5, _omitFieldNames ? '' : 'customLists',
        protoName: 'customLists',
        subBuilder: StatusPrivacyAction_CustomList.$_createMessage)
    ..pPE<StatusPrivacyAction_StatusDistributionMode>(
        6, _omitFieldNames ? '' : 'modes',
        enumValues: StatusPrivacyAction_StatusDistributionMode.values)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  StatusPrivacyAction clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  StatusPrivacyAction copyWith(void Function(StatusPrivacyAction) updates) =>
      super.copyWith((message) => updates(message as StatusPrivacyAction))
          as StatusPrivacyAction;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core
      .Deprecated('Use StatusPrivacyAction() / StatusPrivacyAction.new instead')
  static StatusPrivacyAction create() => StatusPrivacyAction._();
  static $pb.GeneratedMessage $_createMessage() => StatusPrivacyAction._();
  @$core.override
  StatusPrivacyAction createEmptyInstance() => StatusPrivacyAction._();
  @$core.pragma('dart2js:noInline')
  static StatusPrivacyAction getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<StatusPrivacyAction>(
          StatusPrivacyAction.$_createMessage);
  static StatusPrivacyAction? _defaultInstance;

  @$pb.TagNumber(1)
  StatusPrivacyAction_StatusDistributionMode get mode => $_getN(0);
  @$pb.TagNumber(1)
  set mode(StatusPrivacyAction_StatusDistributionMode value) =>
      $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasMode() => $_has(0);
  @$pb.TagNumber(1)
  void clearMode() => $_clearField(1);

  @$pb.TagNumber(2)
  $pb.PbList<$core.String> get userJID => $_getList(1);

  @$pb.TagNumber(3)
  $core.bool get shareToFb => $_getBF(2);
  @$pb.TagNumber(3)
  set shareToFb($core.bool value) => $_setBool(2, value);
  @$pb.TagNumber(3)
  $core.bool hasShareToFb() => $_has(2);
  @$pb.TagNumber(3)
  void clearShareToFb() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.bool get shareToIg => $_getBF(3);
  @$pb.TagNumber(4)
  set shareToIg($core.bool value) => $_setBool(3, value);
  @$pb.TagNumber(4)
  $core.bool hasShareToIg() => $_has(3);
  @$pb.TagNumber(4)
  void clearShareToIg() => $_clearField(4);

  @$pb.TagNumber(5)
  $pb.PbList<StatusPrivacyAction_CustomList> get customLists => $_getList(4);

  @$pb.TagNumber(6)
  $pb.PbList<StatusPrivacyAction_StatusDistributionMode> get modes =>
      $_getList(5);
}

class MarketingMessageAction extends $pb.GeneratedMessage {
  factory MarketingMessageAction({
    $core.String? name,
    $core.String? message,
    MarketingMessageAction_MarketingMessagePrototypeType? type,
    $fixnum.Int64? createdAt,
    $fixnum.Int64? lastSentAt,
    $core.bool? isDeleted,
    $core.String? mediaID,
  }) {
    final result = MarketingMessageAction._();
    if (name != null) result.name = name;
    if (message != null) result.message = message;
    if (type != null) result.type = type;
    if (createdAt != null) result.createdAt = createdAt;
    if (lastSentAt != null) result.lastSentAt = lastSentAt;
    if (isDeleted != null) result.isDeleted = isDeleted;
    if (mediaID != null) result.mediaID = mediaID;
    return result;
  }

  MarketingMessageAction._();

  factory MarketingMessageAction.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      MarketingMessageAction()..mergeFromBuffer(data, registry);
  factory MarketingMessageAction.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      MarketingMessageAction()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'MarketingMessageAction',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufSyncAction'),
      createEmptyInstance: MarketingMessageAction.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'name')
    ..aOS(2, _omitFieldNames ? '' : 'message')
    ..aE<MarketingMessageAction_MarketingMessagePrototypeType>(
        3, _omitFieldNames ? '' : 'type',
        enumValues: MarketingMessageAction_MarketingMessagePrototypeType.values)
    ..aInt64(4, _omitFieldNames ? '' : 'createdAt', protoName: 'createdAt')
    ..aInt64(5, _omitFieldNames ? '' : 'lastSentAt', protoName: 'lastSentAt')
    ..aOB(6, _omitFieldNames ? '' : 'isDeleted', protoName: 'isDeleted')
    ..aOS(7, _omitFieldNames ? '' : 'mediaID', protoName: 'mediaID')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  MarketingMessageAction clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  MarketingMessageAction copyWith(
          void Function(MarketingMessageAction) updates) =>
      super.copyWith((message) => updates(message as MarketingMessageAction))
          as MarketingMessageAction;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use MarketingMessageAction() / MarketingMessageAction.new instead')
  static MarketingMessageAction create() => MarketingMessageAction._();
  static $pb.GeneratedMessage $_createMessage() => MarketingMessageAction._();
  @$core.override
  MarketingMessageAction createEmptyInstance() => MarketingMessageAction._();
  @$core.pragma('dart2js:noInline')
  static MarketingMessageAction getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<MarketingMessageAction>(
          MarketingMessageAction.$_createMessage);
  static MarketingMessageAction? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get name => $_getSZ(0);
  @$pb.TagNumber(1)
  set name($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasName() => $_has(0);
  @$pb.TagNumber(1)
  void clearName() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get message => $_getSZ(1);
  @$pb.TagNumber(2)
  set message($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasMessage() => $_has(1);
  @$pb.TagNumber(2)
  void clearMessage() => $_clearField(2);

  @$pb.TagNumber(3)
  MarketingMessageAction_MarketingMessagePrototypeType get type => $_getN(2);
  @$pb.TagNumber(3)
  set type(MarketingMessageAction_MarketingMessagePrototypeType value) =>
      $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasType() => $_has(2);
  @$pb.TagNumber(3)
  void clearType() => $_clearField(3);

  @$pb.TagNumber(4)
  $fixnum.Int64 get createdAt => $_getI64(3);
  @$pb.TagNumber(4)
  set createdAt($fixnum.Int64 value) => $_setInt64(3, value);
  @$pb.TagNumber(4)
  $core.bool hasCreatedAt() => $_has(3);
  @$pb.TagNumber(4)
  void clearCreatedAt() => $_clearField(4);

  @$pb.TagNumber(5)
  $fixnum.Int64 get lastSentAt => $_getI64(4);
  @$pb.TagNumber(5)
  set lastSentAt($fixnum.Int64 value) => $_setInt64(4, value);
  @$pb.TagNumber(5)
  $core.bool hasLastSentAt() => $_has(4);
  @$pb.TagNumber(5)
  void clearLastSentAt() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.bool get isDeleted => $_getBF(5);
  @$pb.TagNumber(6)
  set isDeleted($core.bool value) => $_setBool(5, value);
  @$pb.TagNumber(6)
  $core.bool hasIsDeleted() => $_has(5);
  @$pb.TagNumber(6)
  void clearIsDeleted() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.String get mediaID => $_getSZ(6);
  @$pb.TagNumber(7)
  set mediaID($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasMediaID() => $_has(6);
  @$pb.TagNumber(7)
  void clearMediaID() => $_clearField(7);
}

class UsernameChatStartModeAction extends $pb.GeneratedMessage {
  factory UsernameChatStartModeAction({
    UsernameChatStartModeAction_ChatStartMode? chatStartMode,
  }) {
    final result = UsernameChatStartModeAction._();
    if (chatStartMode != null) result.chatStartMode = chatStartMode;
    return result;
  }

  UsernameChatStartModeAction._();

  factory UsernameChatStartModeAction.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UsernameChatStartModeAction()..mergeFromBuffer(data, registry);
  factory UsernameChatStartModeAction.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UsernameChatStartModeAction()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UsernameChatStartModeAction',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufSyncAction'),
      createEmptyInstance: UsernameChatStartModeAction.$_createMessage)
    ..aE<UsernameChatStartModeAction_ChatStartMode>(
        1, _omitFieldNames ? '' : 'chatStartMode',
        protoName: 'chatStartMode',
        enumValues: UsernameChatStartModeAction_ChatStartMode.values)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UsernameChatStartModeAction clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UsernameChatStartModeAction copyWith(
          void Function(UsernameChatStartModeAction) updates) =>
      super.copyWith(
              (message) => updates(message as UsernameChatStartModeAction))
          as UsernameChatStartModeAction;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use UsernameChatStartModeAction() / UsernameChatStartModeAction.new instead')
  static UsernameChatStartModeAction create() =>
      UsernameChatStartModeAction._();
  static $pb.GeneratedMessage $_createMessage() =>
      UsernameChatStartModeAction._();
  @$core.override
  UsernameChatStartModeAction createEmptyInstance() =>
      UsernameChatStartModeAction._();
  @$core.pragma('dart2js:noInline')
  static UsernameChatStartModeAction getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<UsernameChatStartModeAction>(
          UsernameChatStartModeAction.$_createMessage);
  static UsernameChatStartModeAction? _defaultInstance;

  @$pb.TagNumber(1)
  UsernameChatStartModeAction_ChatStartMode get chatStartMode => $_getN(0);
  @$pb.TagNumber(1)
  set chatStartMode(UsernameChatStartModeAction_ChatStartMode value) =>
      $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasChatStartMode() => $_has(0);
  @$pb.TagNumber(1)
  void clearChatStartMode() => $_clearField(1);
}

class LabelEditAction extends $pb.GeneratedMessage {
  factory LabelEditAction({
    $core.String? name,
    $core.int? color,
    $core.int? predefinedID,
    $core.bool? deleted,
    $core.int? orderIndex,
    $core.bool? isActive,
    LabelEditAction_ListType? type,
    $core.bool? isImmutable,
    $fixnum.Int64? muteEndTimeMS,
  }) {
    final result = LabelEditAction._();
    if (name != null) result.name = name;
    if (color != null) result.color = color;
    if (predefinedID != null) result.predefinedID = predefinedID;
    if (deleted != null) result.deleted = deleted;
    if (orderIndex != null) result.orderIndex = orderIndex;
    if (isActive != null) result.isActive = isActive;
    if (type != null) result.type = type;
    if (isImmutable != null) result.isImmutable = isImmutable;
    if (muteEndTimeMS != null) result.muteEndTimeMS = muteEndTimeMS;
    return result;
  }

  LabelEditAction._();

  factory LabelEditAction.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      LabelEditAction()..mergeFromBuffer(data, registry);
  factory LabelEditAction.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      LabelEditAction()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'LabelEditAction',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufSyncAction'),
      createEmptyInstance: LabelEditAction.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'name')
    ..aI(2, _omitFieldNames ? '' : 'color')
    ..aI(3, _omitFieldNames ? '' : 'predefinedID', protoName: 'predefinedID')
    ..aOB(4, _omitFieldNames ? '' : 'deleted')
    ..aI(5, _omitFieldNames ? '' : 'orderIndex', protoName: 'orderIndex')
    ..aOB(6, _omitFieldNames ? '' : 'isActive', protoName: 'isActive')
    ..aE<LabelEditAction_ListType>(7, _omitFieldNames ? '' : 'type',
        enumValues: LabelEditAction_ListType.values)
    ..aOB(8, _omitFieldNames ? '' : 'isImmutable', protoName: 'isImmutable')
    ..aInt64(9, _omitFieldNames ? '' : 'muteEndTimeMS',
        protoName: 'muteEndTimeMS')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  LabelEditAction clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  LabelEditAction copyWith(void Function(LabelEditAction) updates) =>
      super.copyWith((message) => updates(message as LabelEditAction))
          as LabelEditAction;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use LabelEditAction() / LabelEditAction.new instead')
  static LabelEditAction create() => LabelEditAction._();
  static $pb.GeneratedMessage $_createMessage() => LabelEditAction._();
  @$core.override
  LabelEditAction createEmptyInstance() => LabelEditAction._();
  @$core.pragma('dart2js:noInline')
  static LabelEditAction getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<LabelEditAction>(
          LabelEditAction.$_createMessage);
  static LabelEditAction? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get name => $_getSZ(0);
  @$pb.TagNumber(1)
  set name($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasName() => $_has(0);
  @$pb.TagNumber(1)
  void clearName() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get color => $_getIZ(1);
  @$pb.TagNumber(2)
  set color($core.int value) => $_setSignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasColor() => $_has(1);
  @$pb.TagNumber(2)
  void clearColor() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.int get predefinedID => $_getIZ(2);
  @$pb.TagNumber(3)
  set predefinedID($core.int value) => $_setSignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasPredefinedID() => $_has(2);
  @$pb.TagNumber(3)
  void clearPredefinedID() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.bool get deleted => $_getBF(3);
  @$pb.TagNumber(4)
  set deleted($core.bool value) => $_setBool(3, value);
  @$pb.TagNumber(4)
  $core.bool hasDeleted() => $_has(3);
  @$pb.TagNumber(4)
  void clearDeleted() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.int get orderIndex => $_getIZ(4);
  @$pb.TagNumber(5)
  set orderIndex($core.int value) => $_setSignedInt32(4, value);
  @$pb.TagNumber(5)
  $core.bool hasOrderIndex() => $_has(4);
  @$pb.TagNumber(5)
  void clearOrderIndex() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.bool get isActive => $_getBF(5);
  @$pb.TagNumber(6)
  set isActive($core.bool value) => $_setBool(5, value);
  @$pb.TagNumber(6)
  $core.bool hasIsActive() => $_has(5);
  @$pb.TagNumber(6)
  void clearIsActive() => $_clearField(6);

  @$pb.TagNumber(7)
  LabelEditAction_ListType get type => $_getN(6);
  @$pb.TagNumber(7)
  set type(LabelEditAction_ListType value) => $_setField(7, value);
  @$pb.TagNumber(7)
  $core.bool hasType() => $_has(6);
  @$pb.TagNumber(7)
  void clearType() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.bool get isImmutable => $_getBF(7);
  @$pb.TagNumber(8)
  set isImmutable($core.bool value) => $_setBool(7, value);
  @$pb.TagNumber(8)
  $core.bool hasIsImmutable() => $_has(7);
  @$pb.TagNumber(8)
  void clearIsImmutable() => $_clearField(8);

  @$pb.TagNumber(9)
  $fixnum.Int64 get muteEndTimeMS => $_getI64(8);
  @$pb.TagNumber(9)
  set muteEndTimeMS($fixnum.Int64 value) => $_setInt64(8, value);
  @$pb.TagNumber(9)
  $core.bool hasMuteEndTimeMS() => $_has(8);
  @$pb.TagNumber(9)
  void clearMuteEndTimeMS() => $_clearField(9);
}

class PatchDebugData extends $pb.GeneratedMessage {
  factory PatchDebugData({
    $core.List<$core.int>? currentLthash,
    $core.List<$core.int>? newLthash,
    $core.List<$core.int>? patchVersion,
    $core.List<$core.int>? collectionName,
    $core.List<$core.int>? firstFourBytesFromAHashOfSnapshotMACKey,
    $core.List<$core.int>? newLthashSubtract,
    $core.int? numberAdd,
    $core.int? numberRemove,
    $core.int? numberOverride,
    PatchDebugData_Platform? senderPlatform,
    $core.bool? isSenderPrimary,
  }) {
    final result = PatchDebugData._();
    if (currentLthash != null) result.currentLthash = currentLthash;
    if (newLthash != null) result.newLthash = newLthash;
    if (patchVersion != null) result.patchVersion = patchVersion;
    if (collectionName != null) result.collectionName = collectionName;
    if (firstFourBytesFromAHashOfSnapshotMACKey != null)
      result.firstFourBytesFromAHashOfSnapshotMACKey =
          firstFourBytesFromAHashOfSnapshotMACKey;
    if (newLthashSubtract != null) result.newLthashSubtract = newLthashSubtract;
    if (numberAdd != null) result.numberAdd = numberAdd;
    if (numberRemove != null) result.numberRemove = numberRemove;
    if (numberOverride != null) result.numberOverride = numberOverride;
    if (senderPlatform != null) result.senderPlatform = senderPlatform;
    if (isSenderPrimary != null) result.isSenderPrimary = isSenderPrimary;
    return result;
  }

  PatchDebugData._();

  factory PatchDebugData.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PatchDebugData()..mergeFromBuffer(data, registry);
  factory PatchDebugData.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PatchDebugData()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PatchDebugData',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufSyncAction'),
      createEmptyInstance: PatchDebugData.$_createMessage)
    ..a<$core.List<$core.int>>(
        1, _omitFieldNames ? '' : 'currentLthash', $pb.PbFieldType.OY,
        protoName: 'currentLthash')
    ..a<$core.List<$core.int>>(
        2, _omitFieldNames ? '' : 'newLthash', $pb.PbFieldType.OY,
        protoName: 'newLthash')
    ..a<$core.List<$core.int>>(
        3, _omitFieldNames ? '' : 'patchVersion', $pb.PbFieldType.OY,
        protoName: 'patchVersion')
    ..a<$core.List<$core.int>>(
        4, _omitFieldNames ? '' : 'collectionName', $pb.PbFieldType.OY,
        protoName: 'collectionName')
    ..a<$core.List<$core.int>>(
        5,
        _omitFieldNames ? '' : 'firstFourBytesFromAHashOfSnapshotMACKey',
        $pb.PbFieldType.OY,
        protoName: 'firstFourBytesFromAHashOfSnapshotMACKey')
    ..a<$core.List<$core.int>>(
        6, _omitFieldNames ? '' : 'newLthashSubtract', $pb.PbFieldType.OY,
        protoName: 'newLthashSubtract')
    ..aI(7, _omitFieldNames ? '' : 'numberAdd', protoName: 'numberAdd')
    ..aI(8, _omitFieldNames ? '' : 'numberRemove', protoName: 'numberRemove')
    ..aI(9, _omitFieldNames ? '' : 'numberOverride',
        protoName: 'numberOverride')
    ..aE<PatchDebugData_Platform>(10, _omitFieldNames ? '' : 'senderPlatform',
        protoName: 'senderPlatform', enumValues: PatchDebugData_Platform.values)
    ..aOB(11, _omitFieldNames ? '' : 'isSenderPrimary',
        protoName: 'isSenderPrimary')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PatchDebugData clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PatchDebugData copyWith(void Function(PatchDebugData) updates) =>
      super.copyWith((message) => updates(message as PatchDebugData))
          as PatchDebugData;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use PatchDebugData() / PatchDebugData.new instead')
  static PatchDebugData create() => PatchDebugData._();
  static $pb.GeneratedMessage $_createMessage() => PatchDebugData._();
  @$core.override
  PatchDebugData createEmptyInstance() => PatchDebugData._();
  @$core.pragma('dart2js:noInline')
  static PatchDebugData getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<PatchDebugData>(
          PatchDebugData.$_createMessage);
  static PatchDebugData? _defaultInstance;

  @$pb.TagNumber(1)
  $core.List<$core.int> get currentLthash => $_getN(0);
  @$pb.TagNumber(1)
  set currentLthash($core.List<$core.int> value) => $_setBytes(0, value);
  @$pb.TagNumber(1)
  $core.bool hasCurrentLthash() => $_has(0);
  @$pb.TagNumber(1)
  void clearCurrentLthash() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.List<$core.int> get newLthash => $_getN(1);
  @$pb.TagNumber(2)
  set newLthash($core.List<$core.int> value) => $_setBytes(1, value);
  @$pb.TagNumber(2)
  $core.bool hasNewLthash() => $_has(1);
  @$pb.TagNumber(2)
  void clearNewLthash() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.List<$core.int> get patchVersion => $_getN(2);
  @$pb.TagNumber(3)
  set patchVersion($core.List<$core.int> value) => $_setBytes(2, value);
  @$pb.TagNumber(3)
  $core.bool hasPatchVersion() => $_has(2);
  @$pb.TagNumber(3)
  void clearPatchVersion() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.List<$core.int> get collectionName => $_getN(3);
  @$pb.TagNumber(4)
  set collectionName($core.List<$core.int> value) => $_setBytes(3, value);
  @$pb.TagNumber(4)
  $core.bool hasCollectionName() => $_has(3);
  @$pb.TagNumber(4)
  void clearCollectionName() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.List<$core.int> get firstFourBytesFromAHashOfSnapshotMACKey =>
      $_getN(4);
  @$pb.TagNumber(5)
  set firstFourBytesFromAHashOfSnapshotMACKey($core.List<$core.int> value) =>
      $_setBytes(4, value);
  @$pb.TagNumber(5)
  $core.bool hasFirstFourBytesFromAHashOfSnapshotMACKey() => $_has(4);
  @$pb.TagNumber(5)
  void clearFirstFourBytesFromAHashOfSnapshotMACKey() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.List<$core.int> get newLthashSubtract => $_getN(5);
  @$pb.TagNumber(6)
  set newLthashSubtract($core.List<$core.int> value) => $_setBytes(5, value);
  @$pb.TagNumber(6)
  $core.bool hasNewLthashSubtract() => $_has(5);
  @$pb.TagNumber(6)
  void clearNewLthashSubtract() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.int get numberAdd => $_getIZ(6);
  @$pb.TagNumber(7)
  set numberAdd($core.int value) => $_setSignedInt32(6, value);
  @$pb.TagNumber(7)
  $core.bool hasNumberAdd() => $_has(6);
  @$pb.TagNumber(7)
  void clearNumberAdd() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.int get numberRemove => $_getIZ(7);
  @$pb.TagNumber(8)
  set numberRemove($core.int value) => $_setSignedInt32(7, value);
  @$pb.TagNumber(8)
  $core.bool hasNumberRemove() => $_has(7);
  @$pb.TagNumber(8)
  void clearNumberRemove() => $_clearField(8);

  @$pb.TagNumber(9)
  $core.int get numberOverride => $_getIZ(8);
  @$pb.TagNumber(9)
  set numberOverride($core.int value) => $_setSignedInt32(8, value);
  @$pb.TagNumber(9)
  $core.bool hasNumberOverride() => $_has(8);
  @$pb.TagNumber(9)
  void clearNumberOverride() => $_clearField(9);

  @$pb.TagNumber(10)
  PatchDebugData_Platform get senderPlatform => $_getN(9);
  @$pb.TagNumber(10)
  set senderPlatform(PatchDebugData_Platform value) => $_setField(10, value);
  @$pb.TagNumber(10)
  $core.bool hasSenderPlatform() => $_has(9);
  @$pb.TagNumber(10)
  void clearSenderPlatform() => $_clearField(10);

  @$pb.TagNumber(11)
  $core.bool get isSenderPrimary => $_getBF(10);
  @$pb.TagNumber(11)
  set isSenderPrimary($core.bool value) => $_setBool(10, value);
  @$pb.TagNumber(11)
  $core.bool hasIsSenderPrimary() => $_has(10);
  @$pb.TagNumber(11)
  void clearIsSenderPrimary() => $_clearField(11);
}

class RecentEmojiWeight extends $pb.GeneratedMessage {
  factory RecentEmojiWeight({
    $core.String? emoji,
    $core.double? weight,
  }) {
    final result = RecentEmojiWeight._();
    if (emoji != null) result.emoji = emoji;
    if (weight != null) result.weight = weight;
    return result;
  }

  RecentEmojiWeight._();

  factory RecentEmojiWeight.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RecentEmojiWeight()..mergeFromBuffer(data, registry);
  factory RecentEmojiWeight.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RecentEmojiWeight()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'RecentEmojiWeight',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufSyncAction'),
      createEmptyInstance: RecentEmojiWeight.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'emoji')
    ..aD(2, _omitFieldNames ? '' : 'weight', fieldType: $pb.PbFieldType.OF)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RecentEmojiWeight clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RecentEmojiWeight copyWith(void Function(RecentEmojiWeight) updates) =>
      super.copyWith((message) => updates(message as RecentEmojiWeight))
          as RecentEmojiWeight;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use RecentEmojiWeight() / RecentEmojiWeight.new instead')
  static RecentEmojiWeight create() => RecentEmojiWeight._();
  static $pb.GeneratedMessage $_createMessage() => RecentEmojiWeight._();
  @$core.override
  RecentEmojiWeight createEmptyInstance() => RecentEmojiWeight._();
  @$core.pragma('dart2js:noInline')
  static RecentEmojiWeight getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<RecentEmojiWeight>(
          RecentEmojiWeight.$_createMessage);
  static RecentEmojiWeight? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get emoji => $_getSZ(0);
  @$pb.TagNumber(1)
  set emoji($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasEmoji() => $_has(0);
  @$pb.TagNumber(1)
  void clearEmoji() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.double get weight => $_getN(1);
  @$pb.TagNumber(2)
  set weight($core.double value) => $_setFloat(1, value);
  @$pb.TagNumber(2)
  $core.bool hasWeight() => $_has(1);
  @$pb.TagNumber(2)
  void clearWeight() => $_clearField(2);
}

class StickerAudio extends $pb.GeneratedMessage {
  factory StickerAudio({
    $core.String? uRL,
    $core.String? mimetype,
    $core.List<$core.int>? fileSHA256,
    $fixnum.Int64? fileLength,
    $core.int? seconds,
    $core.List<$core.int>? mediaKey,
    $core.List<$core.int>? fileEncSHA256,
    $core.String? directPath,
    $fixnum.Int64? mediaKeyTimestamp,
    $core.List<$core.int>? waveform,
  }) {
    final result = StickerAudio._();
    if (uRL != null) result.uRL = uRL;
    if (mimetype != null) result.mimetype = mimetype;
    if (fileSHA256 != null) result.fileSHA256 = fileSHA256;
    if (fileLength != null) result.fileLength = fileLength;
    if (seconds != null) result.seconds = seconds;
    if (mediaKey != null) result.mediaKey = mediaKey;
    if (fileEncSHA256 != null) result.fileEncSHA256 = fileEncSHA256;
    if (directPath != null) result.directPath = directPath;
    if (mediaKeyTimestamp != null) result.mediaKeyTimestamp = mediaKeyTimestamp;
    if (waveform != null) result.waveform = waveform;
    return result;
  }

  StickerAudio._();

  factory StickerAudio.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      StickerAudio()..mergeFromBuffer(data, registry);
  factory StickerAudio.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      StickerAudio()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'StickerAudio',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufSyncAction'),
      createEmptyInstance: StickerAudio.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'URL', protoName: 'URL')
    ..aOS(2, _omitFieldNames ? '' : 'mimetype')
    ..a<$core.List<$core.int>>(
        3, _omitFieldNames ? '' : 'fileSHA256', $pb.PbFieldType.OY,
        protoName: 'fileSHA256')
    ..a<$fixnum.Int64>(
        4, _omitFieldNames ? '' : 'fileLength', $pb.PbFieldType.OU6,
        protoName: 'fileLength', defaultOrMaker: $fixnum.Int64.ZERO)
    ..aI(5, _omitFieldNames ? '' : 'seconds', fieldType: $pb.PbFieldType.OU3)
    ..a<$core.List<$core.int>>(
        7, _omitFieldNames ? '' : 'mediaKey', $pb.PbFieldType.OY,
        protoName: 'mediaKey')
    ..a<$core.List<$core.int>>(
        8, _omitFieldNames ? '' : 'fileEncSHA256', $pb.PbFieldType.OY,
        protoName: 'fileEncSHA256')
    ..aOS(9, _omitFieldNames ? '' : 'directPath', protoName: 'directPath')
    ..aInt64(10, _omitFieldNames ? '' : 'mediaKeyTimestamp',
        protoName: 'mediaKeyTimestamp')
    ..a<$core.List<$core.int>>(
        19, _omitFieldNames ? '' : 'waveform', $pb.PbFieldType.OY)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  StickerAudio clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  StickerAudio copyWith(void Function(StickerAudio) updates) =>
      super.copyWith((message) => updates(message as StickerAudio))
          as StickerAudio;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use StickerAudio() / StickerAudio.new instead')
  static StickerAudio create() => StickerAudio._();
  static $pb.GeneratedMessage $_createMessage() => StickerAudio._();
  @$core.override
  StickerAudio createEmptyInstance() => StickerAudio._();
  @$core.pragma('dart2js:noInline')
  static StickerAudio getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<StickerAudio>(
          StickerAudio.$_createMessage);
  static StickerAudio? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get uRL => $_getSZ(0);
  @$pb.TagNumber(1)
  set uRL($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasURL() => $_has(0);
  @$pb.TagNumber(1)
  void clearURL() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get mimetype => $_getSZ(1);
  @$pb.TagNumber(2)
  set mimetype($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasMimetype() => $_has(1);
  @$pb.TagNumber(2)
  void clearMimetype() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.List<$core.int> get fileSHA256 => $_getN(2);
  @$pb.TagNumber(3)
  set fileSHA256($core.List<$core.int> value) => $_setBytes(2, value);
  @$pb.TagNumber(3)
  $core.bool hasFileSHA256() => $_has(2);
  @$pb.TagNumber(3)
  void clearFileSHA256() => $_clearField(3);

  @$pb.TagNumber(4)
  $fixnum.Int64 get fileLength => $_getI64(3);
  @$pb.TagNumber(4)
  set fileLength($fixnum.Int64 value) => $_setInt64(3, value);
  @$pb.TagNumber(4)
  $core.bool hasFileLength() => $_has(3);
  @$pb.TagNumber(4)
  void clearFileLength() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.int get seconds => $_getIZ(4);
  @$pb.TagNumber(5)
  set seconds($core.int value) => $_setUnsignedInt32(4, value);
  @$pb.TagNumber(5)
  $core.bool hasSeconds() => $_has(4);
  @$pb.TagNumber(5)
  void clearSeconds() => $_clearField(5);

  @$pb.TagNumber(7)
  $core.List<$core.int> get mediaKey => $_getN(5);
  @$pb.TagNumber(7)
  set mediaKey($core.List<$core.int> value) => $_setBytes(5, value);
  @$pb.TagNumber(7)
  $core.bool hasMediaKey() => $_has(5);
  @$pb.TagNumber(7)
  void clearMediaKey() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.List<$core.int> get fileEncSHA256 => $_getN(6);
  @$pb.TagNumber(8)
  set fileEncSHA256($core.List<$core.int> value) => $_setBytes(6, value);
  @$pb.TagNumber(8)
  $core.bool hasFileEncSHA256() => $_has(6);
  @$pb.TagNumber(8)
  void clearFileEncSHA256() => $_clearField(8);

  @$pb.TagNumber(9)
  $core.String get directPath => $_getSZ(7);
  @$pb.TagNumber(9)
  set directPath($core.String value) => $_setString(7, value);
  @$pb.TagNumber(9)
  $core.bool hasDirectPath() => $_has(7);
  @$pb.TagNumber(9)
  void clearDirectPath() => $_clearField(9);

  @$pb.TagNumber(10)
  $fixnum.Int64 get mediaKeyTimestamp => $_getI64(8);
  @$pb.TagNumber(10)
  set mediaKeyTimestamp($fixnum.Int64 value) => $_setInt64(8, value);
  @$pb.TagNumber(10)
  $core.bool hasMediaKeyTimestamp() => $_has(8);
  @$pb.TagNumber(10)
  void clearMediaKeyTimestamp() => $_clearField(10);

  @$pb.TagNumber(19)
  $core.List<$core.int> get waveform => $_getN(9);
  @$pb.TagNumber(19)
  set waveform($core.List<$core.int> value) => $_setBytes(9, value);
  @$pb.TagNumber(19)
  $core.bool hasWaveform() => $_has(9);
  @$pb.TagNumber(19)
  void clearWaveform() => $_clearField(19);
}

class SyncActionValue extends $pb.GeneratedMessage {
  factory SyncActionValue({
    $fixnum.Int64? timestamp,
    StarAction? starAction,
    ContactAction? contactAction,
    MuteAction? muteAction,
    PinAction? pinAction,
    PushNameSetting? pushNameSetting,
    QuickReplyAction? quickReplyAction,
    RecentEmojiWeightsAction? recentEmojiWeightsAction,
    LabelEditAction? labelEditAction,
    LabelAssociationAction? labelAssociationAction,
    LocaleSetting? localeSetting,
    ArchiveChatAction? archiveChatAction,
    DeleteMessageForMeAction? deleteMessageForMeAction,
    KeyExpiration? keyExpiration,
    MarkChatAsReadAction? markChatAsReadAction,
    ClearChatAction? clearChatAction,
    DeleteChatAction? deleteChatAction,
    UnarchiveChatsSetting? unarchiveChatsSetting,
    PrimaryFeature? primaryFeature,
    AndroidUnsupportedActions? androidUnsupportedActions,
    AgentAction? agentAction,
    SubscriptionAction? subscriptionAction,
    UserStatusMuteAction? userStatusMuteAction,
    TimeFormatAction? timeFormatAction,
    NuxAction? nuxAction,
    PrimaryVersionAction? primaryVersionAction,
    StickerAction? stickerAction,
    RemoveRecentStickerAction? removeRecentStickerAction,
    ChatAssignmentAction? chatAssignment,
    ChatAssignmentOpenedStatusAction? chatAssignmentOpenedStatus,
    PnForLidChatAction? pnForLidChatAction,
    MarketingMessageAction? marketingMessageAction,
    MarketingMessageBroadcastAction? marketingMessageBroadcastAction,
    ExternalWebBetaAction? externalWebBetaAction,
    PrivacySettingRelayAllCalls? privacySettingRelayAllCalls,
    CallLogAction? callLogAction,
    UGCBot? ugcBot,
    StatusPrivacyAction? statusPrivacy,
    BotWelcomeRequestAction? botWelcomeRequestAction,
    DeleteIndividualCallLogAction? deleteIndividualCallLog,
    LabelReorderingAction? labelReorderingAction,
    PaymentInfoAction? paymentInfoAction,
    CustomPaymentMethodsAction? customPaymentMethodsAction,
    LockChatAction? lockChatAction,
    $0.ChatLockSettings? chatLockSettings,
    WamoUserIdentifierAction? wamoUserIdentifierAction,
    PrivacySettingDisableLinkPreviewsAction?
        privacySettingDisableLinkPreviewsAction,
    $1.DeviceCapabilities? deviceCapabilities,
    NoteEditAction? noteEditAction,
    FavoritesAction? favoritesAction,
    MerchantPaymentPartnerAction? merchantPaymentPartnerAction,
    WaffleAccountLinkStateAction? waffleAccountLinkStateAction,
    UsernameChatStartModeAction? usernameChatStartMode,
    NotificationActivitySettingAction? notificationActivitySettingAction,
    LidContactAction? lidContactAction,
    CtwaPerCustomerDataSharingAction? ctwaPerCustomerDataSharingAction,
    PaymentTosAction? paymentTosAction,
    PrivacySettingChannelsPersonalisedRecommendationAction?
        privacySettingChannelsPersonalisedRecommendationAction,
    DetectedOutcomesStatusAction? detectedOutcomesStatusAction,
    MaibaAIFeaturesControlAction? maibaAiFeaturesControlAction,
    BusinessBroadcastListAction? businessBroadcastListAction,
    MusicUserIdAction? musicUserIDAction,
    StatusPostOptInNotificationPreferencesAction?
        statusPostOptInNotificationPreferencesAction,
    AvatarUpdatedAction? avatarUpdatedAction,
    PrivateProcessingSettingAction? privateProcessingSettingAction,
    NewsletterSavedInterestsAction? newsletterSavedInterestsAction,
    AiThreadRenameAction? aiThreadRenameAction,
    InteractiveMessageAction? interactiveMessageAction,
    SettingsSyncAction? settingsSyncAction,
    OutContactAction? outContactAction,
    NctSaltSyncAction? nctSaltSyncAction,
    BusinessBroadcastCampaignAction? businessBroadcastCampaignAction,
    BusinessBroadcastInsightsAction? businessBroadcastInsightsAction,
    CustomerDataAction? customerDataAction,
    SubscriptionsSyncV2Action? subscriptionsSyncV2Action,
    ThreadPinAction? threadPinAction,
    AutoOrganizeBusinessChatSetting? autoOrganizeBusinessChatSetting,
    BizAISettingsNudgeAction? bizAiSettingsNudgeAction,
    CoexV2VersionAction? coexV2VersionAction,
    WASARootSecretAction? wasaRootSecretAction,
    BubbleLockMessageAction? bubbleLockMessageAction,
    LabelSublistAction? labelSublistAction,
    $1.DeviceCapabilities? deviceCapabilitiesV2,
    CtwaMessageReceivedAction? ctwaMessageReceivedAction,
    SharedDeviceAllowlistAction? sharedDeviceAllowlistAction,
    ContactManagerMetadataAction? contactManagerMetadataAction,
    BusinessFolderActivationAction? businessFolderActivationAction,
    GroupHistoryToggleAction? groupHistoryToggleAction,
    BBProPendingCustomerBaseAction? bbProPendingCustomerBaseAction,
    CommunityNestingStateAction? communityNestingStateAction,
    SharedDeviceSecretAction? sharedDeviceSecretAction,
    HatchCVMSecretAction? hatchCvmSecretAction,
    BusinessFolderChatPreferenceAction? businessFolderChatPreferenceAction,
    TeeClusterAssignmentAction? teeClusterAssignmentAction,
    ChannelsFolderChatPreferenceAction? channelsFolderChatPreferenceAction,
    LabelScheduleAction? labelScheduleAction,
  }) {
    final result = SyncActionValue._();
    if (timestamp != null) result.timestamp = timestamp;
    if (starAction != null) result.starAction = starAction;
    if (contactAction != null) result.contactAction = contactAction;
    if (muteAction != null) result.muteAction = muteAction;
    if (pinAction != null) result.pinAction = pinAction;
    if (pushNameSetting != null) result.pushNameSetting = pushNameSetting;
    if (quickReplyAction != null) result.quickReplyAction = quickReplyAction;
    if (recentEmojiWeightsAction != null)
      result.recentEmojiWeightsAction = recentEmojiWeightsAction;
    if (labelEditAction != null) result.labelEditAction = labelEditAction;
    if (labelAssociationAction != null)
      result.labelAssociationAction = labelAssociationAction;
    if (localeSetting != null) result.localeSetting = localeSetting;
    if (archiveChatAction != null) result.archiveChatAction = archiveChatAction;
    if (deleteMessageForMeAction != null)
      result.deleteMessageForMeAction = deleteMessageForMeAction;
    if (keyExpiration != null) result.keyExpiration = keyExpiration;
    if (markChatAsReadAction != null)
      result.markChatAsReadAction = markChatAsReadAction;
    if (clearChatAction != null) result.clearChatAction = clearChatAction;
    if (deleteChatAction != null) result.deleteChatAction = deleteChatAction;
    if (unarchiveChatsSetting != null)
      result.unarchiveChatsSetting = unarchiveChatsSetting;
    if (primaryFeature != null) result.primaryFeature = primaryFeature;
    if (androidUnsupportedActions != null)
      result.androidUnsupportedActions = androidUnsupportedActions;
    if (agentAction != null) result.agentAction = agentAction;
    if (subscriptionAction != null)
      result.subscriptionAction = subscriptionAction;
    if (userStatusMuteAction != null)
      result.userStatusMuteAction = userStatusMuteAction;
    if (timeFormatAction != null) result.timeFormatAction = timeFormatAction;
    if (nuxAction != null) result.nuxAction = nuxAction;
    if (primaryVersionAction != null)
      result.primaryVersionAction = primaryVersionAction;
    if (stickerAction != null) result.stickerAction = stickerAction;
    if (removeRecentStickerAction != null)
      result.removeRecentStickerAction = removeRecentStickerAction;
    if (chatAssignment != null) result.chatAssignment = chatAssignment;
    if (chatAssignmentOpenedStatus != null)
      result.chatAssignmentOpenedStatus = chatAssignmentOpenedStatus;
    if (pnForLidChatAction != null)
      result.pnForLidChatAction = pnForLidChatAction;
    if (marketingMessageAction != null)
      result.marketingMessageAction = marketingMessageAction;
    if (marketingMessageBroadcastAction != null)
      result.marketingMessageBroadcastAction = marketingMessageBroadcastAction;
    if (externalWebBetaAction != null)
      result.externalWebBetaAction = externalWebBetaAction;
    if (privacySettingRelayAllCalls != null)
      result.privacySettingRelayAllCalls = privacySettingRelayAllCalls;
    if (callLogAction != null) result.callLogAction = callLogAction;
    if (ugcBot != null) result.ugcBot = ugcBot;
    if (statusPrivacy != null) result.statusPrivacy = statusPrivacy;
    if (botWelcomeRequestAction != null)
      result.botWelcomeRequestAction = botWelcomeRequestAction;
    if (deleteIndividualCallLog != null)
      result.deleteIndividualCallLog = deleteIndividualCallLog;
    if (labelReorderingAction != null)
      result.labelReorderingAction = labelReorderingAction;
    if (paymentInfoAction != null) result.paymentInfoAction = paymentInfoAction;
    if (customPaymentMethodsAction != null)
      result.customPaymentMethodsAction = customPaymentMethodsAction;
    if (lockChatAction != null) result.lockChatAction = lockChatAction;
    if (chatLockSettings != null) result.chatLockSettings = chatLockSettings;
    if (wamoUserIdentifierAction != null)
      result.wamoUserIdentifierAction = wamoUserIdentifierAction;
    if (privacySettingDisableLinkPreviewsAction != null)
      result.privacySettingDisableLinkPreviewsAction =
          privacySettingDisableLinkPreviewsAction;
    if (deviceCapabilities != null)
      result.deviceCapabilities = deviceCapabilities;
    if (noteEditAction != null) result.noteEditAction = noteEditAction;
    if (favoritesAction != null) result.favoritesAction = favoritesAction;
    if (merchantPaymentPartnerAction != null)
      result.merchantPaymentPartnerAction = merchantPaymentPartnerAction;
    if (waffleAccountLinkStateAction != null)
      result.waffleAccountLinkStateAction = waffleAccountLinkStateAction;
    if (usernameChatStartMode != null)
      result.usernameChatStartMode = usernameChatStartMode;
    if (notificationActivitySettingAction != null)
      result.notificationActivitySettingAction =
          notificationActivitySettingAction;
    if (lidContactAction != null) result.lidContactAction = lidContactAction;
    if (ctwaPerCustomerDataSharingAction != null)
      result.ctwaPerCustomerDataSharingAction =
          ctwaPerCustomerDataSharingAction;
    if (paymentTosAction != null) result.paymentTosAction = paymentTosAction;
    if (privacySettingChannelsPersonalisedRecommendationAction != null)
      result.privacySettingChannelsPersonalisedRecommendationAction =
          privacySettingChannelsPersonalisedRecommendationAction;
    if (detectedOutcomesStatusAction != null)
      result.detectedOutcomesStatusAction = detectedOutcomesStatusAction;
    if (maibaAiFeaturesControlAction != null)
      result.maibaAiFeaturesControlAction = maibaAiFeaturesControlAction;
    if (businessBroadcastListAction != null)
      result.businessBroadcastListAction = businessBroadcastListAction;
    if (musicUserIDAction != null) result.musicUserIDAction = musicUserIDAction;
    if (statusPostOptInNotificationPreferencesAction != null)
      result.statusPostOptInNotificationPreferencesAction =
          statusPostOptInNotificationPreferencesAction;
    if (avatarUpdatedAction != null)
      result.avatarUpdatedAction = avatarUpdatedAction;
    if (privateProcessingSettingAction != null)
      result.privateProcessingSettingAction = privateProcessingSettingAction;
    if (newsletterSavedInterestsAction != null)
      result.newsletterSavedInterestsAction = newsletterSavedInterestsAction;
    if (aiThreadRenameAction != null)
      result.aiThreadRenameAction = aiThreadRenameAction;
    if (interactiveMessageAction != null)
      result.interactiveMessageAction = interactiveMessageAction;
    if (settingsSyncAction != null)
      result.settingsSyncAction = settingsSyncAction;
    if (outContactAction != null) result.outContactAction = outContactAction;
    if (nctSaltSyncAction != null) result.nctSaltSyncAction = nctSaltSyncAction;
    if (businessBroadcastCampaignAction != null)
      result.businessBroadcastCampaignAction = businessBroadcastCampaignAction;
    if (businessBroadcastInsightsAction != null)
      result.businessBroadcastInsightsAction = businessBroadcastInsightsAction;
    if (customerDataAction != null)
      result.customerDataAction = customerDataAction;
    if (subscriptionsSyncV2Action != null)
      result.subscriptionsSyncV2Action = subscriptionsSyncV2Action;
    if (threadPinAction != null) result.threadPinAction = threadPinAction;
    if (autoOrganizeBusinessChatSetting != null)
      result.autoOrganizeBusinessChatSetting = autoOrganizeBusinessChatSetting;
    if (bizAiSettingsNudgeAction != null)
      result.bizAiSettingsNudgeAction = bizAiSettingsNudgeAction;
    if (coexV2VersionAction != null)
      result.coexV2VersionAction = coexV2VersionAction;
    if (wasaRootSecretAction != null)
      result.wasaRootSecretAction = wasaRootSecretAction;
    if (bubbleLockMessageAction != null)
      result.bubbleLockMessageAction = bubbleLockMessageAction;
    if (labelSublistAction != null)
      result.labelSublistAction = labelSublistAction;
    if (deviceCapabilitiesV2 != null)
      result.deviceCapabilitiesV2 = deviceCapabilitiesV2;
    if (ctwaMessageReceivedAction != null)
      result.ctwaMessageReceivedAction = ctwaMessageReceivedAction;
    if (sharedDeviceAllowlistAction != null)
      result.sharedDeviceAllowlistAction = sharedDeviceAllowlistAction;
    if (contactManagerMetadataAction != null)
      result.contactManagerMetadataAction = contactManagerMetadataAction;
    if (businessFolderActivationAction != null)
      result.businessFolderActivationAction = businessFolderActivationAction;
    if (groupHistoryToggleAction != null)
      result.groupHistoryToggleAction = groupHistoryToggleAction;
    if (bbProPendingCustomerBaseAction != null)
      result.bbProPendingCustomerBaseAction = bbProPendingCustomerBaseAction;
    if (communityNestingStateAction != null)
      result.communityNestingStateAction = communityNestingStateAction;
    if (sharedDeviceSecretAction != null)
      result.sharedDeviceSecretAction = sharedDeviceSecretAction;
    if (hatchCvmSecretAction != null)
      result.hatchCvmSecretAction = hatchCvmSecretAction;
    if (businessFolderChatPreferenceAction != null)
      result.businessFolderChatPreferenceAction =
          businessFolderChatPreferenceAction;
    if (teeClusterAssignmentAction != null)
      result.teeClusterAssignmentAction = teeClusterAssignmentAction;
    if (channelsFolderChatPreferenceAction != null)
      result.channelsFolderChatPreferenceAction =
          channelsFolderChatPreferenceAction;
    if (labelScheduleAction != null)
      result.labelScheduleAction = labelScheduleAction;
    return result;
  }

  SyncActionValue._();

  factory SyncActionValue.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SyncActionValue()..mergeFromBuffer(data, registry);
  factory SyncActionValue.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SyncActionValue()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SyncActionValue',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufSyncAction'),
      createEmptyInstance: SyncActionValue.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'timestamp')
    ..aOM<StarAction>(2, _omitFieldNames ? '' : 'starAction',
        protoName: 'starAction', subBuilder: StarAction.$_createMessage)
    ..aOM<ContactAction>(3, _omitFieldNames ? '' : 'contactAction',
        protoName: 'contactAction', subBuilder: ContactAction.$_createMessage)
    ..aOM<MuteAction>(4, _omitFieldNames ? '' : 'muteAction',
        protoName: 'muteAction', subBuilder: MuteAction.$_createMessage)
    ..aOM<PinAction>(5, _omitFieldNames ? '' : 'pinAction',
        protoName: 'pinAction', subBuilder: PinAction.$_createMessage)
    ..aOM<PushNameSetting>(7, _omitFieldNames ? '' : 'pushNameSetting',
        protoName: 'pushNameSetting',
        subBuilder: PushNameSetting.$_createMessage)
    ..aOM<QuickReplyAction>(8, _omitFieldNames ? '' : 'quickReplyAction',
        protoName: 'quickReplyAction',
        subBuilder: QuickReplyAction.$_createMessage)
    ..aOM<RecentEmojiWeightsAction>(
        11, _omitFieldNames ? '' : 'recentEmojiWeightsAction',
        protoName: 'recentEmojiWeightsAction',
        subBuilder: RecentEmojiWeightsAction.$_createMessage)
    ..aOM<LabelEditAction>(14, _omitFieldNames ? '' : 'labelEditAction',
        protoName: 'labelEditAction',
        subBuilder: LabelEditAction.$_createMessage)
    ..aOM<LabelAssociationAction>(
        15, _omitFieldNames ? '' : 'labelAssociationAction',
        protoName: 'labelAssociationAction',
        subBuilder: LabelAssociationAction.$_createMessage)
    ..aOM<LocaleSetting>(16, _omitFieldNames ? '' : 'localeSetting',
        protoName: 'localeSetting', subBuilder: LocaleSetting.$_createMessage)
    ..aOM<ArchiveChatAction>(17, _omitFieldNames ? '' : 'archiveChatAction',
        protoName: 'archiveChatAction',
        subBuilder: ArchiveChatAction.$_createMessage)
    ..aOM<DeleteMessageForMeAction>(
        18, _omitFieldNames ? '' : 'deleteMessageForMeAction',
        protoName: 'deleteMessageForMeAction',
        subBuilder: DeleteMessageForMeAction.$_createMessage)
    ..aOM<KeyExpiration>(19, _omitFieldNames ? '' : 'keyExpiration',
        protoName: 'keyExpiration', subBuilder: KeyExpiration.$_createMessage)
    ..aOM<MarkChatAsReadAction>(
        20, _omitFieldNames ? '' : 'markChatAsReadAction',
        protoName: 'markChatAsReadAction',
        subBuilder: MarkChatAsReadAction.$_createMessage)
    ..aOM<ClearChatAction>(21, _omitFieldNames ? '' : 'clearChatAction',
        protoName: 'clearChatAction',
        subBuilder: ClearChatAction.$_createMessage)
    ..aOM<DeleteChatAction>(22, _omitFieldNames ? '' : 'deleteChatAction',
        protoName: 'deleteChatAction',
        subBuilder: DeleteChatAction.$_createMessage)
    ..aOM<UnarchiveChatsSetting>(
        23, _omitFieldNames ? '' : 'unarchiveChatsSetting',
        protoName: 'unarchiveChatsSetting',
        subBuilder: UnarchiveChatsSetting.$_createMessage)
    ..aOM<PrimaryFeature>(24, _omitFieldNames ? '' : 'primaryFeature',
        protoName: 'primaryFeature', subBuilder: PrimaryFeature.$_createMessage)
    ..aOM<AndroidUnsupportedActions>(
        26, _omitFieldNames ? '' : 'androidUnsupportedActions',
        protoName: 'androidUnsupportedActions',
        subBuilder: AndroidUnsupportedActions.$_createMessage)
    ..aOM<AgentAction>(27, _omitFieldNames ? '' : 'agentAction',
        protoName: 'agentAction', subBuilder: AgentAction.$_createMessage)
    ..aOM<SubscriptionAction>(28, _omitFieldNames ? '' : 'subscriptionAction',
        protoName: 'subscriptionAction',
        subBuilder: SubscriptionAction.$_createMessage)
    ..aOM<UserStatusMuteAction>(
        29, _omitFieldNames ? '' : 'userStatusMuteAction',
        protoName: 'userStatusMuteAction',
        subBuilder: UserStatusMuteAction.$_createMessage)
    ..aOM<TimeFormatAction>(30, _omitFieldNames ? '' : 'timeFormatAction',
        protoName: 'timeFormatAction',
        subBuilder: TimeFormatAction.$_createMessage)
    ..aOM<NuxAction>(31, _omitFieldNames ? '' : 'nuxAction',
        protoName: 'nuxAction', subBuilder: NuxAction.$_createMessage)
    ..aOM<PrimaryVersionAction>(
        32, _omitFieldNames ? '' : 'primaryVersionAction',
        protoName: 'primaryVersionAction',
        subBuilder: PrimaryVersionAction.$_createMessage)
    ..aOM<StickerAction>(33, _omitFieldNames ? '' : 'stickerAction',
        protoName: 'stickerAction', subBuilder: StickerAction.$_createMessage)
    ..aOM<RemoveRecentStickerAction>(
        34, _omitFieldNames ? '' : 'removeRecentStickerAction',
        protoName: 'removeRecentStickerAction',
        subBuilder: RemoveRecentStickerAction.$_createMessage)
    ..aOM<ChatAssignmentAction>(35, _omitFieldNames ? '' : 'chatAssignment',
        protoName: 'chatAssignment',
        subBuilder: ChatAssignmentAction.$_createMessage)
    ..aOM<ChatAssignmentOpenedStatusAction>(
        36, _omitFieldNames ? '' : 'chatAssignmentOpenedStatus',
        protoName: 'chatAssignmentOpenedStatus',
        subBuilder: ChatAssignmentOpenedStatusAction.$_createMessage)
    ..aOM<PnForLidChatAction>(37, _omitFieldNames ? '' : 'pnForLidChatAction',
        protoName: 'pnForLidChatAction',
        subBuilder: PnForLidChatAction.$_createMessage)
    ..aOM<MarketingMessageAction>(
        38, _omitFieldNames ? '' : 'marketingMessageAction',
        protoName: 'marketingMessageAction',
        subBuilder: MarketingMessageAction.$_createMessage)
    ..aOM<MarketingMessageBroadcastAction>(
        39, _omitFieldNames ? '' : 'marketingMessageBroadcastAction',
        protoName: 'marketingMessageBroadcastAction',
        subBuilder: MarketingMessageBroadcastAction.$_createMessage)
    ..aOM<ExternalWebBetaAction>(
        40, _omitFieldNames ? '' : 'externalWebBetaAction',
        protoName: 'externalWebBetaAction',
        subBuilder: ExternalWebBetaAction.$_createMessage)
    ..aOM<PrivacySettingRelayAllCalls>(
        41, _omitFieldNames ? '' : 'privacySettingRelayAllCalls',
        protoName: 'privacySettingRelayAllCalls',
        subBuilder: PrivacySettingRelayAllCalls.$_createMessage)
    ..aOM<CallLogAction>(42, _omitFieldNames ? '' : 'callLogAction',
        protoName: 'callLogAction', subBuilder: CallLogAction.$_createMessage)
    ..aOM<UGCBot>(43, _omitFieldNames ? '' : 'ugcBot',
        protoName: 'ugcBot', subBuilder: UGCBot.$_createMessage)
    ..aOM<StatusPrivacyAction>(44, _omitFieldNames ? '' : 'statusPrivacy',
        protoName: 'statusPrivacy',
        subBuilder: StatusPrivacyAction.$_createMessage)
    ..aOM<BotWelcomeRequestAction>(
        45, _omitFieldNames ? '' : 'botWelcomeRequestAction',
        protoName: 'botWelcomeRequestAction',
        subBuilder: BotWelcomeRequestAction.$_createMessage)
    ..aOM<DeleteIndividualCallLogAction>(
        46, _omitFieldNames ? '' : 'deleteIndividualCallLog',
        protoName: 'deleteIndividualCallLog',
        subBuilder: DeleteIndividualCallLogAction.$_createMessage)
    ..aOM<LabelReorderingAction>(
        47, _omitFieldNames ? '' : 'labelReorderingAction',
        protoName: 'labelReorderingAction',
        subBuilder: LabelReorderingAction.$_createMessage)
    ..aOM<PaymentInfoAction>(48, _omitFieldNames ? '' : 'paymentInfoAction',
        protoName: 'paymentInfoAction',
        subBuilder: PaymentInfoAction.$_createMessage)
    ..aOM<CustomPaymentMethodsAction>(
        49, _omitFieldNames ? '' : 'customPaymentMethodsAction',
        protoName: 'customPaymentMethodsAction',
        subBuilder: CustomPaymentMethodsAction.$_createMessage)
    ..aOM<LockChatAction>(50, _omitFieldNames ? '' : 'lockChatAction',
        protoName: 'lockChatAction', subBuilder: LockChatAction.$_createMessage)
    ..aOM<$0.ChatLockSettings>(51, _omitFieldNames ? '' : 'chatLockSettings',
        protoName: 'chatLockSettings',
        subBuilder: $0.ChatLockSettings.$_createMessage)
    ..aOM<WamoUserIdentifierAction>(
        52, _omitFieldNames ? '' : 'wamoUserIdentifierAction',
        protoName: 'wamoUserIdentifierAction',
        subBuilder: WamoUserIdentifierAction.$_createMessage)
    ..aOM<PrivacySettingDisableLinkPreviewsAction>(
        53, _omitFieldNames ? '' : 'privacySettingDisableLinkPreviewsAction',
        protoName: 'privacySettingDisableLinkPreviewsAction',
        subBuilder: PrivacySettingDisableLinkPreviewsAction.$_createMessage)
    ..aOM<$1.DeviceCapabilities>(
        54, _omitFieldNames ? '' : 'deviceCapabilities',
        protoName: 'deviceCapabilities',
        subBuilder: $1.DeviceCapabilities.$_createMessage)
    ..aOM<NoteEditAction>(55, _omitFieldNames ? '' : 'noteEditAction',
        protoName: 'noteEditAction', subBuilder: NoteEditAction.$_createMessage)
    ..aOM<FavoritesAction>(56, _omitFieldNames ? '' : 'favoritesAction',
        protoName: 'favoritesAction',
        subBuilder: FavoritesAction.$_createMessage)
    ..aOM<MerchantPaymentPartnerAction>(
        57, _omitFieldNames ? '' : 'merchantPaymentPartnerAction',
        protoName: 'merchantPaymentPartnerAction',
        subBuilder: MerchantPaymentPartnerAction.$_createMessage)
    ..aOM<WaffleAccountLinkStateAction>(
        58, _omitFieldNames ? '' : 'waffleAccountLinkStateAction',
        protoName: 'waffleAccountLinkStateAction',
        subBuilder: WaffleAccountLinkStateAction.$_createMessage)
    ..aOM<UsernameChatStartModeAction>(
        59, _omitFieldNames ? '' : 'usernameChatStartMode',
        protoName: 'usernameChatStartMode',
        subBuilder: UsernameChatStartModeAction.$_createMessage)
    ..aOM<NotificationActivitySettingAction>(
        60, _omitFieldNames ? '' : 'notificationActivitySettingAction',
        protoName: 'notificationActivitySettingAction',
        subBuilder: NotificationActivitySettingAction.$_createMessage)
    ..aOM<LidContactAction>(61, _omitFieldNames ? '' : 'lidContactAction',
        protoName: 'lidContactAction',
        subBuilder: LidContactAction.$_createMessage)
    ..aOM<CtwaPerCustomerDataSharingAction>(
        62, _omitFieldNames ? '' : 'ctwaPerCustomerDataSharingAction',
        protoName: 'ctwaPerCustomerDataSharingAction',
        subBuilder: CtwaPerCustomerDataSharingAction.$_createMessage)
    ..aOM<PaymentTosAction>(63, _omitFieldNames ? '' : 'paymentTosAction',
        protoName: 'paymentTosAction',
        subBuilder: PaymentTosAction.$_createMessage)
    ..aOM<PrivacySettingChannelsPersonalisedRecommendationAction>(
        64,
        _omitFieldNames
            ? ''
            : 'privacySettingChannelsPersonalisedRecommendationAction',
        protoName: 'privacySettingChannelsPersonalisedRecommendationAction',
        subBuilder: PrivacySettingChannelsPersonalisedRecommendationAction
            .$_createMessage)
    ..aOM<DetectedOutcomesStatusAction>(
        66, _omitFieldNames ? '' : 'detectedOutcomesStatusAction',
        protoName: 'detectedOutcomesStatusAction',
        subBuilder: DetectedOutcomesStatusAction.$_createMessage)
    ..aOM<MaibaAIFeaturesControlAction>(
        68, _omitFieldNames ? '' : 'maibaAiFeaturesControlAction',
        protoName: 'maibaAiFeaturesControlAction',
        subBuilder: MaibaAIFeaturesControlAction.$_createMessage)
    ..aOM<BusinessBroadcastListAction>(
        69, _omitFieldNames ? '' : 'businessBroadcastListAction',
        protoName: 'businessBroadcastListAction',
        subBuilder: BusinessBroadcastListAction.$_createMessage)
    ..aOM<MusicUserIdAction>(70, _omitFieldNames ? '' : 'musicUserIDAction',
        protoName: 'musicUserIDAction',
        subBuilder: MusicUserIdAction.$_createMessage)
    ..aOM<StatusPostOptInNotificationPreferencesAction>(71,
        _omitFieldNames ? '' : 'statusPostOptInNotificationPreferencesAction',
        protoName: 'statusPostOptInNotificationPreferencesAction',
        subBuilder:
            StatusPostOptInNotificationPreferencesAction.$_createMessage)
    ..aOM<AvatarUpdatedAction>(72, _omitFieldNames ? '' : 'avatarUpdatedAction',
        protoName: 'avatarUpdatedAction',
        subBuilder: AvatarUpdatedAction.$_createMessage)
    ..aOM<PrivateProcessingSettingAction>(
        74, _omitFieldNames ? '' : 'privateProcessingSettingAction',
        protoName: 'privateProcessingSettingAction',
        subBuilder: PrivateProcessingSettingAction.$_createMessage)
    ..aOM<NewsletterSavedInterestsAction>(
        75, _omitFieldNames ? '' : 'newsletterSavedInterestsAction',
        protoName: 'newsletterSavedInterestsAction',
        subBuilder: NewsletterSavedInterestsAction.$_createMessage)
    ..aOM<AiThreadRenameAction>(
        76, _omitFieldNames ? '' : 'aiThreadRenameAction',
        protoName: 'aiThreadRenameAction',
        subBuilder: AiThreadRenameAction.$_createMessage)
    ..aOM<InteractiveMessageAction>(
        77, _omitFieldNames ? '' : 'interactiveMessageAction',
        protoName: 'interactiveMessageAction',
        subBuilder: InteractiveMessageAction.$_createMessage)
    ..aOM<SettingsSyncAction>(78, _omitFieldNames ? '' : 'settingsSyncAction',
        protoName: 'settingsSyncAction',
        subBuilder: SettingsSyncAction.$_createMessage)
    ..aOM<OutContactAction>(79, _omitFieldNames ? '' : 'outContactAction',
        protoName: 'outContactAction',
        subBuilder: OutContactAction.$_createMessage)
    ..aOM<NctSaltSyncAction>(80, _omitFieldNames ? '' : 'nctSaltSyncAction',
        protoName: 'nctSaltSyncAction',
        subBuilder: NctSaltSyncAction.$_createMessage)
    ..aOM<BusinessBroadcastCampaignAction>(
        81, _omitFieldNames ? '' : 'businessBroadcastCampaignAction',
        protoName: 'businessBroadcastCampaignAction',
        subBuilder: BusinessBroadcastCampaignAction.$_createMessage)
    ..aOM<BusinessBroadcastInsightsAction>(
        82, _omitFieldNames ? '' : 'businessBroadcastInsightsAction',
        protoName: 'businessBroadcastInsightsAction',
        subBuilder: BusinessBroadcastInsightsAction.$_createMessage)
    ..aOM<CustomerDataAction>(83, _omitFieldNames ? '' : 'customerDataAction',
        protoName: 'customerDataAction',
        subBuilder: CustomerDataAction.$_createMessage)
    ..aOM<SubscriptionsSyncV2Action>(
        84, _omitFieldNames ? '' : 'subscriptionsSyncV2Action',
        protoName: 'subscriptionsSyncV2Action',
        subBuilder: SubscriptionsSyncV2Action.$_createMessage)
    ..aOM<ThreadPinAction>(85, _omitFieldNames ? '' : 'threadPinAction',
        protoName: 'threadPinAction',
        subBuilder: ThreadPinAction.$_createMessage)
    ..aOM<AutoOrganizeBusinessChatSetting>(
        86, _omitFieldNames ? '' : 'autoOrganizeBusinessChatSetting',
        protoName: 'autoOrganizeBusinessChatSetting',
        subBuilder: AutoOrganizeBusinessChatSetting.$_createMessage)
    ..aOM<BizAISettingsNudgeAction>(
        87, _omitFieldNames ? '' : 'bizAiSettingsNudgeAction',
        protoName: 'bizAiSettingsNudgeAction',
        subBuilder: BizAISettingsNudgeAction.$_createMessage)
    ..aOM<CoexV2VersionAction>(88, _omitFieldNames ? '' : 'coexV2VersionAction',
        protoName: 'coexV2VersionAction',
        subBuilder: CoexV2VersionAction.$_createMessage)
    ..aOM<WASARootSecretAction>(
        89, _omitFieldNames ? '' : 'wasaRootSecretAction',
        protoName: 'wasaRootSecretAction',
        subBuilder: WASARootSecretAction.$_createMessage)
    ..aOM<BubbleLockMessageAction>(
        90, _omitFieldNames ? '' : 'bubbleLockMessageAction',
        protoName: 'bubbleLockMessageAction',
        subBuilder: BubbleLockMessageAction.$_createMessage)
    ..aOM<LabelSublistAction>(91, _omitFieldNames ? '' : 'labelSublistAction',
        protoName: 'labelSublistAction',
        subBuilder: LabelSublistAction.$_createMessage)
    ..aOM<$1.DeviceCapabilities>(
        92, _omitFieldNames ? '' : 'deviceCapabilitiesV2',
        protoName: 'deviceCapabilitiesV2',
        subBuilder: $1.DeviceCapabilities.$_createMessage)
    ..aOM<CtwaMessageReceivedAction>(
        93, _omitFieldNames ? '' : 'ctwaMessageReceivedAction',
        protoName: 'ctwaMessageReceivedAction',
        subBuilder: CtwaMessageReceivedAction.$_createMessage)
    ..aOM<SharedDeviceAllowlistAction>(
        94, _omitFieldNames ? '' : 'sharedDeviceAllowlistAction',
        protoName: 'sharedDeviceAllowlistAction',
        subBuilder: SharedDeviceAllowlistAction.$_createMessage)
    ..aOM<ContactManagerMetadataAction>(
        95, _omitFieldNames ? '' : 'contactManagerMetadataAction',
        protoName: 'contactManagerMetadataAction',
        subBuilder: ContactManagerMetadataAction.$_createMessage)
    ..aOM<BusinessFolderActivationAction>(
        96, _omitFieldNames ? '' : 'businessFolderActivationAction',
        protoName: 'businessFolderActivationAction',
        subBuilder: BusinessFolderActivationAction.$_createMessage)
    ..aOM<GroupHistoryToggleAction>(
        97, _omitFieldNames ? '' : 'groupHistoryToggleAction',
        protoName: 'groupHistoryToggleAction',
        subBuilder: GroupHistoryToggleAction.$_createMessage)
    ..aOM<BBProPendingCustomerBaseAction>(
        98, _omitFieldNames ? '' : 'bbProPendingCustomerBaseAction',
        protoName: 'bbProPendingCustomerBaseAction',
        subBuilder: BBProPendingCustomerBaseAction.$_createMessage)
    ..aOM<CommunityNestingStateAction>(
        99, _omitFieldNames ? '' : 'communityNestingStateAction',
        protoName: 'communityNestingStateAction',
        subBuilder: CommunityNestingStateAction.$_createMessage)
    ..aOM<SharedDeviceSecretAction>(
        100, _omitFieldNames ? '' : 'sharedDeviceSecretAction',
        protoName: 'sharedDeviceSecretAction',
        subBuilder: SharedDeviceSecretAction.$_createMessage)
    ..aOM<HatchCVMSecretAction>(
        101, _omitFieldNames ? '' : 'hatchCvmSecretAction',
        protoName: 'hatchCvmSecretAction',
        subBuilder: HatchCVMSecretAction.$_createMessage)
    ..aOM<BusinessFolderChatPreferenceAction>(
        102, _omitFieldNames ? '' : 'businessFolderChatPreferenceAction',
        protoName: 'businessFolderChatPreferenceAction',
        subBuilder: BusinessFolderChatPreferenceAction.$_createMessage)
    ..aOM<TeeClusterAssignmentAction>(
        103, _omitFieldNames ? '' : 'teeClusterAssignmentAction',
        protoName: 'teeClusterAssignmentAction',
        subBuilder: TeeClusterAssignmentAction.$_createMessage)
    ..aOM<ChannelsFolderChatPreferenceAction>(
        104, _omitFieldNames ? '' : 'channelsFolderChatPreferenceAction',
        protoName: 'channelsFolderChatPreferenceAction',
        subBuilder: ChannelsFolderChatPreferenceAction.$_createMessage)
    ..aOM<LabelScheduleAction>(
        105, _omitFieldNames ? '' : 'labelScheduleAction',
        protoName: 'labelScheduleAction',
        subBuilder: LabelScheduleAction.$_createMessage);

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SyncActionValue clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SyncActionValue copyWith(void Function(SyncActionValue) updates) =>
      super.copyWith((message) => updates(message as SyncActionValue))
          as SyncActionValue;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use SyncActionValue() / SyncActionValue.new instead')
  static SyncActionValue create() => SyncActionValue._();
  static $pb.GeneratedMessage $_createMessage() => SyncActionValue._();
  @$core.override
  SyncActionValue createEmptyInstance() => SyncActionValue._();
  @$core.pragma('dart2js:noInline')
  static SyncActionValue getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<SyncActionValue>(
          SyncActionValue.$_createMessage);
  static SyncActionValue? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get timestamp => $_getI64(0);
  @$pb.TagNumber(1)
  set timestamp($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasTimestamp() => $_has(0);
  @$pb.TagNumber(1)
  void clearTimestamp() => $_clearField(1);

  @$pb.TagNumber(2)
  StarAction get starAction => $_getN(1);
  @$pb.TagNumber(2)
  set starAction(StarAction value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasStarAction() => $_has(1);
  @$pb.TagNumber(2)
  void clearStarAction() => $_clearField(2);
  @$pb.TagNumber(2)
  StarAction ensureStarAction() => $_ensure(1);

  @$pb.TagNumber(3)
  ContactAction get contactAction => $_getN(2);
  @$pb.TagNumber(3)
  set contactAction(ContactAction value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasContactAction() => $_has(2);
  @$pb.TagNumber(3)
  void clearContactAction() => $_clearField(3);
  @$pb.TagNumber(3)
  ContactAction ensureContactAction() => $_ensure(2);

  @$pb.TagNumber(4)
  MuteAction get muteAction => $_getN(3);
  @$pb.TagNumber(4)
  set muteAction(MuteAction value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasMuteAction() => $_has(3);
  @$pb.TagNumber(4)
  void clearMuteAction() => $_clearField(4);
  @$pb.TagNumber(4)
  MuteAction ensureMuteAction() => $_ensure(3);

  @$pb.TagNumber(5)
  PinAction get pinAction => $_getN(4);
  @$pb.TagNumber(5)
  set pinAction(PinAction value) => $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasPinAction() => $_has(4);
  @$pb.TagNumber(5)
  void clearPinAction() => $_clearField(5);
  @$pb.TagNumber(5)
  PinAction ensurePinAction() => $_ensure(4);

  @$pb.TagNumber(7)
  PushNameSetting get pushNameSetting => $_getN(5);
  @$pb.TagNumber(7)
  set pushNameSetting(PushNameSetting value) => $_setField(7, value);
  @$pb.TagNumber(7)
  $core.bool hasPushNameSetting() => $_has(5);
  @$pb.TagNumber(7)
  void clearPushNameSetting() => $_clearField(7);
  @$pb.TagNumber(7)
  PushNameSetting ensurePushNameSetting() => $_ensure(5);

  @$pb.TagNumber(8)
  QuickReplyAction get quickReplyAction => $_getN(6);
  @$pb.TagNumber(8)
  set quickReplyAction(QuickReplyAction value) => $_setField(8, value);
  @$pb.TagNumber(8)
  $core.bool hasQuickReplyAction() => $_has(6);
  @$pb.TagNumber(8)
  void clearQuickReplyAction() => $_clearField(8);
  @$pb.TagNumber(8)
  QuickReplyAction ensureQuickReplyAction() => $_ensure(6);

  @$pb.TagNumber(11)
  RecentEmojiWeightsAction get recentEmojiWeightsAction => $_getN(7);
  @$pb.TagNumber(11)
  set recentEmojiWeightsAction(RecentEmojiWeightsAction value) =>
      $_setField(11, value);
  @$pb.TagNumber(11)
  $core.bool hasRecentEmojiWeightsAction() => $_has(7);
  @$pb.TagNumber(11)
  void clearRecentEmojiWeightsAction() => $_clearField(11);
  @$pb.TagNumber(11)
  RecentEmojiWeightsAction ensureRecentEmojiWeightsAction() => $_ensure(7);

  @$pb.TagNumber(14)
  LabelEditAction get labelEditAction => $_getN(8);
  @$pb.TagNumber(14)
  set labelEditAction(LabelEditAction value) => $_setField(14, value);
  @$pb.TagNumber(14)
  $core.bool hasLabelEditAction() => $_has(8);
  @$pb.TagNumber(14)
  void clearLabelEditAction() => $_clearField(14);
  @$pb.TagNumber(14)
  LabelEditAction ensureLabelEditAction() => $_ensure(8);

  @$pb.TagNumber(15)
  LabelAssociationAction get labelAssociationAction => $_getN(9);
  @$pb.TagNumber(15)
  set labelAssociationAction(LabelAssociationAction value) =>
      $_setField(15, value);
  @$pb.TagNumber(15)
  $core.bool hasLabelAssociationAction() => $_has(9);
  @$pb.TagNumber(15)
  void clearLabelAssociationAction() => $_clearField(15);
  @$pb.TagNumber(15)
  LabelAssociationAction ensureLabelAssociationAction() => $_ensure(9);

  @$pb.TagNumber(16)
  LocaleSetting get localeSetting => $_getN(10);
  @$pb.TagNumber(16)
  set localeSetting(LocaleSetting value) => $_setField(16, value);
  @$pb.TagNumber(16)
  $core.bool hasLocaleSetting() => $_has(10);
  @$pb.TagNumber(16)
  void clearLocaleSetting() => $_clearField(16);
  @$pb.TagNumber(16)
  LocaleSetting ensureLocaleSetting() => $_ensure(10);

  @$pb.TagNumber(17)
  ArchiveChatAction get archiveChatAction => $_getN(11);
  @$pb.TagNumber(17)
  set archiveChatAction(ArchiveChatAction value) => $_setField(17, value);
  @$pb.TagNumber(17)
  $core.bool hasArchiveChatAction() => $_has(11);
  @$pb.TagNumber(17)
  void clearArchiveChatAction() => $_clearField(17);
  @$pb.TagNumber(17)
  ArchiveChatAction ensureArchiveChatAction() => $_ensure(11);

  @$pb.TagNumber(18)
  DeleteMessageForMeAction get deleteMessageForMeAction => $_getN(12);
  @$pb.TagNumber(18)
  set deleteMessageForMeAction(DeleteMessageForMeAction value) =>
      $_setField(18, value);
  @$pb.TagNumber(18)
  $core.bool hasDeleteMessageForMeAction() => $_has(12);
  @$pb.TagNumber(18)
  void clearDeleteMessageForMeAction() => $_clearField(18);
  @$pb.TagNumber(18)
  DeleteMessageForMeAction ensureDeleteMessageForMeAction() => $_ensure(12);

  @$pb.TagNumber(19)
  KeyExpiration get keyExpiration => $_getN(13);
  @$pb.TagNumber(19)
  set keyExpiration(KeyExpiration value) => $_setField(19, value);
  @$pb.TagNumber(19)
  $core.bool hasKeyExpiration() => $_has(13);
  @$pb.TagNumber(19)
  void clearKeyExpiration() => $_clearField(19);
  @$pb.TagNumber(19)
  KeyExpiration ensureKeyExpiration() => $_ensure(13);

  @$pb.TagNumber(20)
  MarkChatAsReadAction get markChatAsReadAction => $_getN(14);
  @$pb.TagNumber(20)
  set markChatAsReadAction(MarkChatAsReadAction value) => $_setField(20, value);
  @$pb.TagNumber(20)
  $core.bool hasMarkChatAsReadAction() => $_has(14);
  @$pb.TagNumber(20)
  void clearMarkChatAsReadAction() => $_clearField(20);
  @$pb.TagNumber(20)
  MarkChatAsReadAction ensureMarkChatAsReadAction() => $_ensure(14);

  @$pb.TagNumber(21)
  ClearChatAction get clearChatAction => $_getN(15);
  @$pb.TagNumber(21)
  set clearChatAction(ClearChatAction value) => $_setField(21, value);
  @$pb.TagNumber(21)
  $core.bool hasClearChatAction() => $_has(15);
  @$pb.TagNumber(21)
  void clearClearChatAction() => $_clearField(21);
  @$pb.TagNumber(21)
  ClearChatAction ensureClearChatAction() => $_ensure(15);

  @$pb.TagNumber(22)
  DeleteChatAction get deleteChatAction => $_getN(16);
  @$pb.TagNumber(22)
  set deleteChatAction(DeleteChatAction value) => $_setField(22, value);
  @$pb.TagNumber(22)
  $core.bool hasDeleteChatAction() => $_has(16);
  @$pb.TagNumber(22)
  void clearDeleteChatAction() => $_clearField(22);
  @$pb.TagNumber(22)
  DeleteChatAction ensureDeleteChatAction() => $_ensure(16);

  @$pb.TagNumber(23)
  UnarchiveChatsSetting get unarchiveChatsSetting => $_getN(17);
  @$pb.TagNumber(23)
  set unarchiveChatsSetting(UnarchiveChatsSetting value) =>
      $_setField(23, value);
  @$pb.TagNumber(23)
  $core.bool hasUnarchiveChatsSetting() => $_has(17);
  @$pb.TagNumber(23)
  void clearUnarchiveChatsSetting() => $_clearField(23);
  @$pb.TagNumber(23)
  UnarchiveChatsSetting ensureUnarchiveChatsSetting() => $_ensure(17);

  @$pb.TagNumber(24)
  PrimaryFeature get primaryFeature => $_getN(18);
  @$pb.TagNumber(24)
  set primaryFeature(PrimaryFeature value) => $_setField(24, value);
  @$pb.TagNumber(24)
  $core.bool hasPrimaryFeature() => $_has(18);
  @$pb.TagNumber(24)
  void clearPrimaryFeature() => $_clearField(24);
  @$pb.TagNumber(24)
  PrimaryFeature ensurePrimaryFeature() => $_ensure(18);

  @$pb.TagNumber(26)
  AndroidUnsupportedActions get androidUnsupportedActions => $_getN(19);
  @$pb.TagNumber(26)
  set androidUnsupportedActions(AndroidUnsupportedActions value) =>
      $_setField(26, value);
  @$pb.TagNumber(26)
  $core.bool hasAndroidUnsupportedActions() => $_has(19);
  @$pb.TagNumber(26)
  void clearAndroidUnsupportedActions() => $_clearField(26);
  @$pb.TagNumber(26)
  AndroidUnsupportedActions ensureAndroidUnsupportedActions() => $_ensure(19);

  @$pb.TagNumber(27)
  AgentAction get agentAction => $_getN(20);
  @$pb.TagNumber(27)
  set agentAction(AgentAction value) => $_setField(27, value);
  @$pb.TagNumber(27)
  $core.bool hasAgentAction() => $_has(20);
  @$pb.TagNumber(27)
  void clearAgentAction() => $_clearField(27);
  @$pb.TagNumber(27)
  AgentAction ensureAgentAction() => $_ensure(20);

  @$pb.TagNumber(28)
  SubscriptionAction get subscriptionAction => $_getN(21);
  @$pb.TagNumber(28)
  set subscriptionAction(SubscriptionAction value) => $_setField(28, value);
  @$pb.TagNumber(28)
  $core.bool hasSubscriptionAction() => $_has(21);
  @$pb.TagNumber(28)
  void clearSubscriptionAction() => $_clearField(28);
  @$pb.TagNumber(28)
  SubscriptionAction ensureSubscriptionAction() => $_ensure(21);

  @$pb.TagNumber(29)
  UserStatusMuteAction get userStatusMuteAction => $_getN(22);
  @$pb.TagNumber(29)
  set userStatusMuteAction(UserStatusMuteAction value) => $_setField(29, value);
  @$pb.TagNumber(29)
  $core.bool hasUserStatusMuteAction() => $_has(22);
  @$pb.TagNumber(29)
  void clearUserStatusMuteAction() => $_clearField(29);
  @$pb.TagNumber(29)
  UserStatusMuteAction ensureUserStatusMuteAction() => $_ensure(22);

  @$pb.TagNumber(30)
  TimeFormatAction get timeFormatAction => $_getN(23);
  @$pb.TagNumber(30)
  set timeFormatAction(TimeFormatAction value) => $_setField(30, value);
  @$pb.TagNumber(30)
  $core.bool hasTimeFormatAction() => $_has(23);
  @$pb.TagNumber(30)
  void clearTimeFormatAction() => $_clearField(30);
  @$pb.TagNumber(30)
  TimeFormatAction ensureTimeFormatAction() => $_ensure(23);

  @$pb.TagNumber(31)
  NuxAction get nuxAction => $_getN(24);
  @$pb.TagNumber(31)
  set nuxAction(NuxAction value) => $_setField(31, value);
  @$pb.TagNumber(31)
  $core.bool hasNuxAction() => $_has(24);
  @$pb.TagNumber(31)
  void clearNuxAction() => $_clearField(31);
  @$pb.TagNumber(31)
  NuxAction ensureNuxAction() => $_ensure(24);

  @$pb.TagNumber(32)
  PrimaryVersionAction get primaryVersionAction => $_getN(25);
  @$pb.TagNumber(32)
  set primaryVersionAction(PrimaryVersionAction value) => $_setField(32, value);
  @$pb.TagNumber(32)
  $core.bool hasPrimaryVersionAction() => $_has(25);
  @$pb.TagNumber(32)
  void clearPrimaryVersionAction() => $_clearField(32);
  @$pb.TagNumber(32)
  PrimaryVersionAction ensurePrimaryVersionAction() => $_ensure(25);

  @$pb.TagNumber(33)
  StickerAction get stickerAction => $_getN(26);
  @$pb.TagNumber(33)
  set stickerAction(StickerAction value) => $_setField(33, value);
  @$pb.TagNumber(33)
  $core.bool hasStickerAction() => $_has(26);
  @$pb.TagNumber(33)
  void clearStickerAction() => $_clearField(33);
  @$pb.TagNumber(33)
  StickerAction ensureStickerAction() => $_ensure(26);

  @$pb.TagNumber(34)
  RemoveRecentStickerAction get removeRecentStickerAction => $_getN(27);
  @$pb.TagNumber(34)
  set removeRecentStickerAction(RemoveRecentStickerAction value) =>
      $_setField(34, value);
  @$pb.TagNumber(34)
  $core.bool hasRemoveRecentStickerAction() => $_has(27);
  @$pb.TagNumber(34)
  void clearRemoveRecentStickerAction() => $_clearField(34);
  @$pb.TagNumber(34)
  RemoveRecentStickerAction ensureRemoveRecentStickerAction() => $_ensure(27);

  @$pb.TagNumber(35)
  ChatAssignmentAction get chatAssignment => $_getN(28);
  @$pb.TagNumber(35)
  set chatAssignment(ChatAssignmentAction value) => $_setField(35, value);
  @$pb.TagNumber(35)
  $core.bool hasChatAssignment() => $_has(28);
  @$pb.TagNumber(35)
  void clearChatAssignment() => $_clearField(35);
  @$pb.TagNumber(35)
  ChatAssignmentAction ensureChatAssignment() => $_ensure(28);

  @$pb.TagNumber(36)
  ChatAssignmentOpenedStatusAction get chatAssignmentOpenedStatus => $_getN(29);
  @$pb.TagNumber(36)
  set chatAssignmentOpenedStatus(ChatAssignmentOpenedStatusAction value) =>
      $_setField(36, value);
  @$pb.TagNumber(36)
  $core.bool hasChatAssignmentOpenedStatus() => $_has(29);
  @$pb.TagNumber(36)
  void clearChatAssignmentOpenedStatus() => $_clearField(36);
  @$pb.TagNumber(36)
  ChatAssignmentOpenedStatusAction ensureChatAssignmentOpenedStatus() =>
      $_ensure(29);

  @$pb.TagNumber(37)
  PnForLidChatAction get pnForLidChatAction => $_getN(30);
  @$pb.TagNumber(37)
  set pnForLidChatAction(PnForLidChatAction value) => $_setField(37, value);
  @$pb.TagNumber(37)
  $core.bool hasPnForLidChatAction() => $_has(30);
  @$pb.TagNumber(37)
  void clearPnForLidChatAction() => $_clearField(37);
  @$pb.TagNumber(37)
  PnForLidChatAction ensurePnForLidChatAction() => $_ensure(30);

  @$pb.TagNumber(38)
  MarketingMessageAction get marketingMessageAction => $_getN(31);
  @$pb.TagNumber(38)
  set marketingMessageAction(MarketingMessageAction value) =>
      $_setField(38, value);
  @$pb.TagNumber(38)
  $core.bool hasMarketingMessageAction() => $_has(31);
  @$pb.TagNumber(38)
  void clearMarketingMessageAction() => $_clearField(38);
  @$pb.TagNumber(38)
  MarketingMessageAction ensureMarketingMessageAction() => $_ensure(31);

  @$pb.TagNumber(39)
  MarketingMessageBroadcastAction get marketingMessageBroadcastAction =>
      $_getN(32);
  @$pb.TagNumber(39)
  set marketingMessageBroadcastAction(MarketingMessageBroadcastAction value) =>
      $_setField(39, value);
  @$pb.TagNumber(39)
  $core.bool hasMarketingMessageBroadcastAction() => $_has(32);
  @$pb.TagNumber(39)
  void clearMarketingMessageBroadcastAction() => $_clearField(39);
  @$pb.TagNumber(39)
  MarketingMessageBroadcastAction ensureMarketingMessageBroadcastAction() =>
      $_ensure(32);

  @$pb.TagNumber(40)
  ExternalWebBetaAction get externalWebBetaAction => $_getN(33);
  @$pb.TagNumber(40)
  set externalWebBetaAction(ExternalWebBetaAction value) =>
      $_setField(40, value);
  @$pb.TagNumber(40)
  $core.bool hasExternalWebBetaAction() => $_has(33);
  @$pb.TagNumber(40)
  void clearExternalWebBetaAction() => $_clearField(40);
  @$pb.TagNumber(40)
  ExternalWebBetaAction ensureExternalWebBetaAction() => $_ensure(33);

  @$pb.TagNumber(41)
  PrivacySettingRelayAllCalls get privacySettingRelayAllCalls => $_getN(34);
  @$pb.TagNumber(41)
  set privacySettingRelayAllCalls(PrivacySettingRelayAllCalls value) =>
      $_setField(41, value);
  @$pb.TagNumber(41)
  $core.bool hasPrivacySettingRelayAllCalls() => $_has(34);
  @$pb.TagNumber(41)
  void clearPrivacySettingRelayAllCalls() => $_clearField(41);
  @$pb.TagNumber(41)
  PrivacySettingRelayAllCalls ensurePrivacySettingRelayAllCalls() =>
      $_ensure(34);

  @$pb.TagNumber(42)
  CallLogAction get callLogAction => $_getN(35);
  @$pb.TagNumber(42)
  set callLogAction(CallLogAction value) => $_setField(42, value);
  @$pb.TagNumber(42)
  $core.bool hasCallLogAction() => $_has(35);
  @$pb.TagNumber(42)
  void clearCallLogAction() => $_clearField(42);
  @$pb.TagNumber(42)
  CallLogAction ensureCallLogAction() => $_ensure(35);

  @$pb.TagNumber(43)
  UGCBot get ugcBot => $_getN(36);
  @$pb.TagNumber(43)
  set ugcBot(UGCBot value) => $_setField(43, value);
  @$pb.TagNumber(43)
  $core.bool hasUgcBot() => $_has(36);
  @$pb.TagNumber(43)
  void clearUgcBot() => $_clearField(43);
  @$pb.TagNumber(43)
  UGCBot ensureUgcBot() => $_ensure(36);

  @$pb.TagNumber(44)
  StatusPrivacyAction get statusPrivacy => $_getN(37);
  @$pb.TagNumber(44)
  set statusPrivacy(StatusPrivacyAction value) => $_setField(44, value);
  @$pb.TagNumber(44)
  $core.bool hasStatusPrivacy() => $_has(37);
  @$pb.TagNumber(44)
  void clearStatusPrivacy() => $_clearField(44);
  @$pb.TagNumber(44)
  StatusPrivacyAction ensureStatusPrivacy() => $_ensure(37);

  @$pb.TagNumber(45)
  BotWelcomeRequestAction get botWelcomeRequestAction => $_getN(38);
  @$pb.TagNumber(45)
  set botWelcomeRequestAction(BotWelcomeRequestAction value) =>
      $_setField(45, value);
  @$pb.TagNumber(45)
  $core.bool hasBotWelcomeRequestAction() => $_has(38);
  @$pb.TagNumber(45)
  void clearBotWelcomeRequestAction() => $_clearField(45);
  @$pb.TagNumber(45)
  BotWelcomeRequestAction ensureBotWelcomeRequestAction() => $_ensure(38);

  @$pb.TagNumber(46)
  DeleteIndividualCallLogAction get deleteIndividualCallLog => $_getN(39);
  @$pb.TagNumber(46)
  set deleteIndividualCallLog(DeleteIndividualCallLogAction value) =>
      $_setField(46, value);
  @$pb.TagNumber(46)
  $core.bool hasDeleteIndividualCallLog() => $_has(39);
  @$pb.TagNumber(46)
  void clearDeleteIndividualCallLog() => $_clearField(46);
  @$pb.TagNumber(46)
  DeleteIndividualCallLogAction ensureDeleteIndividualCallLog() => $_ensure(39);

  @$pb.TagNumber(47)
  LabelReorderingAction get labelReorderingAction => $_getN(40);
  @$pb.TagNumber(47)
  set labelReorderingAction(LabelReorderingAction value) =>
      $_setField(47, value);
  @$pb.TagNumber(47)
  $core.bool hasLabelReorderingAction() => $_has(40);
  @$pb.TagNumber(47)
  void clearLabelReorderingAction() => $_clearField(47);
  @$pb.TagNumber(47)
  LabelReorderingAction ensureLabelReorderingAction() => $_ensure(40);

  @$pb.TagNumber(48)
  PaymentInfoAction get paymentInfoAction => $_getN(41);
  @$pb.TagNumber(48)
  set paymentInfoAction(PaymentInfoAction value) => $_setField(48, value);
  @$pb.TagNumber(48)
  $core.bool hasPaymentInfoAction() => $_has(41);
  @$pb.TagNumber(48)
  void clearPaymentInfoAction() => $_clearField(48);
  @$pb.TagNumber(48)
  PaymentInfoAction ensurePaymentInfoAction() => $_ensure(41);

  @$pb.TagNumber(49)
  CustomPaymentMethodsAction get customPaymentMethodsAction => $_getN(42);
  @$pb.TagNumber(49)
  set customPaymentMethodsAction(CustomPaymentMethodsAction value) =>
      $_setField(49, value);
  @$pb.TagNumber(49)
  $core.bool hasCustomPaymentMethodsAction() => $_has(42);
  @$pb.TagNumber(49)
  void clearCustomPaymentMethodsAction() => $_clearField(49);
  @$pb.TagNumber(49)
  CustomPaymentMethodsAction ensureCustomPaymentMethodsAction() => $_ensure(42);

  @$pb.TagNumber(50)
  LockChatAction get lockChatAction => $_getN(43);
  @$pb.TagNumber(50)
  set lockChatAction(LockChatAction value) => $_setField(50, value);
  @$pb.TagNumber(50)
  $core.bool hasLockChatAction() => $_has(43);
  @$pb.TagNumber(50)
  void clearLockChatAction() => $_clearField(50);
  @$pb.TagNumber(50)
  LockChatAction ensureLockChatAction() => $_ensure(43);

  @$pb.TagNumber(51)
  $0.ChatLockSettings get chatLockSettings => $_getN(44);
  @$pb.TagNumber(51)
  set chatLockSettings($0.ChatLockSettings value) => $_setField(51, value);
  @$pb.TagNumber(51)
  $core.bool hasChatLockSettings() => $_has(44);
  @$pb.TagNumber(51)
  void clearChatLockSettings() => $_clearField(51);
  @$pb.TagNumber(51)
  $0.ChatLockSettings ensureChatLockSettings() => $_ensure(44);

  @$pb.TagNumber(52)
  WamoUserIdentifierAction get wamoUserIdentifierAction => $_getN(45);
  @$pb.TagNumber(52)
  set wamoUserIdentifierAction(WamoUserIdentifierAction value) =>
      $_setField(52, value);
  @$pb.TagNumber(52)
  $core.bool hasWamoUserIdentifierAction() => $_has(45);
  @$pb.TagNumber(52)
  void clearWamoUserIdentifierAction() => $_clearField(52);
  @$pb.TagNumber(52)
  WamoUserIdentifierAction ensureWamoUserIdentifierAction() => $_ensure(45);

  @$pb.TagNumber(53)
  PrivacySettingDisableLinkPreviewsAction
      get privacySettingDisableLinkPreviewsAction => $_getN(46);
  @$pb.TagNumber(53)
  set privacySettingDisableLinkPreviewsAction(
          PrivacySettingDisableLinkPreviewsAction value) =>
      $_setField(53, value);
  @$pb.TagNumber(53)
  $core.bool hasPrivacySettingDisableLinkPreviewsAction() => $_has(46);
  @$pb.TagNumber(53)
  void clearPrivacySettingDisableLinkPreviewsAction() => $_clearField(53);
  @$pb.TagNumber(53)
  PrivacySettingDisableLinkPreviewsAction
      ensurePrivacySettingDisableLinkPreviewsAction() => $_ensure(46);

  @$pb.TagNumber(54)
  $1.DeviceCapabilities get deviceCapabilities => $_getN(47);
  @$pb.TagNumber(54)
  set deviceCapabilities($1.DeviceCapabilities value) => $_setField(54, value);
  @$pb.TagNumber(54)
  $core.bool hasDeviceCapabilities() => $_has(47);
  @$pb.TagNumber(54)
  void clearDeviceCapabilities() => $_clearField(54);
  @$pb.TagNumber(54)
  $1.DeviceCapabilities ensureDeviceCapabilities() => $_ensure(47);

  @$pb.TagNumber(55)
  NoteEditAction get noteEditAction => $_getN(48);
  @$pb.TagNumber(55)
  set noteEditAction(NoteEditAction value) => $_setField(55, value);
  @$pb.TagNumber(55)
  $core.bool hasNoteEditAction() => $_has(48);
  @$pb.TagNumber(55)
  void clearNoteEditAction() => $_clearField(55);
  @$pb.TagNumber(55)
  NoteEditAction ensureNoteEditAction() => $_ensure(48);

  @$pb.TagNumber(56)
  FavoritesAction get favoritesAction => $_getN(49);
  @$pb.TagNumber(56)
  set favoritesAction(FavoritesAction value) => $_setField(56, value);
  @$pb.TagNumber(56)
  $core.bool hasFavoritesAction() => $_has(49);
  @$pb.TagNumber(56)
  void clearFavoritesAction() => $_clearField(56);
  @$pb.TagNumber(56)
  FavoritesAction ensureFavoritesAction() => $_ensure(49);

  @$pb.TagNumber(57)
  MerchantPaymentPartnerAction get merchantPaymentPartnerAction => $_getN(50);
  @$pb.TagNumber(57)
  set merchantPaymentPartnerAction(MerchantPaymentPartnerAction value) =>
      $_setField(57, value);
  @$pb.TagNumber(57)
  $core.bool hasMerchantPaymentPartnerAction() => $_has(50);
  @$pb.TagNumber(57)
  void clearMerchantPaymentPartnerAction() => $_clearField(57);
  @$pb.TagNumber(57)
  MerchantPaymentPartnerAction ensureMerchantPaymentPartnerAction() =>
      $_ensure(50);

  @$pb.TagNumber(58)
  WaffleAccountLinkStateAction get waffleAccountLinkStateAction => $_getN(51);
  @$pb.TagNumber(58)
  set waffleAccountLinkStateAction(WaffleAccountLinkStateAction value) =>
      $_setField(58, value);
  @$pb.TagNumber(58)
  $core.bool hasWaffleAccountLinkStateAction() => $_has(51);
  @$pb.TagNumber(58)
  void clearWaffleAccountLinkStateAction() => $_clearField(58);
  @$pb.TagNumber(58)
  WaffleAccountLinkStateAction ensureWaffleAccountLinkStateAction() =>
      $_ensure(51);

  @$pb.TagNumber(59)
  UsernameChatStartModeAction get usernameChatStartMode => $_getN(52);
  @$pb.TagNumber(59)
  set usernameChatStartMode(UsernameChatStartModeAction value) =>
      $_setField(59, value);
  @$pb.TagNumber(59)
  $core.bool hasUsernameChatStartMode() => $_has(52);
  @$pb.TagNumber(59)
  void clearUsernameChatStartMode() => $_clearField(59);
  @$pb.TagNumber(59)
  UsernameChatStartModeAction ensureUsernameChatStartMode() => $_ensure(52);

  @$pb.TagNumber(60)
  NotificationActivitySettingAction get notificationActivitySettingAction =>
      $_getN(53);
  @$pb.TagNumber(60)
  set notificationActivitySettingAction(
          NotificationActivitySettingAction value) =>
      $_setField(60, value);
  @$pb.TagNumber(60)
  $core.bool hasNotificationActivitySettingAction() => $_has(53);
  @$pb.TagNumber(60)
  void clearNotificationActivitySettingAction() => $_clearField(60);
  @$pb.TagNumber(60)
  NotificationActivitySettingAction ensureNotificationActivitySettingAction() =>
      $_ensure(53);

  @$pb.TagNumber(61)
  LidContactAction get lidContactAction => $_getN(54);
  @$pb.TagNumber(61)
  set lidContactAction(LidContactAction value) => $_setField(61, value);
  @$pb.TagNumber(61)
  $core.bool hasLidContactAction() => $_has(54);
  @$pb.TagNumber(61)
  void clearLidContactAction() => $_clearField(61);
  @$pb.TagNumber(61)
  LidContactAction ensureLidContactAction() => $_ensure(54);

  @$pb.TagNumber(62)
  CtwaPerCustomerDataSharingAction get ctwaPerCustomerDataSharingAction =>
      $_getN(55);
  @$pb.TagNumber(62)
  set ctwaPerCustomerDataSharingAction(
          CtwaPerCustomerDataSharingAction value) =>
      $_setField(62, value);
  @$pb.TagNumber(62)
  $core.bool hasCtwaPerCustomerDataSharingAction() => $_has(55);
  @$pb.TagNumber(62)
  void clearCtwaPerCustomerDataSharingAction() => $_clearField(62);
  @$pb.TagNumber(62)
  CtwaPerCustomerDataSharingAction ensureCtwaPerCustomerDataSharingAction() =>
      $_ensure(55);

  @$pb.TagNumber(63)
  PaymentTosAction get paymentTosAction => $_getN(56);
  @$pb.TagNumber(63)
  set paymentTosAction(PaymentTosAction value) => $_setField(63, value);
  @$pb.TagNumber(63)
  $core.bool hasPaymentTosAction() => $_has(56);
  @$pb.TagNumber(63)
  void clearPaymentTosAction() => $_clearField(63);
  @$pb.TagNumber(63)
  PaymentTosAction ensurePaymentTosAction() => $_ensure(56);

  @$pb.TagNumber(64)
  PrivacySettingChannelsPersonalisedRecommendationAction
      get privacySettingChannelsPersonalisedRecommendationAction => $_getN(57);
  @$pb.TagNumber(64)
  set privacySettingChannelsPersonalisedRecommendationAction(
          PrivacySettingChannelsPersonalisedRecommendationAction value) =>
      $_setField(64, value);
  @$pb.TagNumber(64)
  $core.bool hasPrivacySettingChannelsPersonalisedRecommendationAction() =>
      $_has(57);
  @$pb.TagNumber(64)
  void clearPrivacySettingChannelsPersonalisedRecommendationAction() =>
      $_clearField(64);
  @$pb.TagNumber(64)
  PrivacySettingChannelsPersonalisedRecommendationAction
      ensurePrivacySettingChannelsPersonalisedRecommendationAction() =>
          $_ensure(57);

  @$pb.TagNumber(66)
  DetectedOutcomesStatusAction get detectedOutcomesStatusAction => $_getN(58);
  @$pb.TagNumber(66)
  set detectedOutcomesStatusAction(DetectedOutcomesStatusAction value) =>
      $_setField(66, value);
  @$pb.TagNumber(66)
  $core.bool hasDetectedOutcomesStatusAction() => $_has(58);
  @$pb.TagNumber(66)
  void clearDetectedOutcomesStatusAction() => $_clearField(66);
  @$pb.TagNumber(66)
  DetectedOutcomesStatusAction ensureDetectedOutcomesStatusAction() =>
      $_ensure(58);

  @$pb.TagNumber(68)
  MaibaAIFeaturesControlAction get maibaAiFeaturesControlAction => $_getN(59);
  @$pb.TagNumber(68)
  set maibaAiFeaturesControlAction(MaibaAIFeaturesControlAction value) =>
      $_setField(68, value);
  @$pb.TagNumber(68)
  $core.bool hasMaibaAiFeaturesControlAction() => $_has(59);
  @$pb.TagNumber(68)
  void clearMaibaAiFeaturesControlAction() => $_clearField(68);
  @$pb.TagNumber(68)
  MaibaAIFeaturesControlAction ensureMaibaAiFeaturesControlAction() =>
      $_ensure(59);

  @$pb.TagNumber(69)
  BusinessBroadcastListAction get businessBroadcastListAction => $_getN(60);
  @$pb.TagNumber(69)
  set businessBroadcastListAction(BusinessBroadcastListAction value) =>
      $_setField(69, value);
  @$pb.TagNumber(69)
  $core.bool hasBusinessBroadcastListAction() => $_has(60);
  @$pb.TagNumber(69)
  void clearBusinessBroadcastListAction() => $_clearField(69);
  @$pb.TagNumber(69)
  BusinessBroadcastListAction ensureBusinessBroadcastListAction() =>
      $_ensure(60);

  @$pb.TagNumber(70)
  MusicUserIdAction get musicUserIDAction => $_getN(61);
  @$pb.TagNumber(70)
  set musicUserIDAction(MusicUserIdAction value) => $_setField(70, value);
  @$pb.TagNumber(70)
  $core.bool hasMusicUserIDAction() => $_has(61);
  @$pb.TagNumber(70)
  void clearMusicUserIDAction() => $_clearField(70);
  @$pb.TagNumber(70)
  MusicUserIdAction ensureMusicUserIDAction() => $_ensure(61);

  @$pb.TagNumber(71)
  StatusPostOptInNotificationPreferencesAction
      get statusPostOptInNotificationPreferencesAction => $_getN(62);
  @$pb.TagNumber(71)
  set statusPostOptInNotificationPreferencesAction(
          StatusPostOptInNotificationPreferencesAction value) =>
      $_setField(71, value);
  @$pb.TagNumber(71)
  $core.bool hasStatusPostOptInNotificationPreferencesAction() => $_has(62);
  @$pb.TagNumber(71)
  void clearStatusPostOptInNotificationPreferencesAction() => $_clearField(71);
  @$pb.TagNumber(71)
  StatusPostOptInNotificationPreferencesAction
      ensureStatusPostOptInNotificationPreferencesAction() => $_ensure(62);

  @$pb.TagNumber(72)
  AvatarUpdatedAction get avatarUpdatedAction => $_getN(63);
  @$pb.TagNumber(72)
  set avatarUpdatedAction(AvatarUpdatedAction value) => $_setField(72, value);
  @$pb.TagNumber(72)
  $core.bool hasAvatarUpdatedAction() => $_has(63);
  @$pb.TagNumber(72)
  void clearAvatarUpdatedAction() => $_clearField(72);
  @$pb.TagNumber(72)
  AvatarUpdatedAction ensureAvatarUpdatedAction() => $_ensure(63);

  @$pb.TagNumber(74)
  PrivateProcessingSettingAction get privateProcessingSettingAction =>
      $_getN(64);
  @$pb.TagNumber(74)
  set privateProcessingSettingAction(PrivateProcessingSettingAction value) =>
      $_setField(74, value);
  @$pb.TagNumber(74)
  $core.bool hasPrivateProcessingSettingAction() => $_has(64);
  @$pb.TagNumber(74)
  void clearPrivateProcessingSettingAction() => $_clearField(74);
  @$pb.TagNumber(74)
  PrivateProcessingSettingAction ensurePrivateProcessingSettingAction() =>
      $_ensure(64);

  @$pb.TagNumber(75)
  NewsletterSavedInterestsAction get newsletterSavedInterestsAction =>
      $_getN(65);
  @$pb.TagNumber(75)
  set newsletterSavedInterestsAction(NewsletterSavedInterestsAction value) =>
      $_setField(75, value);
  @$pb.TagNumber(75)
  $core.bool hasNewsletterSavedInterestsAction() => $_has(65);
  @$pb.TagNumber(75)
  void clearNewsletterSavedInterestsAction() => $_clearField(75);
  @$pb.TagNumber(75)
  NewsletterSavedInterestsAction ensureNewsletterSavedInterestsAction() =>
      $_ensure(65);

  @$pb.TagNumber(76)
  AiThreadRenameAction get aiThreadRenameAction => $_getN(66);
  @$pb.TagNumber(76)
  set aiThreadRenameAction(AiThreadRenameAction value) => $_setField(76, value);
  @$pb.TagNumber(76)
  $core.bool hasAiThreadRenameAction() => $_has(66);
  @$pb.TagNumber(76)
  void clearAiThreadRenameAction() => $_clearField(76);
  @$pb.TagNumber(76)
  AiThreadRenameAction ensureAiThreadRenameAction() => $_ensure(66);

  @$pb.TagNumber(77)
  InteractiveMessageAction get interactiveMessageAction => $_getN(67);
  @$pb.TagNumber(77)
  set interactiveMessageAction(InteractiveMessageAction value) =>
      $_setField(77, value);
  @$pb.TagNumber(77)
  $core.bool hasInteractiveMessageAction() => $_has(67);
  @$pb.TagNumber(77)
  void clearInteractiveMessageAction() => $_clearField(77);
  @$pb.TagNumber(77)
  InteractiveMessageAction ensureInteractiveMessageAction() => $_ensure(67);

  @$pb.TagNumber(78)
  SettingsSyncAction get settingsSyncAction => $_getN(68);
  @$pb.TagNumber(78)
  set settingsSyncAction(SettingsSyncAction value) => $_setField(78, value);
  @$pb.TagNumber(78)
  $core.bool hasSettingsSyncAction() => $_has(68);
  @$pb.TagNumber(78)
  void clearSettingsSyncAction() => $_clearField(78);
  @$pb.TagNumber(78)
  SettingsSyncAction ensureSettingsSyncAction() => $_ensure(68);

  @$pb.TagNumber(79)
  OutContactAction get outContactAction => $_getN(69);
  @$pb.TagNumber(79)
  set outContactAction(OutContactAction value) => $_setField(79, value);
  @$pb.TagNumber(79)
  $core.bool hasOutContactAction() => $_has(69);
  @$pb.TagNumber(79)
  void clearOutContactAction() => $_clearField(79);
  @$pb.TagNumber(79)
  OutContactAction ensureOutContactAction() => $_ensure(69);

  @$pb.TagNumber(80)
  NctSaltSyncAction get nctSaltSyncAction => $_getN(70);
  @$pb.TagNumber(80)
  set nctSaltSyncAction(NctSaltSyncAction value) => $_setField(80, value);
  @$pb.TagNumber(80)
  $core.bool hasNctSaltSyncAction() => $_has(70);
  @$pb.TagNumber(80)
  void clearNctSaltSyncAction() => $_clearField(80);
  @$pb.TagNumber(80)
  NctSaltSyncAction ensureNctSaltSyncAction() => $_ensure(70);

  @$pb.TagNumber(81)
  BusinessBroadcastCampaignAction get businessBroadcastCampaignAction =>
      $_getN(71);
  @$pb.TagNumber(81)
  set businessBroadcastCampaignAction(BusinessBroadcastCampaignAction value) =>
      $_setField(81, value);
  @$pb.TagNumber(81)
  $core.bool hasBusinessBroadcastCampaignAction() => $_has(71);
  @$pb.TagNumber(81)
  void clearBusinessBroadcastCampaignAction() => $_clearField(81);
  @$pb.TagNumber(81)
  BusinessBroadcastCampaignAction ensureBusinessBroadcastCampaignAction() =>
      $_ensure(71);

  @$pb.TagNumber(82)
  BusinessBroadcastInsightsAction get businessBroadcastInsightsAction =>
      $_getN(72);
  @$pb.TagNumber(82)
  set businessBroadcastInsightsAction(BusinessBroadcastInsightsAction value) =>
      $_setField(82, value);
  @$pb.TagNumber(82)
  $core.bool hasBusinessBroadcastInsightsAction() => $_has(72);
  @$pb.TagNumber(82)
  void clearBusinessBroadcastInsightsAction() => $_clearField(82);
  @$pb.TagNumber(82)
  BusinessBroadcastInsightsAction ensureBusinessBroadcastInsightsAction() =>
      $_ensure(72);

  @$pb.TagNumber(83)
  CustomerDataAction get customerDataAction => $_getN(73);
  @$pb.TagNumber(83)
  set customerDataAction(CustomerDataAction value) => $_setField(83, value);
  @$pb.TagNumber(83)
  $core.bool hasCustomerDataAction() => $_has(73);
  @$pb.TagNumber(83)
  void clearCustomerDataAction() => $_clearField(83);
  @$pb.TagNumber(83)
  CustomerDataAction ensureCustomerDataAction() => $_ensure(73);

  @$pb.TagNumber(84)
  SubscriptionsSyncV2Action get subscriptionsSyncV2Action => $_getN(74);
  @$pb.TagNumber(84)
  set subscriptionsSyncV2Action(SubscriptionsSyncV2Action value) =>
      $_setField(84, value);
  @$pb.TagNumber(84)
  $core.bool hasSubscriptionsSyncV2Action() => $_has(74);
  @$pb.TagNumber(84)
  void clearSubscriptionsSyncV2Action() => $_clearField(84);
  @$pb.TagNumber(84)
  SubscriptionsSyncV2Action ensureSubscriptionsSyncV2Action() => $_ensure(74);

  @$pb.TagNumber(85)
  ThreadPinAction get threadPinAction => $_getN(75);
  @$pb.TagNumber(85)
  set threadPinAction(ThreadPinAction value) => $_setField(85, value);
  @$pb.TagNumber(85)
  $core.bool hasThreadPinAction() => $_has(75);
  @$pb.TagNumber(85)
  void clearThreadPinAction() => $_clearField(85);
  @$pb.TagNumber(85)
  ThreadPinAction ensureThreadPinAction() => $_ensure(75);

  @$pb.TagNumber(86)
  AutoOrganizeBusinessChatSetting get autoOrganizeBusinessChatSetting =>
      $_getN(76);
  @$pb.TagNumber(86)
  set autoOrganizeBusinessChatSetting(AutoOrganizeBusinessChatSetting value) =>
      $_setField(86, value);
  @$pb.TagNumber(86)
  $core.bool hasAutoOrganizeBusinessChatSetting() => $_has(76);
  @$pb.TagNumber(86)
  void clearAutoOrganizeBusinessChatSetting() => $_clearField(86);
  @$pb.TagNumber(86)
  AutoOrganizeBusinessChatSetting ensureAutoOrganizeBusinessChatSetting() =>
      $_ensure(76);

  @$pb.TagNumber(87)
  BizAISettingsNudgeAction get bizAiSettingsNudgeAction => $_getN(77);
  @$pb.TagNumber(87)
  set bizAiSettingsNudgeAction(BizAISettingsNudgeAction value) =>
      $_setField(87, value);
  @$pb.TagNumber(87)
  $core.bool hasBizAiSettingsNudgeAction() => $_has(77);
  @$pb.TagNumber(87)
  void clearBizAiSettingsNudgeAction() => $_clearField(87);
  @$pb.TagNumber(87)
  BizAISettingsNudgeAction ensureBizAiSettingsNudgeAction() => $_ensure(77);

  @$pb.TagNumber(88)
  CoexV2VersionAction get coexV2VersionAction => $_getN(78);
  @$pb.TagNumber(88)
  set coexV2VersionAction(CoexV2VersionAction value) => $_setField(88, value);
  @$pb.TagNumber(88)
  $core.bool hasCoexV2VersionAction() => $_has(78);
  @$pb.TagNumber(88)
  void clearCoexV2VersionAction() => $_clearField(88);
  @$pb.TagNumber(88)
  CoexV2VersionAction ensureCoexV2VersionAction() => $_ensure(78);

  @$pb.TagNumber(89)
  WASARootSecretAction get wasaRootSecretAction => $_getN(79);
  @$pb.TagNumber(89)
  set wasaRootSecretAction(WASARootSecretAction value) => $_setField(89, value);
  @$pb.TagNumber(89)
  $core.bool hasWasaRootSecretAction() => $_has(79);
  @$pb.TagNumber(89)
  void clearWasaRootSecretAction() => $_clearField(89);
  @$pb.TagNumber(89)
  WASARootSecretAction ensureWasaRootSecretAction() => $_ensure(79);

  @$pb.TagNumber(90)
  BubbleLockMessageAction get bubbleLockMessageAction => $_getN(80);
  @$pb.TagNumber(90)
  set bubbleLockMessageAction(BubbleLockMessageAction value) =>
      $_setField(90, value);
  @$pb.TagNumber(90)
  $core.bool hasBubbleLockMessageAction() => $_has(80);
  @$pb.TagNumber(90)
  void clearBubbleLockMessageAction() => $_clearField(90);
  @$pb.TagNumber(90)
  BubbleLockMessageAction ensureBubbleLockMessageAction() => $_ensure(80);

  @$pb.TagNumber(91)
  LabelSublistAction get labelSublistAction => $_getN(81);
  @$pb.TagNumber(91)
  set labelSublistAction(LabelSublistAction value) => $_setField(91, value);
  @$pb.TagNumber(91)
  $core.bool hasLabelSublistAction() => $_has(81);
  @$pb.TagNumber(91)
  void clearLabelSublistAction() => $_clearField(91);
  @$pb.TagNumber(91)
  LabelSublistAction ensureLabelSublistAction() => $_ensure(81);

  @$pb.TagNumber(92)
  $1.DeviceCapabilities get deviceCapabilitiesV2 => $_getN(82);
  @$pb.TagNumber(92)
  set deviceCapabilitiesV2($1.DeviceCapabilities value) =>
      $_setField(92, value);
  @$pb.TagNumber(92)
  $core.bool hasDeviceCapabilitiesV2() => $_has(82);
  @$pb.TagNumber(92)
  void clearDeviceCapabilitiesV2() => $_clearField(92);
  @$pb.TagNumber(92)
  $1.DeviceCapabilities ensureDeviceCapabilitiesV2() => $_ensure(82);

  @$pb.TagNumber(93)
  CtwaMessageReceivedAction get ctwaMessageReceivedAction => $_getN(83);
  @$pb.TagNumber(93)
  set ctwaMessageReceivedAction(CtwaMessageReceivedAction value) =>
      $_setField(93, value);
  @$pb.TagNumber(93)
  $core.bool hasCtwaMessageReceivedAction() => $_has(83);
  @$pb.TagNumber(93)
  void clearCtwaMessageReceivedAction() => $_clearField(93);
  @$pb.TagNumber(93)
  CtwaMessageReceivedAction ensureCtwaMessageReceivedAction() => $_ensure(83);

  @$pb.TagNumber(94)
  SharedDeviceAllowlistAction get sharedDeviceAllowlistAction => $_getN(84);
  @$pb.TagNumber(94)
  set sharedDeviceAllowlistAction(SharedDeviceAllowlistAction value) =>
      $_setField(94, value);
  @$pb.TagNumber(94)
  $core.bool hasSharedDeviceAllowlistAction() => $_has(84);
  @$pb.TagNumber(94)
  void clearSharedDeviceAllowlistAction() => $_clearField(94);
  @$pb.TagNumber(94)
  SharedDeviceAllowlistAction ensureSharedDeviceAllowlistAction() =>
      $_ensure(84);

  @$pb.TagNumber(95)
  ContactManagerMetadataAction get contactManagerMetadataAction => $_getN(85);
  @$pb.TagNumber(95)
  set contactManagerMetadataAction(ContactManagerMetadataAction value) =>
      $_setField(95, value);
  @$pb.TagNumber(95)
  $core.bool hasContactManagerMetadataAction() => $_has(85);
  @$pb.TagNumber(95)
  void clearContactManagerMetadataAction() => $_clearField(95);
  @$pb.TagNumber(95)
  ContactManagerMetadataAction ensureContactManagerMetadataAction() =>
      $_ensure(85);

  @$pb.TagNumber(96)
  BusinessFolderActivationAction get businessFolderActivationAction =>
      $_getN(86);
  @$pb.TagNumber(96)
  set businessFolderActivationAction(BusinessFolderActivationAction value) =>
      $_setField(96, value);
  @$pb.TagNumber(96)
  $core.bool hasBusinessFolderActivationAction() => $_has(86);
  @$pb.TagNumber(96)
  void clearBusinessFolderActivationAction() => $_clearField(96);
  @$pb.TagNumber(96)
  BusinessFolderActivationAction ensureBusinessFolderActivationAction() =>
      $_ensure(86);

  @$pb.TagNumber(97)
  GroupHistoryToggleAction get groupHistoryToggleAction => $_getN(87);
  @$pb.TagNumber(97)
  set groupHistoryToggleAction(GroupHistoryToggleAction value) =>
      $_setField(97, value);
  @$pb.TagNumber(97)
  $core.bool hasGroupHistoryToggleAction() => $_has(87);
  @$pb.TagNumber(97)
  void clearGroupHistoryToggleAction() => $_clearField(97);
  @$pb.TagNumber(97)
  GroupHistoryToggleAction ensureGroupHistoryToggleAction() => $_ensure(87);

  @$pb.TagNumber(98)
  BBProPendingCustomerBaseAction get bbProPendingCustomerBaseAction =>
      $_getN(88);
  @$pb.TagNumber(98)
  set bbProPendingCustomerBaseAction(BBProPendingCustomerBaseAction value) =>
      $_setField(98, value);
  @$pb.TagNumber(98)
  $core.bool hasBbProPendingCustomerBaseAction() => $_has(88);
  @$pb.TagNumber(98)
  void clearBbProPendingCustomerBaseAction() => $_clearField(98);
  @$pb.TagNumber(98)
  BBProPendingCustomerBaseAction ensureBbProPendingCustomerBaseAction() =>
      $_ensure(88);

  @$pb.TagNumber(99)
  CommunityNestingStateAction get communityNestingStateAction => $_getN(89);
  @$pb.TagNumber(99)
  set communityNestingStateAction(CommunityNestingStateAction value) =>
      $_setField(99, value);
  @$pb.TagNumber(99)
  $core.bool hasCommunityNestingStateAction() => $_has(89);
  @$pb.TagNumber(99)
  void clearCommunityNestingStateAction() => $_clearField(99);
  @$pb.TagNumber(99)
  CommunityNestingStateAction ensureCommunityNestingStateAction() =>
      $_ensure(89);

  @$pb.TagNumber(100)
  SharedDeviceSecretAction get sharedDeviceSecretAction => $_getN(90);
  @$pb.TagNumber(100)
  set sharedDeviceSecretAction(SharedDeviceSecretAction value) =>
      $_setField(100, value);
  @$pb.TagNumber(100)
  $core.bool hasSharedDeviceSecretAction() => $_has(90);
  @$pb.TagNumber(100)
  void clearSharedDeviceSecretAction() => $_clearField(100);
  @$pb.TagNumber(100)
  SharedDeviceSecretAction ensureSharedDeviceSecretAction() => $_ensure(90);

  @$pb.TagNumber(101)
  HatchCVMSecretAction get hatchCvmSecretAction => $_getN(91);
  @$pb.TagNumber(101)
  set hatchCvmSecretAction(HatchCVMSecretAction value) =>
      $_setField(101, value);
  @$pb.TagNumber(101)
  $core.bool hasHatchCvmSecretAction() => $_has(91);
  @$pb.TagNumber(101)
  void clearHatchCvmSecretAction() => $_clearField(101);
  @$pb.TagNumber(101)
  HatchCVMSecretAction ensureHatchCvmSecretAction() => $_ensure(91);

  @$pb.TagNumber(102)
  BusinessFolderChatPreferenceAction get businessFolderChatPreferenceAction =>
      $_getN(92);
  @$pb.TagNumber(102)
  set businessFolderChatPreferenceAction(
          BusinessFolderChatPreferenceAction value) =>
      $_setField(102, value);
  @$pb.TagNumber(102)
  $core.bool hasBusinessFolderChatPreferenceAction() => $_has(92);
  @$pb.TagNumber(102)
  void clearBusinessFolderChatPreferenceAction() => $_clearField(102);
  @$pb.TagNumber(102)
  BusinessFolderChatPreferenceAction
      ensureBusinessFolderChatPreferenceAction() => $_ensure(92);

  @$pb.TagNumber(103)
  TeeClusterAssignmentAction get teeClusterAssignmentAction => $_getN(93);
  @$pb.TagNumber(103)
  set teeClusterAssignmentAction(TeeClusterAssignmentAction value) =>
      $_setField(103, value);
  @$pb.TagNumber(103)
  $core.bool hasTeeClusterAssignmentAction() => $_has(93);
  @$pb.TagNumber(103)
  void clearTeeClusterAssignmentAction() => $_clearField(103);
  @$pb.TagNumber(103)
  TeeClusterAssignmentAction ensureTeeClusterAssignmentAction() => $_ensure(93);

  @$pb.TagNumber(104)
  ChannelsFolderChatPreferenceAction get channelsFolderChatPreferenceAction =>
      $_getN(94);
  @$pb.TagNumber(104)
  set channelsFolderChatPreferenceAction(
          ChannelsFolderChatPreferenceAction value) =>
      $_setField(104, value);
  @$pb.TagNumber(104)
  $core.bool hasChannelsFolderChatPreferenceAction() => $_has(94);
  @$pb.TagNumber(104)
  void clearChannelsFolderChatPreferenceAction() => $_clearField(104);
  @$pb.TagNumber(104)
  ChannelsFolderChatPreferenceAction
      ensureChannelsFolderChatPreferenceAction() => $_ensure(94);

  @$pb.TagNumber(105)
  LabelScheduleAction get labelScheduleAction => $_getN(95);
  @$pb.TagNumber(105)
  set labelScheduleAction(LabelScheduleAction value) => $_setField(105, value);
  @$pb.TagNumber(105)
  $core.bool hasLabelScheduleAction() => $_has(95);
  @$pb.TagNumber(105)
  void clearLabelScheduleAction() => $_clearField(105);
  @$pb.TagNumber(105)
  LabelScheduleAction ensureLabelScheduleAction() => $_ensure(95);
}

class BBProPendingCustomerBaseAction extends $pb.GeneratedMessage {
  factory BBProPendingCustomerBaseAction({
    $core.bool? pending,
  }) {
    final result = BBProPendingCustomerBaseAction._();
    if (pending != null) result.pending = pending;
    return result;
  }

  BBProPendingCustomerBaseAction._();

  factory BBProPendingCustomerBaseAction.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BBProPendingCustomerBaseAction()..mergeFromBuffer(data, registry);
  factory BBProPendingCustomerBaseAction.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BBProPendingCustomerBaseAction()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'BBProPendingCustomerBaseAction',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufSyncAction'),
      createEmptyInstance: BBProPendingCustomerBaseAction.$_createMessage)
    ..aOB(1, _omitFieldNames ? '' : 'pending')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BBProPendingCustomerBaseAction clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BBProPendingCustomerBaseAction copyWith(
          void Function(BBProPendingCustomerBaseAction) updates) =>
      super.copyWith(
              (message) => updates(message as BBProPendingCustomerBaseAction))
          as BBProPendingCustomerBaseAction;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use BBProPendingCustomerBaseAction() / BBProPendingCustomerBaseAction.new instead')
  static BBProPendingCustomerBaseAction create() =>
      BBProPendingCustomerBaseAction._();
  static $pb.GeneratedMessage $_createMessage() =>
      BBProPendingCustomerBaseAction._();
  @$core.override
  BBProPendingCustomerBaseAction createEmptyInstance() =>
      BBProPendingCustomerBaseAction._();
  @$core.pragma('dart2js:noInline')
  static BBProPendingCustomerBaseAction getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<BBProPendingCustomerBaseAction>(
          BBProPendingCustomerBaseAction.$_createMessage);
  static BBProPendingCustomerBaseAction? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get pending => $_getBF(0);
  @$pb.TagNumber(1)
  set pending($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasPending() => $_has(0);
  @$pb.TagNumber(1)
  void clearPending() => $_clearField(1);
}

class TeeClusterAssignmentAction extends $pb.GeneratedMessage {
  factory TeeClusterAssignmentAction({
    $core.List<$core.int>? clusterID,
    $core.List<$core.int>? membershipPublicKey,
    $core.String? tier,
  }) {
    final result = TeeClusterAssignmentAction._();
    if (clusterID != null) result.clusterID = clusterID;
    if (membershipPublicKey != null)
      result.membershipPublicKey = membershipPublicKey;
    if (tier != null) result.tier = tier;
    return result;
  }

  TeeClusterAssignmentAction._();

  factory TeeClusterAssignmentAction.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      TeeClusterAssignmentAction()..mergeFromBuffer(data, registry);
  factory TeeClusterAssignmentAction.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      TeeClusterAssignmentAction()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'TeeClusterAssignmentAction',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufSyncAction'),
      createEmptyInstance: TeeClusterAssignmentAction.$_createMessage)
    ..a<$core.List<$core.int>>(
        1, _omitFieldNames ? '' : 'clusterID', $pb.PbFieldType.OY,
        protoName: 'clusterID')
    ..a<$core.List<$core.int>>(
        2, _omitFieldNames ? '' : 'membershipPublicKey', $pb.PbFieldType.OY,
        protoName: 'membershipPublicKey')
    ..aOS(3, _omitFieldNames ? '' : 'tier')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TeeClusterAssignmentAction clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TeeClusterAssignmentAction copyWith(
          void Function(TeeClusterAssignmentAction) updates) =>
      super.copyWith(
              (message) => updates(message as TeeClusterAssignmentAction))
          as TeeClusterAssignmentAction;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use TeeClusterAssignmentAction() / TeeClusterAssignmentAction.new instead')
  static TeeClusterAssignmentAction create() => TeeClusterAssignmentAction._();
  static $pb.GeneratedMessage $_createMessage() =>
      TeeClusterAssignmentAction._();
  @$core.override
  TeeClusterAssignmentAction createEmptyInstance() =>
      TeeClusterAssignmentAction._();
  @$core.pragma('dart2js:noInline')
  static TeeClusterAssignmentAction getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<TeeClusterAssignmentAction>(
          TeeClusterAssignmentAction.$_createMessage);
  static TeeClusterAssignmentAction? _defaultInstance;

  @$pb.TagNumber(1)
  $core.List<$core.int> get clusterID => $_getN(0);
  @$pb.TagNumber(1)
  set clusterID($core.List<$core.int> value) => $_setBytes(0, value);
  @$pb.TagNumber(1)
  $core.bool hasClusterID() => $_has(0);
  @$pb.TagNumber(1)
  void clearClusterID() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.List<$core.int> get membershipPublicKey => $_getN(1);
  @$pb.TagNumber(2)
  set membershipPublicKey($core.List<$core.int> value) => $_setBytes(1, value);
  @$pb.TagNumber(2)
  $core.bool hasMembershipPublicKey() => $_has(1);
  @$pb.TagNumber(2)
  void clearMembershipPublicKey() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get tier => $_getSZ(2);
  @$pb.TagNumber(3)
  set tier($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasTier() => $_has(2);
  @$pb.TagNumber(3)
  void clearTier() => $_clearField(3);
}

class BusinessFolderActivationAction extends $pb.GeneratedMessage {
  factory BusinessFolderActivationAction({
    $core.bool? activated,
  }) {
    final result = BusinessFolderActivationAction._();
    if (activated != null) result.activated = activated;
    return result;
  }

  BusinessFolderActivationAction._();

  factory BusinessFolderActivationAction.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BusinessFolderActivationAction()..mergeFromBuffer(data, registry);
  factory BusinessFolderActivationAction.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BusinessFolderActivationAction()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'BusinessFolderActivationAction',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufSyncAction'),
      createEmptyInstance: BusinessFolderActivationAction.$_createMessage)
    ..aOB(1, _omitFieldNames ? '' : 'activated')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BusinessFolderActivationAction clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BusinessFolderActivationAction copyWith(
          void Function(BusinessFolderActivationAction) updates) =>
      super.copyWith(
              (message) => updates(message as BusinessFolderActivationAction))
          as BusinessFolderActivationAction;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use BusinessFolderActivationAction() / BusinessFolderActivationAction.new instead')
  static BusinessFolderActivationAction create() =>
      BusinessFolderActivationAction._();
  static $pb.GeneratedMessage $_createMessage() =>
      BusinessFolderActivationAction._();
  @$core.override
  BusinessFolderActivationAction createEmptyInstance() =>
      BusinessFolderActivationAction._();
  @$core.pragma('dart2js:noInline')
  static BusinessFolderActivationAction getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<BusinessFolderActivationAction>(
          BusinessFolderActivationAction.$_createMessage);
  static BusinessFolderActivationAction? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get activated => $_getBF(0);
  @$pb.TagNumber(1)
  set activated($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasActivated() => $_has(0);
  @$pb.TagNumber(1)
  void clearActivated() => $_clearField(1);
}

class CtwaMessageReceivedAction extends $pb.GeneratedMessage {
  factory CtwaMessageReceivedAction({
    $core.bool? isCtwaMessageReceived,
  }) {
    final result = CtwaMessageReceivedAction._();
    if (isCtwaMessageReceived != null)
      result.isCtwaMessageReceived = isCtwaMessageReceived;
    return result;
  }

  CtwaMessageReceivedAction._();

  factory CtwaMessageReceivedAction.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CtwaMessageReceivedAction()..mergeFromBuffer(data, registry);
  factory CtwaMessageReceivedAction.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CtwaMessageReceivedAction()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CtwaMessageReceivedAction',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufSyncAction'),
      createEmptyInstance: CtwaMessageReceivedAction.$_createMessage)
    ..aOB(1, _omitFieldNames ? '' : 'isCtwaMessageReceived',
        protoName: 'isCtwaMessageReceived')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CtwaMessageReceivedAction clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CtwaMessageReceivedAction copyWith(
          void Function(CtwaMessageReceivedAction) updates) =>
      super.copyWith((message) => updates(message as CtwaMessageReceivedAction))
          as CtwaMessageReceivedAction;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use CtwaMessageReceivedAction() / CtwaMessageReceivedAction.new instead')
  static CtwaMessageReceivedAction create() => CtwaMessageReceivedAction._();
  static $pb.GeneratedMessage $_createMessage() =>
      CtwaMessageReceivedAction._();
  @$core.override
  CtwaMessageReceivedAction createEmptyInstance() =>
      CtwaMessageReceivedAction._();
  @$core.pragma('dart2js:noInline')
  static CtwaMessageReceivedAction getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<CtwaMessageReceivedAction>(
          CtwaMessageReceivedAction.$_createMessage);
  static CtwaMessageReceivedAction? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get isCtwaMessageReceived => $_getBF(0);
  @$pb.TagNumber(1)
  set isCtwaMessageReceived($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasIsCtwaMessageReceived() => $_has(0);
  @$pb.TagNumber(1)
  void clearIsCtwaMessageReceived() => $_clearField(1);
}

class HatchCVMSecretAction extends $pb.GeneratedMessage {
  factory HatchCVMSecretAction({
    $core.List<$core.int>? secret,
    $fixnum.Int64? generation,
  }) {
    final result = HatchCVMSecretAction._();
    if (secret != null) result.secret = secret;
    if (generation != null) result.generation = generation;
    return result;
  }

  HatchCVMSecretAction._();

  factory HatchCVMSecretAction.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      HatchCVMSecretAction()..mergeFromBuffer(data, registry);
  factory HatchCVMSecretAction.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      HatchCVMSecretAction()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'HatchCVMSecretAction',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufSyncAction'),
      createEmptyInstance: HatchCVMSecretAction.$_createMessage)
    ..a<$core.List<$core.int>>(
        1, _omitFieldNames ? '' : 'secret', $pb.PbFieldType.OY)
    ..aInt64(2, _omitFieldNames ? '' : 'generation')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  HatchCVMSecretAction clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  HatchCVMSecretAction copyWith(void Function(HatchCVMSecretAction) updates) =>
      super.copyWith((message) => updates(message as HatchCVMSecretAction))
          as HatchCVMSecretAction;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use HatchCVMSecretAction() / HatchCVMSecretAction.new instead')
  static HatchCVMSecretAction create() => HatchCVMSecretAction._();
  static $pb.GeneratedMessage $_createMessage() => HatchCVMSecretAction._();
  @$core.override
  HatchCVMSecretAction createEmptyInstance() => HatchCVMSecretAction._();
  @$core.pragma('dart2js:noInline')
  static HatchCVMSecretAction getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<HatchCVMSecretAction>(
          HatchCVMSecretAction.$_createMessage);
  static HatchCVMSecretAction? _defaultInstance;

  @$pb.TagNumber(1)
  $core.List<$core.int> get secret => $_getN(0);
  @$pb.TagNumber(1)
  set secret($core.List<$core.int> value) => $_setBytes(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSecret() => $_has(0);
  @$pb.TagNumber(1)
  void clearSecret() => $_clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get generation => $_getI64(1);
  @$pb.TagNumber(2)
  set generation($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasGeneration() => $_has(1);
  @$pb.TagNumber(2)
  void clearGeneration() => $_clearField(2);
}

class CoexV2VersionAction extends $pb.GeneratedMessage {
  factory CoexV2VersionAction({
    $fixnum.Int64? version,
  }) {
    final result = CoexV2VersionAction._();
    if (version != null) result.version = version;
    return result;
  }

  CoexV2VersionAction._();

  factory CoexV2VersionAction.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CoexV2VersionAction()..mergeFromBuffer(data, registry);
  factory CoexV2VersionAction.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CoexV2VersionAction()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CoexV2VersionAction',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufSyncAction'),
      createEmptyInstance: CoexV2VersionAction.$_createMessage)
    ..a<$fixnum.Int64>(1, _omitFieldNames ? '' : 'version', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CoexV2VersionAction clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CoexV2VersionAction copyWith(void Function(CoexV2VersionAction) updates) =>
      super.copyWith((message) => updates(message as CoexV2VersionAction))
          as CoexV2VersionAction;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core
      .Deprecated('Use CoexV2VersionAction() / CoexV2VersionAction.new instead')
  static CoexV2VersionAction create() => CoexV2VersionAction._();
  static $pb.GeneratedMessage $_createMessage() => CoexV2VersionAction._();
  @$core.override
  CoexV2VersionAction createEmptyInstance() => CoexV2VersionAction._();
  @$core.pragma('dart2js:noInline')
  static CoexV2VersionAction getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<CoexV2VersionAction>(
          CoexV2VersionAction.$_createMessage);
  static CoexV2VersionAction? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get version => $_getI64(0);
  @$pb.TagNumber(1)
  set version($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasVersion() => $_has(0);
  @$pb.TagNumber(1)
  void clearVersion() => $_clearField(1);
}

class SubscriptionsSyncV2Action_PaidFeature extends $pb.GeneratedMessage {
  factory SubscriptionsSyncV2Action_PaidFeature({
    $core.String? name,
    $core.bool? enabled,
    $core.int? limit,
    $fixnum.Int64? expirationTime,
  }) {
    final result = SubscriptionsSyncV2Action_PaidFeature._();
    if (name != null) result.name = name;
    if (enabled != null) result.enabled = enabled;
    if (limit != null) result.limit = limit;
    if (expirationTime != null) result.expirationTime = expirationTime;
    return result;
  }

  SubscriptionsSyncV2Action_PaidFeature._();

  factory SubscriptionsSyncV2Action_PaidFeature.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SubscriptionsSyncV2Action_PaidFeature()..mergeFromBuffer(data, registry);
  factory SubscriptionsSyncV2Action_PaidFeature.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SubscriptionsSyncV2Action_PaidFeature()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SubscriptionsSyncV2Action.PaidFeature',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufSyncAction'),
      createEmptyInstance:
          SubscriptionsSyncV2Action_PaidFeature.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'name')
    ..aOB(2, _omitFieldNames ? '' : 'enabled')
    ..aI(3, _omitFieldNames ? '' : 'limit')
    ..aInt64(4, _omitFieldNames ? '' : 'expirationTime',
        protoName: 'expirationTime')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SubscriptionsSyncV2Action_PaidFeature clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SubscriptionsSyncV2Action_PaidFeature copyWith(
          void Function(SubscriptionsSyncV2Action_PaidFeature) updates) =>
      super.copyWith((message) =>
              updates(message as SubscriptionsSyncV2Action_PaidFeature))
          as SubscriptionsSyncV2Action_PaidFeature;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use SubscriptionsSyncV2Action_PaidFeature() / SubscriptionsSyncV2Action_PaidFeature.new instead')
  static SubscriptionsSyncV2Action_PaidFeature create() =>
      SubscriptionsSyncV2Action_PaidFeature._();
  static $pb.GeneratedMessage $_createMessage() =>
      SubscriptionsSyncV2Action_PaidFeature._();
  @$core.override
  SubscriptionsSyncV2Action_PaidFeature createEmptyInstance() =>
      SubscriptionsSyncV2Action_PaidFeature._();
  @$core.pragma('dart2js:noInline')
  static SubscriptionsSyncV2Action_PaidFeature getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<
              SubscriptionsSyncV2Action_PaidFeature>(
          SubscriptionsSyncV2Action_PaidFeature.$_createMessage);
  static SubscriptionsSyncV2Action_PaidFeature? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get name => $_getSZ(0);
  @$pb.TagNumber(1)
  set name($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasName() => $_has(0);
  @$pb.TagNumber(1)
  void clearName() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.bool get enabled => $_getBF(1);
  @$pb.TagNumber(2)
  set enabled($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasEnabled() => $_has(1);
  @$pb.TagNumber(2)
  void clearEnabled() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.int get limit => $_getIZ(2);
  @$pb.TagNumber(3)
  set limit($core.int value) => $_setSignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasLimit() => $_has(2);
  @$pb.TagNumber(3)
  void clearLimit() => $_clearField(3);

  @$pb.TagNumber(4)
  $fixnum.Int64 get expirationTime => $_getI64(3);
  @$pb.TagNumber(4)
  set expirationTime($fixnum.Int64 value) => $_setInt64(3, value);
  @$pb.TagNumber(4)
  $core.bool hasExpirationTime() => $_has(3);
  @$pb.TagNumber(4)
  void clearExpirationTime() => $_clearField(4);
}

class SubscriptionsSyncV2Action_SubscriptionInfo extends $pb.GeneratedMessage {
  factory SubscriptionsSyncV2Action_SubscriptionInfo({
    $core.String? iD,
    $core.int? tier,
    $core.String? status,
    $fixnum.Int64? startTime,
    $fixnum.Int64? endTime,
    $core.bool? isPlatformChanged,
    $core.String? source,
    $fixnum.Int64? creationTime,
  }) {
    final result = SubscriptionsSyncV2Action_SubscriptionInfo._();
    if (iD != null) result.iD = iD;
    if (tier != null) result.tier = tier;
    if (status != null) result.status = status;
    if (startTime != null) result.startTime = startTime;
    if (endTime != null) result.endTime = endTime;
    if (isPlatformChanged != null) result.isPlatformChanged = isPlatformChanged;
    if (source != null) result.source = source;
    if (creationTime != null) result.creationTime = creationTime;
    return result;
  }

  SubscriptionsSyncV2Action_SubscriptionInfo._();

  factory SubscriptionsSyncV2Action_SubscriptionInfo.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SubscriptionsSyncV2Action_SubscriptionInfo()
        ..mergeFromBuffer(data, registry);
  factory SubscriptionsSyncV2Action_SubscriptionInfo.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SubscriptionsSyncV2Action_SubscriptionInfo()
        ..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SubscriptionsSyncV2Action.SubscriptionInfo',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufSyncAction'),
      createEmptyInstance:
          SubscriptionsSyncV2Action_SubscriptionInfo.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'ID', protoName: 'ID')
    ..aI(2, _omitFieldNames ? '' : 'tier')
    ..aOS(3, _omitFieldNames ? '' : 'status')
    ..aInt64(4, _omitFieldNames ? '' : 'startTime', protoName: 'startTime')
    ..aInt64(5, _omitFieldNames ? '' : 'endTime', protoName: 'endTime')
    ..aOB(6, _omitFieldNames ? '' : 'isPlatformChanged',
        protoName: 'isPlatformChanged')
    ..aOS(7, _omitFieldNames ? '' : 'source')
    ..aInt64(8, _omitFieldNames ? '' : 'creationTime',
        protoName: 'creationTime')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SubscriptionsSyncV2Action_SubscriptionInfo clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SubscriptionsSyncV2Action_SubscriptionInfo copyWith(
          void Function(SubscriptionsSyncV2Action_SubscriptionInfo) updates) =>
      super.copyWith((message) =>
              updates(message as SubscriptionsSyncV2Action_SubscriptionInfo))
          as SubscriptionsSyncV2Action_SubscriptionInfo;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use SubscriptionsSyncV2Action_SubscriptionInfo() / SubscriptionsSyncV2Action_SubscriptionInfo.new instead')
  static SubscriptionsSyncV2Action_SubscriptionInfo create() =>
      SubscriptionsSyncV2Action_SubscriptionInfo._();
  static $pb.GeneratedMessage $_createMessage() =>
      SubscriptionsSyncV2Action_SubscriptionInfo._();
  @$core.override
  SubscriptionsSyncV2Action_SubscriptionInfo createEmptyInstance() =>
      SubscriptionsSyncV2Action_SubscriptionInfo._();
  @$core.pragma('dart2js:noInline')
  static SubscriptionsSyncV2Action_SubscriptionInfo getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<
              SubscriptionsSyncV2Action_SubscriptionInfo>(
          SubscriptionsSyncV2Action_SubscriptionInfo.$_createMessage);
  static SubscriptionsSyncV2Action_SubscriptionInfo? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get iD => $_getSZ(0);
  @$pb.TagNumber(1)
  set iD($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasID() => $_has(0);
  @$pb.TagNumber(1)
  void clearID() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get tier => $_getIZ(1);
  @$pb.TagNumber(2)
  set tier($core.int value) => $_setSignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasTier() => $_has(1);
  @$pb.TagNumber(2)
  void clearTier() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get status => $_getSZ(2);
  @$pb.TagNumber(3)
  set status($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasStatus() => $_has(2);
  @$pb.TagNumber(3)
  void clearStatus() => $_clearField(3);

  @$pb.TagNumber(4)
  $fixnum.Int64 get startTime => $_getI64(3);
  @$pb.TagNumber(4)
  set startTime($fixnum.Int64 value) => $_setInt64(3, value);
  @$pb.TagNumber(4)
  $core.bool hasStartTime() => $_has(3);
  @$pb.TagNumber(4)
  void clearStartTime() => $_clearField(4);

  @$pb.TagNumber(5)
  $fixnum.Int64 get endTime => $_getI64(4);
  @$pb.TagNumber(5)
  set endTime($fixnum.Int64 value) => $_setInt64(4, value);
  @$pb.TagNumber(5)
  $core.bool hasEndTime() => $_has(4);
  @$pb.TagNumber(5)
  void clearEndTime() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.bool get isPlatformChanged => $_getBF(5);
  @$pb.TagNumber(6)
  set isPlatformChanged($core.bool value) => $_setBool(5, value);
  @$pb.TagNumber(6)
  $core.bool hasIsPlatformChanged() => $_has(5);
  @$pb.TagNumber(6)
  void clearIsPlatformChanged() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.String get source => $_getSZ(6);
  @$pb.TagNumber(7)
  set source($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasSource() => $_has(6);
  @$pb.TagNumber(7)
  void clearSource() => $_clearField(7);

  @$pb.TagNumber(8)
  $fixnum.Int64 get creationTime => $_getI64(7);
  @$pb.TagNumber(8)
  set creationTime($fixnum.Int64 value) => $_setInt64(7, value);
  @$pb.TagNumber(8)
  $core.bool hasCreationTime() => $_has(7);
  @$pb.TagNumber(8)
  void clearCreationTime() => $_clearField(8);
}

class SubscriptionsSyncV2Action extends $pb.GeneratedMessage {
  factory SubscriptionsSyncV2Action({
    $core.Iterable<SubscriptionsSyncV2Action_SubscriptionInfo>? subscriptions,
    $core.Iterable<SubscriptionsSyncV2Action_PaidFeature>? paidFeature,
  }) {
    final result = SubscriptionsSyncV2Action._();
    if (subscriptions != null) result.subscriptions.addAll(subscriptions);
    if (paidFeature != null) result.paidFeature.addAll(paidFeature);
    return result;
  }

  SubscriptionsSyncV2Action._();

  factory SubscriptionsSyncV2Action.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SubscriptionsSyncV2Action()..mergeFromBuffer(data, registry);
  factory SubscriptionsSyncV2Action.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SubscriptionsSyncV2Action()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SubscriptionsSyncV2Action',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufSyncAction'),
      createEmptyInstance: SubscriptionsSyncV2Action.$_createMessage)
    ..pPM<SubscriptionsSyncV2Action_SubscriptionInfo>(
        1, _omitFieldNames ? '' : 'subscriptions',
        subBuilder: SubscriptionsSyncV2Action_SubscriptionInfo.$_createMessage)
    ..pPM<SubscriptionsSyncV2Action_PaidFeature>(
        2, _omitFieldNames ? '' : 'paidFeature',
        protoName: 'paidFeature',
        subBuilder: SubscriptionsSyncV2Action_PaidFeature.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SubscriptionsSyncV2Action clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SubscriptionsSyncV2Action copyWith(
          void Function(SubscriptionsSyncV2Action) updates) =>
      super.copyWith((message) => updates(message as SubscriptionsSyncV2Action))
          as SubscriptionsSyncV2Action;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use SubscriptionsSyncV2Action() / SubscriptionsSyncV2Action.new instead')
  static SubscriptionsSyncV2Action create() => SubscriptionsSyncV2Action._();
  static $pb.GeneratedMessage $_createMessage() =>
      SubscriptionsSyncV2Action._();
  @$core.override
  SubscriptionsSyncV2Action createEmptyInstance() =>
      SubscriptionsSyncV2Action._();
  @$core.pragma('dart2js:noInline')
  static SubscriptionsSyncV2Action getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SubscriptionsSyncV2Action>(
          SubscriptionsSyncV2Action.$_createMessage);
  static SubscriptionsSyncV2Action? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<SubscriptionsSyncV2Action_SubscriptionInfo> get subscriptions =>
      $_getList(0);

  @$pb.TagNumber(2)
  $pb.PbList<SubscriptionsSyncV2Action_PaidFeature> get paidFeature =>
      $_getList(1);
}

class ContactManagerMetadataAction extends $pb.GeneratedMessage {
  factory ContactManagerMetadataAction({
    $core.bool? isHidden,
  }) {
    final result = ContactManagerMetadataAction._();
    if (isHidden != null) result.isHidden = isHidden;
    return result;
  }

  ContactManagerMetadataAction._();

  factory ContactManagerMetadataAction.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ContactManagerMetadataAction()..mergeFromBuffer(data, registry);
  factory ContactManagerMetadataAction.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ContactManagerMetadataAction()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ContactManagerMetadataAction',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufSyncAction'),
      createEmptyInstance: ContactManagerMetadataAction.$_createMessage)
    ..aOB(1, _omitFieldNames ? '' : 'isHidden', protoName: 'isHidden')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ContactManagerMetadataAction clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ContactManagerMetadataAction copyWith(
          void Function(ContactManagerMetadataAction) updates) =>
      super.copyWith(
              (message) => updates(message as ContactManagerMetadataAction))
          as ContactManagerMetadataAction;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ContactManagerMetadataAction() / ContactManagerMetadataAction.new instead')
  static ContactManagerMetadataAction create() =>
      ContactManagerMetadataAction._();
  static $pb.GeneratedMessage $_createMessage() =>
      ContactManagerMetadataAction._();
  @$core.override
  ContactManagerMetadataAction createEmptyInstance() =>
      ContactManagerMetadataAction._();
  @$core.pragma('dart2js:noInline')
  static ContactManagerMetadataAction getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ContactManagerMetadataAction>(
          ContactManagerMetadataAction.$_createMessage);
  static ContactManagerMetadataAction? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get isHidden => $_getBF(0);
  @$pb.TagNumber(1)
  set isHidden($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasIsHidden() => $_has(0);
  @$pb.TagNumber(1)
  void clearIsHidden() => $_clearField(1);
}

class CustomerDataAction extends $pb.GeneratedMessage {
  factory CustomerDataAction({
    $core.String? chatJID,
    $core.int? contactType,
    $core.String? email,
    $core.String? altPhoneNumbers,
    $fixnum.Int64? birthday,
    $core.String? address,
    $core.int? acquisitionSource,
    $core.int? leadStage,
    $fixnum.Int64? lastOrder,
    $fixnum.Int64? createdAt,
    $fixnum.Int64? modifiedAt,
  }) {
    final result = CustomerDataAction._();
    if (chatJID != null) result.chatJID = chatJID;
    if (contactType != null) result.contactType = contactType;
    if (email != null) result.email = email;
    if (altPhoneNumbers != null) result.altPhoneNumbers = altPhoneNumbers;
    if (birthday != null) result.birthday = birthday;
    if (address != null) result.address = address;
    if (acquisitionSource != null) result.acquisitionSource = acquisitionSource;
    if (leadStage != null) result.leadStage = leadStage;
    if (lastOrder != null) result.lastOrder = lastOrder;
    if (createdAt != null) result.createdAt = createdAt;
    if (modifiedAt != null) result.modifiedAt = modifiedAt;
    return result;
  }

  CustomerDataAction._();

  factory CustomerDataAction.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CustomerDataAction()..mergeFromBuffer(data, registry);
  factory CustomerDataAction.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CustomerDataAction()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CustomerDataAction',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufSyncAction'),
      createEmptyInstance: CustomerDataAction.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'chatJID', protoName: 'chatJID')
    ..aI(2, _omitFieldNames ? '' : 'contactType', protoName: 'contactType')
    ..aOS(3, _omitFieldNames ? '' : 'email')
    ..aOS(4, _omitFieldNames ? '' : 'altPhoneNumbers',
        protoName: 'altPhoneNumbers')
    ..aInt64(5, _omitFieldNames ? '' : 'birthday')
    ..aOS(6, _omitFieldNames ? '' : 'address')
    ..aI(7, _omitFieldNames ? '' : 'acquisitionSource',
        protoName: 'acquisitionSource')
    ..aI(8, _omitFieldNames ? '' : 'leadStage', protoName: 'leadStage')
    ..aInt64(9, _omitFieldNames ? '' : 'lastOrder', protoName: 'lastOrder')
    ..aInt64(10, _omitFieldNames ? '' : 'createdAt', protoName: 'createdAt')
    ..aInt64(11, _omitFieldNames ? '' : 'modifiedAt', protoName: 'modifiedAt')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CustomerDataAction clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CustomerDataAction copyWith(void Function(CustomerDataAction) updates) =>
      super.copyWith((message) => updates(message as CustomerDataAction))
          as CustomerDataAction;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use CustomerDataAction() / CustomerDataAction.new instead')
  static CustomerDataAction create() => CustomerDataAction._();
  static $pb.GeneratedMessage $_createMessage() => CustomerDataAction._();
  @$core.override
  CustomerDataAction createEmptyInstance() => CustomerDataAction._();
  @$core.pragma('dart2js:noInline')
  static CustomerDataAction getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<CustomerDataAction>(
          CustomerDataAction.$_createMessage);
  static CustomerDataAction? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get chatJID => $_getSZ(0);
  @$pb.TagNumber(1)
  set chatJID($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasChatJID() => $_has(0);
  @$pb.TagNumber(1)
  void clearChatJID() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get contactType => $_getIZ(1);
  @$pb.TagNumber(2)
  set contactType($core.int value) => $_setSignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasContactType() => $_has(1);
  @$pb.TagNumber(2)
  void clearContactType() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get email => $_getSZ(2);
  @$pb.TagNumber(3)
  set email($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasEmail() => $_has(2);
  @$pb.TagNumber(3)
  void clearEmail() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get altPhoneNumbers => $_getSZ(3);
  @$pb.TagNumber(4)
  set altPhoneNumbers($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasAltPhoneNumbers() => $_has(3);
  @$pb.TagNumber(4)
  void clearAltPhoneNumbers() => $_clearField(4);

  @$pb.TagNumber(5)
  $fixnum.Int64 get birthday => $_getI64(4);
  @$pb.TagNumber(5)
  set birthday($fixnum.Int64 value) => $_setInt64(4, value);
  @$pb.TagNumber(5)
  $core.bool hasBirthday() => $_has(4);
  @$pb.TagNumber(5)
  void clearBirthday() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get address => $_getSZ(5);
  @$pb.TagNumber(6)
  set address($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasAddress() => $_has(5);
  @$pb.TagNumber(6)
  void clearAddress() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.int get acquisitionSource => $_getIZ(6);
  @$pb.TagNumber(7)
  set acquisitionSource($core.int value) => $_setSignedInt32(6, value);
  @$pb.TagNumber(7)
  $core.bool hasAcquisitionSource() => $_has(6);
  @$pb.TagNumber(7)
  void clearAcquisitionSource() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.int get leadStage => $_getIZ(7);
  @$pb.TagNumber(8)
  set leadStage($core.int value) => $_setSignedInt32(7, value);
  @$pb.TagNumber(8)
  $core.bool hasLeadStage() => $_has(7);
  @$pb.TagNumber(8)
  void clearLeadStage() => $_clearField(8);

  @$pb.TagNumber(9)
  $fixnum.Int64 get lastOrder => $_getI64(8);
  @$pb.TagNumber(9)
  set lastOrder($fixnum.Int64 value) => $_setInt64(8, value);
  @$pb.TagNumber(9)
  $core.bool hasLastOrder() => $_has(8);
  @$pb.TagNumber(9)
  void clearLastOrder() => $_clearField(9);

  @$pb.TagNumber(10)
  $fixnum.Int64 get createdAt => $_getI64(9);
  @$pb.TagNumber(10)
  set createdAt($fixnum.Int64 value) => $_setInt64(9, value);
  @$pb.TagNumber(10)
  $core.bool hasCreatedAt() => $_has(9);
  @$pb.TagNumber(10)
  void clearCreatedAt() => $_clearField(10);

  @$pb.TagNumber(11)
  $fixnum.Int64 get modifiedAt => $_getI64(10);
  @$pb.TagNumber(11)
  set modifiedAt($fixnum.Int64 value) => $_setInt64(10, value);
  @$pb.TagNumber(11)
  $core.bool hasModifiedAt() => $_has(10);
  @$pb.TagNumber(11)
  void clearModifiedAt() => $_clearField(11);
}

class BusinessBroadcastInsightsAction extends $pb.GeneratedMessage {
  factory BusinessBroadcastInsightsAction({
    $core.int? recipientCount,
    $core.int? deliveredCount,
    $core.int? readCount,
    $core.int? repliedCount,
    $core.int? quickReplyCount,
  }) {
    final result = BusinessBroadcastInsightsAction._();
    if (recipientCount != null) result.recipientCount = recipientCount;
    if (deliveredCount != null) result.deliveredCount = deliveredCount;
    if (readCount != null) result.readCount = readCount;
    if (repliedCount != null) result.repliedCount = repliedCount;
    if (quickReplyCount != null) result.quickReplyCount = quickReplyCount;
    return result;
  }

  BusinessBroadcastInsightsAction._();

  factory BusinessBroadcastInsightsAction.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BusinessBroadcastInsightsAction()..mergeFromBuffer(data, registry);
  factory BusinessBroadcastInsightsAction.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BusinessBroadcastInsightsAction()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'BusinessBroadcastInsightsAction',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufSyncAction'),
      createEmptyInstance: BusinessBroadcastInsightsAction.$_createMessage)
    ..aI(1, _omitFieldNames ? '' : 'recipientCount',
        protoName: 'recipientCount')
    ..aI(2, _omitFieldNames ? '' : 'deliveredCount',
        protoName: 'deliveredCount')
    ..aI(3, _omitFieldNames ? '' : 'readCount', protoName: 'readCount')
    ..aI(4, _omitFieldNames ? '' : 'repliedCount', protoName: 'repliedCount')
    ..aI(5, _omitFieldNames ? '' : 'quickReplyCount',
        protoName: 'quickReplyCount')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BusinessBroadcastInsightsAction clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BusinessBroadcastInsightsAction copyWith(
          void Function(BusinessBroadcastInsightsAction) updates) =>
      super.copyWith(
              (message) => updates(message as BusinessBroadcastInsightsAction))
          as BusinessBroadcastInsightsAction;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use BusinessBroadcastInsightsAction() / BusinessBroadcastInsightsAction.new instead')
  static BusinessBroadcastInsightsAction create() =>
      BusinessBroadcastInsightsAction._();
  static $pb.GeneratedMessage $_createMessage() =>
      BusinessBroadcastInsightsAction._();
  @$core.override
  BusinessBroadcastInsightsAction createEmptyInstance() =>
      BusinessBroadcastInsightsAction._();
  @$core.pragma('dart2js:noInline')
  static BusinessBroadcastInsightsAction getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<BusinessBroadcastInsightsAction>(
          BusinessBroadcastInsightsAction.$_createMessage);
  static BusinessBroadcastInsightsAction? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get recipientCount => $_getIZ(0);
  @$pb.TagNumber(1)
  set recipientCount($core.int value) => $_setSignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasRecipientCount() => $_has(0);
  @$pb.TagNumber(1)
  void clearRecipientCount() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get deliveredCount => $_getIZ(1);
  @$pb.TagNumber(2)
  set deliveredCount($core.int value) => $_setSignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasDeliveredCount() => $_has(1);
  @$pb.TagNumber(2)
  void clearDeliveredCount() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.int get readCount => $_getIZ(2);
  @$pb.TagNumber(3)
  set readCount($core.int value) => $_setSignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasReadCount() => $_has(2);
  @$pb.TagNumber(3)
  void clearReadCount() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.int get repliedCount => $_getIZ(3);
  @$pb.TagNumber(4)
  set repliedCount($core.int value) => $_setSignedInt32(3, value);
  @$pb.TagNumber(4)
  $core.bool hasRepliedCount() => $_has(3);
  @$pb.TagNumber(4)
  void clearRepliedCount() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.int get quickReplyCount => $_getIZ(4);
  @$pb.TagNumber(5)
  set quickReplyCount($core.int value) => $_setSignedInt32(4, value);
  @$pb.TagNumber(5)
  $core.bool hasQuickReplyCount() => $_has(4);
  @$pb.TagNumber(5)
  void clearQuickReplyCount() => $_clearField(5);
}

class AutoOrganizeBusinessChatSetting extends $pb.GeneratedMessage {
  factory AutoOrganizeBusinessChatSetting({
    $core.bool? autoOrganize,
  }) {
    final result = AutoOrganizeBusinessChatSetting._();
    if (autoOrganize != null) result.autoOrganize = autoOrganize;
    return result;
  }

  AutoOrganizeBusinessChatSetting._();

  factory AutoOrganizeBusinessChatSetting.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AutoOrganizeBusinessChatSetting()..mergeFromBuffer(data, registry);
  factory AutoOrganizeBusinessChatSetting.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AutoOrganizeBusinessChatSetting()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'AutoOrganizeBusinessChatSetting',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufSyncAction'),
      createEmptyInstance: AutoOrganizeBusinessChatSetting.$_createMessage)
    ..aOB(1, _omitFieldNames ? '' : 'autoOrganize', protoName: 'autoOrganize')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AutoOrganizeBusinessChatSetting clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AutoOrganizeBusinessChatSetting copyWith(
          void Function(AutoOrganizeBusinessChatSetting) updates) =>
      super.copyWith(
              (message) => updates(message as AutoOrganizeBusinessChatSetting))
          as AutoOrganizeBusinessChatSetting;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use AutoOrganizeBusinessChatSetting() / AutoOrganizeBusinessChatSetting.new instead')
  static AutoOrganizeBusinessChatSetting create() =>
      AutoOrganizeBusinessChatSetting._();
  static $pb.GeneratedMessage $_createMessage() =>
      AutoOrganizeBusinessChatSetting._();
  @$core.override
  AutoOrganizeBusinessChatSetting createEmptyInstance() =>
      AutoOrganizeBusinessChatSetting._();
  @$core.pragma('dart2js:noInline')
  static AutoOrganizeBusinessChatSetting getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<AutoOrganizeBusinessChatSetting>(
          AutoOrganizeBusinessChatSetting.$_createMessage);
  static AutoOrganizeBusinessChatSetting? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get autoOrganize => $_getBF(0);
  @$pb.TagNumber(1)
  set autoOrganize($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasAutoOrganize() => $_has(0);
  @$pb.TagNumber(1)
  void clearAutoOrganize() => $_clearField(1);
}

class NctSaltSyncAction extends $pb.GeneratedMessage {
  factory NctSaltSyncAction({
    $core.List<$core.int>? salt,
  }) {
    final result = NctSaltSyncAction._();
    if (salt != null) result.salt = salt;
    return result;
  }

  NctSaltSyncAction._();

  factory NctSaltSyncAction.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      NctSaltSyncAction()..mergeFromBuffer(data, registry);
  factory NctSaltSyncAction.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      NctSaltSyncAction()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'NctSaltSyncAction',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufSyncAction'),
      createEmptyInstance: NctSaltSyncAction.$_createMessage)
    ..a<$core.List<$core.int>>(
        1, _omitFieldNames ? '' : 'salt', $pb.PbFieldType.OY)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  NctSaltSyncAction clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  NctSaltSyncAction copyWith(void Function(NctSaltSyncAction) updates) =>
      super.copyWith((message) => updates(message as NctSaltSyncAction))
          as NctSaltSyncAction;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use NctSaltSyncAction() / NctSaltSyncAction.new instead')
  static NctSaltSyncAction create() => NctSaltSyncAction._();
  static $pb.GeneratedMessage $_createMessage() => NctSaltSyncAction._();
  @$core.override
  NctSaltSyncAction createEmptyInstance() => NctSaltSyncAction._();
  @$core.pragma('dart2js:noInline')
  static NctSaltSyncAction getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<NctSaltSyncAction>(
          NctSaltSyncAction.$_createMessage);
  static NctSaltSyncAction? _defaultInstance;

  @$pb.TagNumber(1)
  $core.List<$core.int> get salt => $_getN(0);
  @$pb.TagNumber(1)
  set salt($core.List<$core.int> value) => $_setBytes(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSalt() => $_has(0);
  @$pb.TagNumber(1)
  void clearSalt() => $_clearField(1);
}

class ThreadPinAction extends $pb.GeneratedMessage {
  factory ThreadPinAction({
    $core.bool? pinned,
  }) {
    final result = ThreadPinAction._();
    if (pinned != null) result.pinned = pinned;
    return result;
  }

  ThreadPinAction._();

  factory ThreadPinAction.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ThreadPinAction()..mergeFromBuffer(data, registry);
  factory ThreadPinAction.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ThreadPinAction()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ThreadPinAction',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufSyncAction'),
      createEmptyInstance: ThreadPinAction.$_createMessage)
    ..aOB(1, _omitFieldNames ? '' : 'pinned')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ThreadPinAction clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ThreadPinAction copyWith(void Function(ThreadPinAction) updates) =>
      super.copyWith((message) => updates(message as ThreadPinAction))
          as ThreadPinAction;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ThreadPinAction() / ThreadPinAction.new instead')
  static ThreadPinAction create() => ThreadPinAction._();
  static $pb.GeneratedMessage $_createMessage() => ThreadPinAction._();
  @$core.override
  ThreadPinAction createEmptyInstance() => ThreadPinAction._();
  @$core.pragma('dart2js:noInline')
  static ThreadPinAction getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ThreadPinAction>(
          ThreadPinAction.$_createMessage);
  static ThreadPinAction? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get pinned => $_getBF(0);
  @$pb.TagNumber(1)
  set pinned($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasPinned() => $_has(0);
  @$pb.TagNumber(1)
  void clearPinned() => $_clearField(1);
}

class AiThreadRenameAction extends $pb.GeneratedMessage {
  factory AiThreadRenameAction({
    $core.String? newTitle,
  }) {
    final result = AiThreadRenameAction._();
    if (newTitle != null) result.newTitle = newTitle;
    return result;
  }

  AiThreadRenameAction._();

  factory AiThreadRenameAction.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AiThreadRenameAction()..mergeFromBuffer(data, registry);
  factory AiThreadRenameAction.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AiThreadRenameAction()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'AiThreadRenameAction',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufSyncAction'),
      createEmptyInstance: AiThreadRenameAction.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'newTitle', protoName: 'newTitle')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AiThreadRenameAction clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AiThreadRenameAction copyWith(void Function(AiThreadRenameAction) updates) =>
      super.copyWith((message) => updates(message as AiThreadRenameAction))
          as AiThreadRenameAction;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use AiThreadRenameAction() / AiThreadRenameAction.new instead')
  static AiThreadRenameAction create() => AiThreadRenameAction._();
  static $pb.GeneratedMessage $_createMessage() => AiThreadRenameAction._();
  @$core.override
  AiThreadRenameAction createEmptyInstance() => AiThreadRenameAction._();
  @$core.pragma('dart2js:noInline')
  static AiThreadRenameAction getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<AiThreadRenameAction>(
          AiThreadRenameAction.$_createMessage);
  static AiThreadRenameAction? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get newTitle => $_getSZ(0);
  @$pb.TagNumber(1)
  set newTitle($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasNewTitle() => $_has(0);
  @$pb.TagNumber(1)
  void clearNewTitle() => $_clearField(1);
}

class StatusPostOptInNotificationPreferencesAction
    extends $pb.GeneratedMessage {
  factory StatusPostOptInNotificationPreferencesAction({
    $core.bool? enabled,
  }) {
    final result = StatusPostOptInNotificationPreferencesAction._();
    if (enabled != null) result.enabled = enabled;
    return result;
  }

  StatusPostOptInNotificationPreferencesAction._();

  factory StatusPostOptInNotificationPreferencesAction.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      StatusPostOptInNotificationPreferencesAction()
        ..mergeFromBuffer(data, registry);
  factory StatusPostOptInNotificationPreferencesAction.fromJson(
          $core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      StatusPostOptInNotificationPreferencesAction()
        ..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'StatusPostOptInNotificationPreferencesAction',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufSyncAction'),
      createEmptyInstance:
          StatusPostOptInNotificationPreferencesAction.$_createMessage)
    ..aOB(1, _omitFieldNames ? '' : 'enabled')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  StatusPostOptInNotificationPreferencesAction clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  StatusPostOptInNotificationPreferencesAction copyWith(
          void Function(StatusPostOptInNotificationPreferencesAction)
              updates) =>
      super.copyWith((message) =>
              updates(message as StatusPostOptInNotificationPreferencesAction))
          as StatusPostOptInNotificationPreferencesAction;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use StatusPostOptInNotificationPreferencesAction() / StatusPostOptInNotificationPreferencesAction.new instead')
  static StatusPostOptInNotificationPreferencesAction create() =>
      StatusPostOptInNotificationPreferencesAction._();
  static $pb.GeneratedMessage $_createMessage() =>
      StatusPostOptInNotificationPreferencesAction._();
  @$core.override
  StatusPostOptInNotificationPreferencesAction createEmptyInstance() =>
      StatusPostOptInNotificationPreferencesAction._();
  @$core.pragma('dart2js:noInline')
  static StatusPostOptInNotificationPreferencesAction getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<
              StatusPostOptInNotificationPreferencesAction>(
          StatusPostOptInNotificationPreferencesAction.$_createMessage);
  static StatusPostOptInNotificationPreferencesAction? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get enabled => $_getBF(0);
  @$pb.TagNumber(1)
  set enabled($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasEnabled() => $_has(0);
  @$pb.TagNumber(1)
  void clearEnabled() => $_clearField(1);
}

class BroadcastListParticipant extends $pb.GeneratedMessage {
  factory BroadcastListParticipant({
    $core.String? lidJID,
    $core.String? pnJID,
  }) {
    final result = BroadcastListParticipant._();
    if (lidJID != null) result.lidJID = lidJID;
    if (pnJID != null) result.pnJID = pnJID;
    return result;
  }

  BroadcastListParticipant._();

  factory BroadcastListParticipant.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BroadcastListParticipant()..mergeFromBuffer(data, registry);
  factory BroadcastListParticipant.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BroadcastListParticipant()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'BroadcastListParticipant',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufSyncAction'),
      createEmptyInstance: BroadcastListParticipant.$_createMessage)
    ..aQS(1, _omitFieldNames ? '' : 'lidJID', protoName: 'lidJID')
    ..aOS(2, _omitFieldNames ? '' : 'pnJID', protoName: 'pnJID');

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BroadcastListParticipant clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BroadcastListParticipant copyWith(
          void Function(BroadcastListParticipant) updates) =>
      super.copyWith((message) => updates(message as BroadcastListParticipant))
          as BroadcastListParticipant;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use BroadcastListParticipant() / BroadcastListParticipant.new instead')
  static BroadcastListParticipant create() => BroadcastListParticipant._();
  static $pb.GeneratedMessage $_createMessage() => BroadcastListParticipant._();
  @$core.override
  BroadcastListParticipant createEmptyInstance() =>
      BroadcastListParticipant._();
  @$core.pragma('dart2js:noInline')
  static BroadcastListParticipant getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<BroadcastListParticipant>(
          BroadcastListParticipant.$_createMessage);
  static BroadcastListParticipant? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get lidJID => $_getSZ(0);
  @$pb.TagNumber(1)
  set lidJID($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasLidJID() => $_has(0);
  @$pb.TagNumber(1)
  void clearLidJID() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get pnJID => $_getSZ(1);
  @$pb.TagNumber(2)
  set pnJID($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasPnJID() => $_has(1);
  @$pb.TagNumber(2)
  void clearPnJID() => $_clearField(2);
}

class BusinessBroadcastCampaignAction extends $pb.GeneratedMessage {
  factory BusinessBroadcastCampaignAction({
    $core.int? deviceID,
    $core.String? adID,
    $core.String? name,
    $core.String? msgID,
    $core.String? broadcastJID,
    $core.int? reservedQuota,
    $fixnum.Int64? scheduledTimestamp,
    $fixnum.Int64? createTimestamp,
    BusinessBroadcastCampaignStatus? status,
    BusinessBroadcastCampaignBBProStatus? bbProStatus,
    $core.String? customAudienceFbid,
  }) {
    final result = BusinessBroadcastCampaignAction._();
    if (deviceID != null) result.deviceID = deviceID;
    if (adID != null) result.adID = adID;
    if (name != null) result.name = name;
    if (msgID != null) result.msgID = msgID;
    if (broadcastJID != null) result.broadcastJID = broadcastJID;
    if (reservedQuota != null) result.reservedQuota = reservedQuota;
    if (scheduledTimestamp != null)
      result.scheduledTimestamp = scheduledTimestamp;
    if (createTimestamp != null) result.createTimestamp = createTimestamp;
    if (status != null) result.status = status;
    if (bbProStatus != null) result.bbProStatus = bbProStatus;
    if (customAudienceFbid != null)
      result.customAudienceFbid = customAudienceFbid;
    return result;
  }

  BusinessBroadcastCampaignAction._();

  factory BusinessBroadcastCampaignAction.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BusinessBroadcastCampaignAction()..mergeFromBuffer(data, registry);
  factory BusinessBroadcastCampaignAction.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BusinessBroadcastCampaignAction()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'BusinessBroadcastCampaignAction',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufSyncAction'),
      createEmptyInstance: BusinessBroadcastCampaignAction.$_createMessage)
    ..aI(1, _omitFieldNames ? '' : 'deviceID', protoName: 'deviceID')
    ..aOS(2, _omitFieldNames ? '' : 'adID', protoName: 'adID')
    ..aOS(3, _omitFieldNames ? '' : 'name')
    ..aOS(4, _omitFieldNames ? '' : 'msgID', protoName: 'msgID')
    ..aOS(5, _omitFieldNames ? '' : 'broadcastJID', protoName: 'broadcastJID')
    ..aI(6, _omitFieldNames ? '' : 'reservedQuota', protoName: 'reservedQuota')
    ..aInt64(7, _omitFieldNames ? '' : 'scheduledTimestamp',
        protoName: 'scheduledTimestamp')
    ..aInt64(8, _omitFieldNames ? '' : 'createTimestamp',
        protoName: 'createTimestamp')
    ..aE<BusinessBroadcastCampaignStatus>(9, _omitFieldNames ? '' : 'status',
        enumValues: BusinessBroadcastCampaignStatus.values)
    ..aE<BusinessBroadcastCampaignBBProStatus>(
        10, _omitFieldNames ? '' : 'bbProStatus',
        protoName: 'bbProStatus',
        enumValues: BusinessBroadcastCampaignBBProStatus.values)
    ..aOS(11, _omitFieldNames ? '' : 'customAudienceFbid',
        protoName: 'customAudienceFbid')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BusinessBroadcastCampaignAction clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BusinessBroadcastCampaignAction copyWith(
          void Function(BusinessBroadcastCampaignAction) updates) =>
      super.copyWith(
              (message) => updates(message as BusinessBroadcastCampaignAction))
          as BusinessBroadcastCampaignAction;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use BusinessBroadcastCampaignAction() / BusinessBroadcastCampaignAction.new instead')
  static BusinessBroadcastCampaignAction create() =>
      BusinessBroadcastCampaignAction._();
  static $pb.GeneratedMessage $_createMessage() =>
      BusinessBroadcastCampaignAction._();
  @$core.override
  BusinessBroadcastCampaignAction createEmptyInstance() =>
      BusinessBroadcastCampaignAction._();
  @$core.pragma('dart2js:noInline')
  static BusinessBroadcastCampaignAction getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<BusinessBroadcastCampaignAction>(
          BusinessBroadcastCampaignAction.$_createMessage);
  static BusinessBroadcastCampaignAction? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get deviceID => $_getIZ(0);
  @$pb.TagNumber(1)
  set deviceID($core.int value) => $_setSignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasDeviceID() => $_has(0);
  @$pb.TagNumber(1)
  void clearDeviceID() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get adID => $_getSZ(1);
  @$pb.TagNumber(2)
  set adID($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasAdID() => $_has(1);
  @$pb.TagNumber(2)
  void clearAdID() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get name => $_getSZ(2);
  @$pb.TagNumber(3)
  set name($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasName() => $_has(2);
  @$pb.TagNumber(3)
  void clearName() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get msgID => $_getSZ(3);
  @$pb.TagNumber(4)
  set msgID($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasMsgID() => $_has(3);
  @$pb.TagNumber(4)
  void clearMsgID() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get broadcastJID => $_getSZ(4);
  @$pb.TagNumber(5)
  set broadcastJID($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasBroadcastJID() => $_has(4);
  @$pb.TagNumber(5)
  void clearBroadcastJID() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.int get reservedQuota => $_getIZ(5);
  @$pb.TagNumber(6)
  set reservedQuota($core.int value) => $_setSignedInt32(5, value);
  @$pb.TagNumber(6)
  $core.bool hasReservedQuota() => $_has(5);
  @$pb.TagNumber(6)
  void clearReservedQuota() => $_clearField(6);

  @$pb.TagNumber(7)
  $fixnum.Int64 get scheduledTimestamp => $_getI64(6);
  @$pb.TagNumber(7)
  set scheduledTimestamp($fixnum.Int64 value) => $_setInt64(6, value);
  @$pb.TagNumber(7)
  $core.bool hasScheduledTimestamp() => $_has(6);
  @$pb.TagNumber(7)
  void clearScheduledTimestamp() => $_clearField(7);

  @$pb.TagNumber(8)
  $fixnum.Int64 get createTimestamp => $_getI64(7);
  @$pb.TagNumber(8)
  set createTimestamp($fixnum.Int64 value) => $_setInt64(7, value);
  @$pb.TagNumber(8)
  $core.bool hasCreateTimestamp() => $_has(7);
  @$pb.TagNumber(8)
  void clearCreateTimestamp() => $_clearField(8);

  @$pb.TagNumber(9)
  BusinessBroadcastCampaignStatus get status => $_getN(8);
  @$pb.TagNumber(9)
  set status(BusinessBroadcastCampaignStatus value) => $_setField(9, value);
  @$pb.TagNumber(9)
  $core.bool hasStatus() => $_has(8);
  @$pb.TagNumber(9)
  void clearStatus() => $_clearField(9);

  @$pb.TagNumber(10)
  BusinessBroadcastCampaignBBProStatus get bbProStatus => $_getN(9);
  @$pb.TagNumber(10)
  set bbProStatus(BusinessBroadcastCampaignBBProStatus value) =>
      $_setField(10, value);
  @$pb.TagNumber(10)
  $core.bool hasBbProStatus() => $_has(9);
  @$pb.TagNumber(10)
  void clearBbProStatus() => $_clearField(10);

  @$pb.TagNumber(11)
  $core.String get customAudienceFbid => $_getSZ(10);
  @$pb.TagNumber(11)
  set customAudienceFbid($core.String value) => $_setString(10, value);
  @$pb.TagNumber(11)
  $core.bool hasCustomAudienceFbid() => $_has(10);
  @$pb.TagNumber(11)
  void clearCustomAudienceFbid() => $_clearField(11);
}

class BusinessBroadcastListAction extends $pb.GeneratedMessage {
  factory BusinessBroadcastListAction({
    $core.bool? deleted,
    $core.Iterable<BroadcastListParticipant>? participants,
    $core.String? listName,
    $core.Iterable<$core.String>? labelIDs,
    $core.String? audienceExpression,
    $core.String? customAudienceFbid,
  }) {
    final result = BusinessBroadcastListAction._();
    if (deleted != null) result.deleted = deleted;
    if (participants != null) result.participants.addAll(participants);
    if (listName != null) result.listName = listName;
    if (labelIDs != null) result.labelIDs.addAll(labelIDs);
    if (audienceExpression != null)
      result.audienceExpression = audienceExpression;
    if (customAudienceFbid != null)
      result.customAudienceFbid = customAudienceFbid;
    return result;
  }

  BusinessBroadcastListAction._();

  factory BusinessBroadcastListAction.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BusinessBroadcastListAction()..mergeFromBuffer(data, registry);
  factory BusinessBroadcastListAction.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BusinessBroadcastListAction()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'BusinessBroadcastListAction',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufSyncAction'),
      createEmptyInstance: BusinessBroadcastListAction.$_createMessage)
    ..aOB(1, _omitFieldNames ? '' : 'deleted')
    ..pPM<BroadcastListParticipant>(2, _omitFieldNames ? '' : 'participants',
        subBuilder: BroadcastListParticipant.$_createMessage)
    ..aOS(3, _omitFieldNames ? '' : 'listName', protoName: 'listName')
    ..pPS(4, _omitFieldNames ? '' : 'labelIDs', protoName: 'labelIDs')
    ..aOS(5, _omitFieldNames ? '' : 'audienceExpression',
        protoName: 'audienceExpression')
    ..aOS(6, _omitFieldNames ? '' : 'customAudienceFbid',
        protoName: 'customAudienceFbid');

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BusinessBroadcastListAction clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BusinessBroadcastListAction copyWith(
          void Function(BusinessBroadcastListAction) updates) =>
      super.copyWith(
              (message) => updates(message as BusinessBroadcastListAction))
          as BusinessBroadcastListAction;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use BusinessBroadcastListAction() / BusinessBroadcastListAction.new instead')
  static BusinessBroadcastListAction create() =>
      BusinessBroadcastListAction._();
  static $pb.GeneratedMessage $_createMessage() =>
      BusinessBroadcastListAction._();
  @$core.override
  BusinessBroadcastListAction createEmptyInstance() =>
      BusinessBroadcastListAction._();
  @$core.pragma('dart2js:noInline')
  static BusinessBroadcastListAction getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<BusinessBroadcastListAction>(
          BusinessBroadcastListAction.$_createMessage);
  static BusinessBroadcastListAction? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get deleted => $_getBF(0);
  @$pb.TagNumber(1)
  set deleted($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasDeleted() => $_has(0);
  @$pb.TagNumber(1)
  void clearDeleted() => $_clearField(1);

  @$pb.TagNumber(2)
  $pb.PbList<BroadcastListParticipant> get participants => $_getList(1);

  @$pb.TagNumber(3)
  $core.String get listName => $_getSZ(2);
  @$pb.TagNumber(3)
  set listName($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasListName() => $_has(2);
  @$pb.TagNumber(3)
  void clearListName() => $_clearField(3);

  @$pb.TagNumber(4)
  $pb.PbList<$core.String> get labelIDs => $_getList(3);

  @$pb.TagNumber(5)
  $core.String get audienceExpression => $_getSZ(4);
  @$pb.TagNumber(5)
  set audienceExpression($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasAudienceExpression() => $_has(4);
  @$pb.TagNumber(5)
  void clearAudienceExpression() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get customAudienceFbid => $_getSZ(5);
  @$pb.TagNumber(6)
  set customAudienceFbid($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasCustomAudienceFbid() => $_has(5);
  @$pb.TagNumber(6)
  void clearCustomAudienceFbid() => $_clearField(6);
}

class BusinessBroadcastAssociationAction extends $pb.GeneratedMessage {
  factory BusinessBroadcastAssociationAction({
    $core.bool? deleted,
  }) {
    final result = BusinessBroadcastAssociationAction._();
    if (deleted != null) result.deleted = deleted;
    return result;
  }

  BusinessBroadcastAssociationAction._();

  factory BusinessBroadcastAssociationAction.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BusinessBroadcastAssociationAction()..mergeFromBuffer(data, registry);
  factory BusinessBroadcastAssociationAction.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BusinessBroadcastAssociationAction()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'BusinessBroadcastAssociationAction',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufSyncAction'),
      createEmptyInstance: BusinessBroadcastAssociationAction.$_createMessage)
    ..aOB(1, _omitFieldNames ? '' : 'deleted')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BusinessBroadcastAssociationAction clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BusinessBroadcastAssociationAction copyWith(
          void Function(BusinessBroadcastAssociationAction) updates) =>
      super.copyWith((message) =>
              updates(message as BusinessBroadcastAssociationAction))
          as BusinessBroadcastAssociationAction;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use BusinessBroadcastAssociationAction() / BusinessBroadcastAssociationAction.new instead')
  static BusinessBroadcastAssociationAction create() =>
      BusinessBroadcastAssociationAction._();
  static $pb.GeneratedMessage $_createMessage() =>
      BusinessBroadcastAssociationAction._();
  @$core.override
  BusinessBroadcastAssociationAction createEmptyInstance() =>
      BusinessBroadcastAssociationAction._();
  @$core.pragma('dart2js:noInline')
  static BusinessBroadcastAssociationAction getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<BusinessBroadcastAssociationAction>(
          BusinessBroadcastAssociationAction.$_createMessage);
  static BusinessBroadcastAssociationAction? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get deleted => $_getBF(0);
  @$pb.TagNumber(1)
  set deleted($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasDeleted() => $_has(0);
  @$pb.TagNumber(1)
  void clearDeleted() => $_clearField(1);
}

class CtwaPerCustomerDataSharingAction extends $pb.GeneratedMessage {
  factory CtwaPerCustomerDataSharingAction({
    $core.bool? isCtwaPerCustomerDataSharingEnabled,
  }) {
    final result = CtwaPerCustomerDataSharingAction._();
    if (isCtwaPerCustomerDataSharingEnabled != null)
      result.isCtwaPerCustomerDataSharingEnabled =
          isCtwaPerCustomerDataSharingEnabled;
    return result;
  }

  CtwaPerCustomerDataSharingAction._();

  factory CtwaPerCustomerDataSharingAction.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CtwaPerCustomerDataSharingAction()..mergeFromBuffer(data, registry);
  factory CtwaPerCustomerDataSharingAction.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CtwaPerCustomerDataSharingAction()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CtwaPerCustomerDataSharingAction',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufSyncAction'),
      createEmptyInstance: CtwaPerCustomerDataSharingAction.$_createMessage)
    ..aOB(1, _omitFieldNames ? '' : 'isCtwaPerCustomerDataSharingEnabled',
        protoName: 'isCtwaPerCustomerDataSharingEnabled')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CtwaPerCustomerDataSharingAction clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CtwaPerCustomerDataSharingAction copyWith(
          void Function(CtwaPerCustomerDataSharingAction) updates) =>
      super.copyWith(
              (message) => updates(message as CtwaPerCustomerDataSharingAction))
          as CtwaPerCustomerDataSharingAction;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use CtwaPerCustomerDataSharingAction() / CtwaPerCustomerDataSharingAction.new instead')
  static CtwaPerCustomerDataSharingAction create() =>
      CtwaPerCustomerDataSharingAction._();
  static $pb.GeneratedMessage $_createMessage() =>
      CtwaPerCustomerDataSharingAction._();
  @$core.override
  CtwaPerCustomerDataSharingAction createEmptyInstance() =>
      CtwaPerCustomerDataSharingAction._();
  @$core.pragma('dart2js:noInline')
  static CtwaPerCustomerDataSharingAction getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<CtwaPerCustomerDataSharingAction>(
          CtwaPerCustomerDataSharingAction.$_createMessage);
  static CtwaPerCustomerDataSharingAction? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get isCtwaPerCustomerDataSharingEnabled => $_getBF(0);
  @$pb.TagNumber(1)
  set isCtwaPerCustomerDataSharingEnabled($core.bool value) =>
      $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasIsCtwaPerCustomerDataSharingEnabled() => $_has(0);
  @$pb.TagNumber(1)
  void clearIsCtwaPerCustomerDataSharingEnabled() => $_clearField(1);
}

class OutContactAction extends $pb.GeneratedMessage {
  factory OutContactAction({
    $core.String? fullName,
    $core.String? firstName,
  }) {
    final result = OutContactAction._();
    if (fullName != null) result.fullName = fullName;
    if (firstName != null) result.firstName = firstName;
    return result;
  }

  OutContactAction._();

  factory OutContactAction.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      OutContactAction()..mergeFromBuffer(data, registry);
  factory OutContactAction.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      OutContactAction()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'OutContactAction',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufSyncAction'),
      createEmptyInstance: OutContactAction.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'fullName', protoName: 'fullName')
    ..aOS(2, _omitFieldNames ? '' : 'firstName', protoName: 'firstName')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  OutContactAction clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  OutContactAction copyWith(void Function(OutContactAction) updates) =>
      super.copyWith((message) => updates(message as OutContactAction))
          as OutContactAction;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use OutContactAction() / OutContactAction.new instead')
  static OutContactAction create() => OutContactAction._();
  static $pb.GeneratedMessage $_createMessage() => OutContactAction._();
  @$core.override
  OutContactAction createEmptyInstance() => OutContactAction._();
  @$core.pragma('dart2js:noInline')
  static OutContactAction getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<OutContactAction>(
          OutContactAction.$_createMessage);
  static OutContactAction? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get fullName => $_getSZ(0);
  @$pb.TagNumber(1)
  set fullName($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasFullName() => $_has(0);
  @$pb.TagNumber(1)
  void clearFullName() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get firstName => $_getSZ(1);
  @$pb.TagNumber(2)
  set firstName($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasFirstName() => $_has(1);
  @$pb.TagNumber(2)
  void clearFirstName() => $_clearField(2);
}

class LidContactAction extends $pb.GeneratedMessage {
  factory LidContactAction({
    $core.String? fullName,
    $core.String? firstName,
    $core.String? username,
    $core.String? birthday,
    $core.int? nonE2EeType,
  }) {
    final result = LidContactAction._();
    if (fullName != null) result.fullName = fullName;
    if (firstName != null) result.firstName = firstName;
    if (username != null) result.username = username;
    if (birthday != null) result.birthday = birthday;
    if (nonE2EeType != null) result.nonE2EeType = nonE2EeType;
    return result;
  }

  LidContactAction._();

  factory LidContactAction.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      LidContactAction()..mergeFromBuffer(data, registry);
  factory LidContactAction.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      LidContactAction()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'LidContactAction',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufSyncAction'),
      createEmptyInstance: LidContactAction.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'fullName', protoName: 'fullName')
    ..aOS(2, _omitFieldNames ? '' : 'firstName', protoName: 'firstName')
    ..aOS(3, _omitFieldNames ? '' : 'username')
    ..aOS(4, _omitFieldNames ? '' : 'birthday')
    ..aI(5, _omitFieldNames ? '' : 'nonE2EeType', protoName: 'nonE2EeType')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  LidContactAction clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  LidContactAction copyWith(void Function(LidContactAction) updates) =>
      super.copyWith((message) => updates(message as LidContactAction))
          as LidContactAction;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use LidContactAction() / LidContactAction.new instead')
  static LidContactAction create() => LidContactAction._();
  static $pb.GeneratedMessage $_createMessage() => LidContactAction._();
  @$core.override
  LidContactAction createEmptyInstance() => LidContactAction._();
  @$core.pragma('dart2js:noInline')
  static LidContactAction getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<LidContactAction>(
          LidContactAction.$_createMessage);
  static LidContactAction? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get fullName => $_getSZ(0);
  @$pb.TagNumber(1)
  set fullName($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasFullName() => $_has(0);
  @$pb.TagNumber(1)
  void clearFullName() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get firstName => $_getSZ(1);
  @$pb.TagNumber(2)
  set firstName($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasFirstName() => $_has(1);
  @$pb.TagNumber(2)
  void clearFirstName() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get username => $_getSZ(2);
  @$pb.TagNumber(3)
  set username($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasUsername() => $_has(2);
  @$pb.TagNumber(3)
  void clearUsername() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get birthday => $_getSZ(3);
  @$pb.TagNumber(4)
  set birthday($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasBirthday() => $_has(3);
  @$pb.TagNumber(4)
  void clearBirthday() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.int get nonE2EeType => $_getIZ(4);
  @$pb.TagNumber(5)
  set nonE2EeType($core.int value) => $_setSignedInt32(4, value);
  @$pb.TagNumber(5)
  $core.bool hasNonE2EeType() => $_has(4);
  @$pb.TagNumber(5)
  void clearNonE2EeType() => $_clearField(5);
}

class FavoritesAction_Favorite extends $pb.GeneratedMessage {
  factory FavoritesAction_Favorite({
    $core.String? iD,
  }) {
    final result = FavoritesAction_Favorite._();
    if (iD != null) result.iD = iD;
    return result;
  }

  FavoritesAction_Favorite._();

  factory FavoritesAction_Favorite.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      FavoritesAction_Favorite()..mergeFromBuffer(data, registry);
  factory FavoritesAction_Favorite.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      FavoritesAction_Favorite()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'FavoritesAction.Favorite',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufSyncAction'),
      createEmptyInstance: FavoritesAction_Favorite.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'ID', protoName: 'ID')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  FavoritesAction_Favorite clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  FavoritesAction_Favorite copyWith(
          void Function(FavoritesAction_Favorite) updates) =>
      super.copyWith((message) => updates(message as FavoritesAction_Favorite))
          as FavoritesAction_Favorite;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use FavoritesAction_Favorite() / FavoritesAction_Favorite.new instead')
  static FavoritesAction_Favorite create() => FavoritesAction_Favorite._();
  static $pb.GeneratedMessage $_createMessage() => FavoritesAction_Favorite._();
  @$core.override
  FavoritesAction_Favorite createEmptyInstance() =>
      FavoritesAction_Favorite._();
  @$core.pragma('dart2js:noInline')
  static FavoritesAction_Favorite getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<FavoritesAction_Favorite>(
          FavoritesAction_Favorite.$_createMessage);
  static FavoritesAction_Favorite? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get iD => $_getSZ(0);
  @$pb.TagNumber(1)
  set iD($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasID() => $_has(0);
  @$pb.TagNumber(1)
  void clearID() => $_clearField(1);
}

class FavoritesAction extends $pb.GeneratedMessage {
  factory FavoritesAction({
    $core.Iterable<FavoritesAction_Favorite>? favorites,
  }) {
    final result = FavoritesAction._();
    if (favorites != null) result.favorites.addAll(favorites);
    return result;
  }

  FavoritesAction._();

  factory FavoritesAction.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      FavoritesAction()..mergeFromBuffer(data, registry);
  factory FavoritesAction.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      FavoritesAction()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'FavoritesAction',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufSyncAction'),
      createEmptyInstance: FavoritesAction.$_createMessage)
    ..pPM<FavoritesAction_Favorite>(1, _omitFieldNames ? '' : 'favorites',
        subBuilder: FavoritesAction_Favorite.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  FavoritesAction clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  FavoritesAction copyWith(void Function(FavoritesAction) updates) =>
      super.copyWith((message) => updates(message as FavoritesAction))
          as FavoritesAction;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use FavoritesAction() / FavoritesAction.new instead')
  static FavoritesAction create() => FavoritesAction._();
  static $pb.GeneratedMessage $_createMessage() => FavoritesAction._();
  @$core.override
  FavoritesAction createEmptyInstance() => FavoritesAction._();
  @$core.pragma('dart2js:noInline')
  static FavoritesAction getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<FavoritesAction>(
          FavoritesAction.$_createMessage);
  static FavoritesAction? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<FavoritesAction_Favorite> get favorites => $_getList(0);
}

class PrivacySettingChannelsPersonalisedRecommendationAction
    extends $pb.GeneratedMessage {
  factory PrivacySettingChannelsPersonalisedRecommendationAction({
    $core.bool? isUserOptedOut,
  }) {
    final result = PrivacySettingChannelsPersonalisedRecommendationAction._();
    if (isUserOptedOut != null) result.isUserOptedOut = isUserOptedOut;
    return result;
  }

  PrivacySettingChannelsPersonalisedRecommendationAction._();

  factory PrivacySettingChannelsPersonalisedRecommendationAction.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PrivacySettingChannelsPersonalisedRecommendationAction()
        ..mergeFromBuffer(data, registry);
  factory PrivacySettingChannelsPersonalisedRecommendationAction.fromJson(
          $core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PrivacySettingChannelsPersonalisedRecommendationAction()
        ..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames
          ? ''
          : 'PrivacySettingChannelsPersonalisedRecommendationAction',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufSyncAction'),
      createEmptyInstance:
          PrivacySettingChannelsPersonalisedRecommendationAction
              .$_createMessage)
    ..aOB(1, _omitFieldNames ? '' : 'isUserOptedOut',
        protoName: 'isUserOptedOut')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PrivacySettingChannelsPersonalisedRecommendationAction clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PrivacySettingChannelsPersonalisedRecommendationAction copyWith(
          void Function(PrivacySettingChannelsPersonalisedRecommendationAction)
              updates) =>
      super.copyWith((message) => updates(message
              as PrivacySettingChannelsPersonalisedRecommendationAction))
          as PrivacySettingChannelsPersonalisedRecommendationAction;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use PrivacySettingChannelsPersonalisedRecommendationAction() / PrivacySettingChannelsPersonalisedRecommendationAction.new instead')
  static PrivacySettingChannelsPersonalisedRecommendationAction create() =>
      PrivacySettingChannelsPersonalisedRecommendationAction._();
  static $pb.GeneratedMessage $_createMessage() =>
      PrivacySettingChannelsPersonalisedRecommendationAction._();
  @$core.override
  PrivacySettingChannelsPersonalisedRecommendationAction
      createEmptyInstance() =>
          PrivacySettingChannelsPersonalisedRecommendationAction._();
  @$core.pragma('dart2js:noInline')
  static PrivacySettingChannelsPersonalisedRecommendationAction getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<
              PrivacySettingChannelsPersonalisedRecommendationAction>(
          PrivacySettingChannelsPersonalisedRecommendationAction
              .$_createMessage);
  static PrivacySettingChannelsPersonalisedRecommendationAction?
      _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get isUserOptedOut => $_getBF(0);
  @$pb.TagNumber(1)
  set isUserOptedOut($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasIsUserOptedOut() => $_has(0);
  @$pb.TagNumber(1)
  void clearIsUserOptedOut() => $_clearField(1);
}

class PrivacySettingDisableLinkPreviewsAction extends $pb.GeneratedMessage {
  factory PrivacySettingDisableLinkPreviewsAction({
    $core.bool? isPreviewsDisabled,
  }) {
    final result = PrivacySettingDisableLinkPreviewsAction._();
    if (isPreviewsDisabled != null)
      result.isPreviewsDisabled = isPreviewsDisabled;
    return result;
  }

  PrivacySettingDisableLinkPreviewsAction._();

  factory PrivacySettingDisableLinkPreviewsAction.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PrivacySettingDisableLinkPreviewsAction()
        ..mergeFromBuffer(data, registry);
  factory PrivacySettingDisableLinkPreviewsAction.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PrivacySettingDisableLinkPreviewsAction()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PrivacySettingDisableLinkPreviewsAction',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufSyncAction'),
      createEmptyInstance:
          PrivacySettingDisableLinkPreviewsAction.$_createMessage)
    ..aOB(1, _omitFieldNames ? '' : 'isPreviewsDisabled',
        protoName: 'isPreviewsDisabled')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PrivacySettingDisableLinkPreviewsAction clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PrivacySettingDisableLinkPreviewsAction copyWith(
          void Function(PrivacySettingDisableLinkPreviewsAction) updates) =>
      super.copyWith((message) =>
              updates(message as PrivacySettingDisableLinkPreviewsAction))
          as PrivacySettingDisableLinkPreviewsAction;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use PrivacySettingDisableLinkPreviewsAction() / PrivacySettingDisableLinkPreviewsAction.new instead')
  static PrivacySettingDisableLinkPreviewsAction create() =>
      PrivacySettingDisableLinkPreviewsAction._();
  static $pb.GeneratedMessage $_createMessage() =>
      PrivacySettingDisableLinkPreviewsAction._();
  @$core.override
  PrivacySettingDisableLinkPreviewsAction createEmptyInstance() =>
      PrivacySettingDisableLinkPreviewsAction._();
  @$core.pragma('dart2js:noInline')
  static PrivacySettingDisableLinkPreviewsAction getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<
              PrivacySettingDisableLinkPreviewsAction>(
          PrivacySettingDisableLinkPreviewsAction.$_createMessage);
  static PrivacySettingDisableLinkPreviewsAction? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get isPreviewsDisabled => $_getBF(0);
  @$pb.TagNumber(1)
  set isPreviewsDisabled($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasIsPreviewsDisabled() => $_has(0);
  @$pb.TagNumber(1)
  void clearIsPreviewsDisabled() => $_clearField(1);
}

class WamoUserIdentifierAction extends $pb.GeneratedMessage {
  factory WamoUserIdentifierAction({
    $core.String? identifier,
  }) {
    final result = WamoUserIdentifierAction._();
    if (identifier != null) result.identifier = identifier;
    return result;
  }

  WamoUserIdentifierAction._();

  factory WamoUserIdentifierAction.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      WamoUserIdentifierAction()..mergeFromBuffer(data, registry);
  factory WamoUserIdentifierAction.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      WamoUserIdentifierAction()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'WamoUserIdentifierAction',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufSyncAction'),
      createEmptyInstance: WamoUserIdentifierAction.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'identifier')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  WamoUserIdentifierAction clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  WamoUserIdentifierAction copyWith(
          void Function(WamoUserIdentifierAction) updates) =>
      super.copyWith((message) => updates(message as WamoUserIdentifierAction))
          as WamoUserIdentifierAction;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use WamoUserIdentifierAction() / WamoUserIdentifierAction.new instead')
  static WamoUserIdentifierAction create() => WamoUserIdentifierAction._();
  static $pb.GeneratedMessage $_createMessage() => WamoUserIdentifierAction._();
  @$core.override
  WamoUserIdentifierAction createEmptyInstance() =>
      WamoUserIdentifierAction._();
  @$core.pragma('dart2js:noInline')
  static WamoUserIdentifierAction getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<WamoUserIdentifierAction>(
          WamoUserIdentifierAction.$_createMessage);
  static WamoUserIdentifierAction? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get identifier => $_getSZ(0);
  @$pb.TagNumber(1)
  set identifier($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasIdentifier() => $_has(0);
  @$pb.TagNumber(1)
  void clearIdentifier() => $_clearField(1);
}

class BubbleLockMessageAction extends $pb.GeneratedMessage {
  factory BubbleLockMessageAction({
    $core.bool? locked,
  }) {
    final result = BubbleLockMessageAction._();
    if (locked != null) result.locked = locked;
    return result;
  }

  BubbleLockMessageAction._();

  factory BubbleLockMessageAction.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BubbleLockMessageAction()..mergeFromBuffer(data, registry);
  factory BubbleLockMessageAction.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BubbleLockMessageAction()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'BubbleLockMessageAction',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufSyncAction'),
      createEmptyInstance: BubbleLockMessageAction.$_createMessage)
    ..aOB(1, _omitFieldNames ? '' : 'locked')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BubbleLockMessageAction clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BubbleLockMessageAction copyWith(
          void Function(BubbleLockMessageAction) updates) =>
      super.copyWith((message) => updates(message as BubbleLockMessageAction))
          as BubbleLockMessageAction;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use BubbleLockMessageAction() / BubbleLockMessageAction.new instead')
  static BubbleLockMessageAction create() => BubbleLockMessageAction._();
  static $pb.GeneratedMessage $_createMessage() => BubbleLockMessageAction._();
  @$core.override
  BubbleLockMessageAction createEmptyInstance() => BubbleLockMessageAction._();
  @$core.pragma('dart2js:noInline')
  static BubbleLockMessageAction getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<BubbleLockMessageAction>(
          BubbleLockMessageAction.$_createMessage);
  static BubbleLockMessageAction? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get locked => $_getBF(0);
  @$pb.TagNumber(1)
  set locked($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasLocked() => $_has(0);
  @$pb.TagNumber(1)
  void clearLocked() => $_clearField(1);
}

class LockChatAction extends $pb.GeneratedMessage {
  factory LockChatAction({
    $core.bool? locked,
  }) {
    final result = LockChatAction._();
    if (locked != null) result.locked = locked;
    return result;
  }

  LockChatAction._();

  factory LockChatAction.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      LockChatAction()..mergeFromBuffer(data, registry);
  factory LockChatAction.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      LockChatAction()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'LockChatAction',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufSyncAction'),
      createEmptyInstance: LockChatAction.$_createMessage)
    ..aOB(1, _omitFieldNames ? '' : 'locked')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  LockChatAction clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  LockChatAction copyWith(void Function(LockChatAction) updates) =>
      super.copyWith((message) => updates(message as LockChatAction))
          as LockChatAction;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use LockChatAction() / LockChatAction.new instead')
  static LockChatAction create() => LockChatAction._();
  static $pb.GeneratedMessage $_createMessage() => LockChatAction._();
  @$core.override
  LockChatAction createEmptyInstance() => LockChatAction._();
  @$core.pragma('dart2js:noInline')
  static LockChatAction getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<LockChatAction>(
          LockChatAction.$_createMessage);
  static LockChatAction? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get locked => $_getBF(0);
  @$pb.TagNumber(1)
  set locked($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasLocked() => $_has(0);
  @$pb.TagNumber(1)
  void clearLocked() => $_clearField(1);
}

class CustomPaymentMethodsAction extends $pb.GeneratedMessage {
  factory CustomPaymentMethodsAction({
    $core.Iterable<CustomPaymentMethod>? customPaymentMethods,
  }) {
    final result = CustomPaymentMethodsAction._();
    if (customPaymentMethods != null)
      result.customPaymentMethods.addAll(customPaymentMethods);
    return result;
  }

  CustomPaymentMethodsAction._();

  factory CustomPaymentMethodsAction.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CustomPaymentMethodsAction()..mergeFromBuffer(data, registry);
  factory CustomPaymentMethodsAction.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CustomPaymentMethodsAction()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CustomPaymentMethodsAction',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufSyncAction'),
      createEmptyInstance: CustomPaymentMethodsAction.$_createMessage)
    ..pPM<CustomPaymentMethod>(1, _omitFieldNames ? '' : 'customPaymentMethods',
        protoName: 'customPaymentMethods',
        subBuilder: CustomPaymentMethod.$_createMessage);

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CustomPaymentMethodsAction clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CustomPaymentMethodsAction copyWith(
          void Function(CustomPaymentMethodsAction) updates) =>
      super.copyWith(
              (message) => updates(message as CustomPaymentMethodsAction))
          as CustomPaymentMethodsAction;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use CustomPaymentMethodsAction() / CustomPaymentMethodsAction.new instead')
  static CustomPaymentMethodsAction create() => CustomPaymentMethodsAction._();
  static $pb.GeneratedMessage $_createMessage() =>
      CustomPaymentMethodsAction._();
  @$core.override
  CustomPaymentMethodsAction createEmptyInstance() =>
      CustomPaymentMethodsAction._();
  @$core.pragma('dart2js:noInline')
  static CustomPaymentMethodsAction getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<CustomPaymentMethodsAction>(
          CustomPaymentMethodsAction.$_createMessage);
  static CustomPaymentMethodsAction? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<CustomPaymentMethod> get customPaymentMethods => $_getList(0);
}

class CustomPaymentMethod extends $pb.GeneratedMessage {
  factory CustomPaymentMethod({
    $core.String? credentialID,
    $core.String? country,
    $core.String? type,
    $core.Iterable<CustomPaymentMethodMetadata>? metadata,
  }) {
    final result = CustomPaymentMethod._();
    if (credentialID != null) result.credentialID = credentialID;
    if (country != null) result.country = country;
    if (type != null) result.type = type;
    if (metadata != null) result.metadata.addAll(metadata);
    return result;
  }

  CustomPaymentMethod._();

  factory CustomPaymentMethod.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CustomPaymentMethod()..mergeFromBuffer(data, registry);
  factory CustomPaymentMethod.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CustomPaymentMethod()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CustomPaymentMethod',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufSyncAction'),
      createEmptyInstance: CustomPaymentMethod.$_createMessage)
    ..aQS(1, _omitFieldNames ? '' : 'credentialID', protoName: 'credentialID')
    ..aQS(2, _omitFieldNames ? '' : 'country')
    ..aQS(3, _omitFieldNames ? '' : 'type')
    ..pPM<CustomPaymentMethodMetadata>(4, _omitFieldNames ? '' : 'metadata',
        subBuilder: CustomPaymentMethodMetadata.$_createMessage);

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CustomPaymentMethod clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CustomPaymentMethod copyWith(void Function(CustomPaymentMethod) updates) =>
      super.copyWith((message) => updates(message as CustomPaymentMethod))
          as CustomPaymentMethod;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core
      .Deprecated('Use CustomPaymentMethod() / CustomPaymentMethod.new instead')
  static CustomPaymentMethod create() => CustomPaymentMethod._();
  static $pb.GeneratedMessage $_createMessage() => CustomPaymentMethod._();
  @$core.override
  CustomPaymentMethod createEmptyInstance() => CustomPaymentMethod._();
  @$core.pragma('dart2js:noInline')
  static CustomPaymentMethod getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<CustomPaymentMethod>(
          CustomPaymentMethod.$_createMessage);
  static CustomPaymentMethod? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get credentialID => $_getSZ(0);
  @$pb.TagNumber(1)
  set credentialID($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasCredentialID() => $_has(0);
  @$pb.TagNumber(1)
  void clearCredentialID() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get country => $_getSZ(1);
  @$pb.TagNumber(2)
  set country($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasCountry() => $_has(1);
  @$pb.TagNumber(2)
  void clearCountry() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get type => $_getSZ(2);
  @$pb.TagNumber(3)
  set type($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasType() => $_has(2);
  @$pb.TagNumber(3)
  void clearType() => $_clearField(3);

  @$pb.TagNumber(4)
  $pb.PbList<CustomPaymentMethodMetadata> get metadata => $_getList(3);
}

class CustomPaymentMethodMetadata extends $pb.GeneratedMessage {
  factory CustomPaymentMethodMetadata({
    $core.String? key,
    $core.String? value,
  }) {
    final result = CustomPaymentMethodMetadata._();
    if (key != null) result.key = key;
    if (value != null) result.value = value;
    return result;
  }

  CustomPaymentMethodMetadata._();

  factory CustomPaymentMethodMetadata.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CustomPaymentMethodMetadata()..mergeFromBuffer(data, registry);
  factory CustomPaymentMethodMetadata.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CustomPaymentMethodMetadata()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CustomPaymentMethodMetadata',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufSyncAction'),
      createEmptyInstance: CustomPaymentMethodMetadata.$_createMessage)
    ..aQS(1, _omitFieldNames ? '' : 'key')
    ..aQS(2, _omitFieldNames ? '' : 'value');

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CustomPaymentMethodMetadata clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CustomPaymentMethodMetadata copyWith(
          void Function(CustomPaymentMethodMetadata) updates) =>
      super.copyWith(
              (message) => updates(message as CustomPaymentMethodMetadata))
          as CustomPaymentMethodMetadata;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use CustomPaymentMethodMetadata() / CustomPaymentMethodMetadata.new instead')
  static CustomPaymentMethodMetadata create() =>
      CustomPaymentMethodMetadata._();
  static $pb.GeneratedMessage $_createMessage() =>
      CustomPaymentMethodMetadata._();
  @$core.override
  CustomPaymentMethodMetadata createEmptyInstance() =>
      CustomPaymentMethodMetadata._();
  @$core.pragma('dart2js:noInline')
  static CustomPaymentMethodMetadata getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<CustomPaymentMethodMetadata>(
          CustomPaymentMethodMetadata.$_createMessage);
  static CustomPaymentMethodMetadata? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get key => $_getSZ(0);
  @$pb.TagNumber(1)
  set key($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasKey() => $_has(0);
  @$pb.TagNumber(1)
  void clearKey() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get value => $_getSZ(1);
  @$pb.TagNumber(2)
  set value($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasValue() => $_has(1);
  @$pb.TagNumber(2)
  void clearValue() => $_clearField(2);
}

class PaymentInfoAction extends $pb.GeneratedMessage {
  factory PaymentInfoAction({
    $core.String? cpi,
  }) {
    final result = PaymentInfoAction._();
    if (cpi != null) result.cpi = cpi;
    return result;
  }

  PaymentInfoAction._();

  factory PaymentInfoAction.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PaymentInfoAction()..mergeFromBuffer(data, registry);
  factory PaymentInfoAction.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PaymentInfoAction()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PaymentInfoAction',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufSyncAction'),
      createEmptyInstance: PaymentInfoAction.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'cpi')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PaymentInfoAction clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PaymentInfoAction copyWith(void Function(PaymentInfoAction) updates) =>
      super.copyWith((message) => updates(message as PaymentInfoAction))
          as PaymentInfoAction;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use PaymentInfoAction() / PaymentInfoAction.new instead')
  static PaymentInfoAction create() => PaymentInfoAction._();
  static $pb.GeneratedMessage $_createMessage() => PaymentInfoAction._();
  @$core.override
  PaymentInfoAction createEmptyInstance() => PaymentInfoAction._();
  @$core.pragma('dart2js:noInline')
  static PaymentInfoAction getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<PaymentInfoAction>(
          PaymentInfoAction.$_createMessage);
  static PaymentInfoAction? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get cpi => $_getSZ(0);
  @$pb.TagNumber(1)
  set cpi($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasCpi() => $_has(0);
  @$pb.TagNumber(1)
  void clearCpi() => $_clearField(1);
}

class LabelReorderingAction extends $pb.GeneratedMessage {
  factory LabelReorderingAction({
    $core.Iterable<$core.int>? sortedLabelIDs,
  }) {
    final result = LabelReorderingAction._();
    if (sortedLabelIDs != null) result.sortedLabelIDs.addAll(sortedLabelIDs);
    return result;
  }

  LabelReorderingAction._();

  factory LabelReorderingAction.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      LabelReorderingAction()..mergeFromBuffer(data, registry);
  factory LabelReorderingAction.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      LabelReorderingAction()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'LabelReorderingAction',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufSyncAction'),
      createEmptyInstance: LabelReorderingAction.$_createMessage)
    ..p<$core.int>(
        1, _omitFieldNames ? '' : 'sortedLabelIDs', $pb.PbFieldType.P3,
        protoName: 'sortedLabelIDs')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  LabelReorderingAction clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  LabelReorderingAction copyWith(
          void Function(LabelReorderingAction) updates) =>
      super.copyWith((message) => updates(message as LabelReorderingAction))
          as LabelReorderingAction;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use LabelReorderingAction() / LabelReorderingAction.new instead')
  static LabelReorderingAction create() => LabelReorderingAction._();
  static $pb.GeneratedMessage $_createMessage() => LabelReorderingAction._();
  @$core.override
  LabelReorderingAction createEmptyInstance() => LabelReorderingAction._();
  @$core.pragma('dart2js:noInline')
  static LabelReorderingAction getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<LabelReorderingAction>(
          LabelReorderingAction.$_createMessage);
  static LabelReorderingAction? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<$core.int> get sortedLabelIDs => $_getList(0);
}

class DeleteIndividualCallLogAction extends $pb.GeneratedMessage {
  factory DeleteIndividualCallLogAction({
    $core.String? peerJID,
    $core.bool? isIncoming,
  }) {
    final result = DeleteIndividualCallLogAction._();
    if (peerJID != null) result.peerJID = peerJID;
    if (isIncoming != null) result.isIncoming = isIncoming;
    return result;
  }

  DeleteIndividualCallLogAction._();

  factory DeleteIndividualCallLogAction.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeleteIndividualCallLogAction()..mergeFromBuffer(data, registry);
  factory DeleteIndividualCallLogAction.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeleteIndividualCallLogAction()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DeleteIndividualCallLogAction',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufSyncAction'),
      createEmptyInstance: DeleteIndividualCallLogAction.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'peerJID', protoName: 'peerJID')
    ..aOB(2, _omitFieldNames ? '' : 'isIncoming', protoName: 'isIncoming')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeleteIndividualCallLogAction clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeleteIndividualCallLogAction copyWith(
          void Function(DeleteIndividualCallLogAction) updates) =>
      super.copyWith(
              (message) => updates(message as DeleteIndividualCallLogAction))
          as DeleteIndividualCallLogAction;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use DeleteIndividualCallLogAction() / DeleteIndividualCallLogAction.new instead')
  static DeleteIndividualCallLogAction create() =>
      DeleteIndividualCallLogAction._();
  static $pb.GeneratedMessage $_createMessage() =>
      DeleteIndividualCallLogAction._();
  @$core.override
  DeleteIndividualCallLogAction createEmptyInstance() =>
      DeleteIndividualCallLogAction._();
  @$core.pragma('dart2js:noInline')
  static DeleteIndividualCallLogAction getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<DeleteIndividualCallLogAction>(
          DeleteIndividualCallLogAction.$_createMessage);
  static DeleteIndividualCallLogAction? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get peerJID => $_getSZ(0);
  @$pb.TagNumber(1)
  set peerJID($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasPeerJID() => $_has(0);
  @$pb.TagNumber(1)
  void clearPeerJID() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.bool get isIncoming => $_getBF(1);
  @$pb.TagNumber(2)
  set isIncoming($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasIsIncoming() => $_has(1);
  @$pb.TagNumber(2)
  void clearIsIncoming() => $_clearField(2);
}

class BotWelcomeRequestAction extends $pb.GeneratedMessage {
  factory BotWelcomeRequestAction({
    $core.bool? isSent,
  }) {
    final result = BotWelcomeRequestAction._();
    if (isSent != null) result.isSent = isSent;
    return result;
  }

  BotWelcomeRequestAction._();

  factory BotWelcomeRequestAction.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BotWelcomeRequestAction()..mergeFromBuffer(data, registry);
  factory BotWelcomeRequestAction.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BotWelcomeRequestAction()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'BotWelcomeRequestAction',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufSyncAction'),
      createEmptyInstance: BotWelcomeRequestAction.$_createMessage)
    ..aOB(1, _omitFieldNames ? '' : 'isSent', protoName: 'isSent')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BotWelcomeRequestAction clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BotWelcomeRequestAction copyWith(
          void Function(BotWelcomeRequestAction) updates) =>
      super.copyWith((message) => updates(message as BotWelcomeRequestAction))
          as BotWelcomeRequestAction;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use BotWelcomeRequestAction() / BotWelcomeRequestAction.new instead')
  static BotWelcomeRequestAction create() => BotWelcomeRequestAction._();
  static $pb.GeneratedMessage $_createMessage() => BotWelcomeRequestAction._();
  @$core.override
  BotWelcomeRequestAction createEmptyInstance() => BotWelcomeRequestAction._();
  @$core.pragma('dart2js:noInline')
  static BotWelcomeRequestAction getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<BotWelcomeRequestAction>(
          BotWelcomeRequestAction.$_createMessage);
  static BotWelcomeRequestAction? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get isSent => $_getBF(0);
  @$pb.TagNumber(1)
  set isSent($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasIsSent() => $_has(0);
  @$pb.TagNumber(1)
  void clearIsSent() => $_clearField(1);
}

class NewsletterSavedInterestsAction extends $pb.GeneratedMessage {
  factory NewsletterSavedInterestsAction({
    $core.String? newsletterSavedInterests,
  }) {
    final result = NewsletterSavedInterestsAction._();
    if (newsletterSavedInterests != null)
      result.newsletterSavedInterests = newsletterSavedInterests;
    return result;
  }

  NewsletterSavedInterestsAction._();

  factory NewsletterSavedInterestsAction.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      NewsletterSavedInterestsAction()..mergeFromBuffer(data, registry);
  factory NewsletterSavedInterestsAction.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      NewsletterSavedInterestsAction()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'NewsletterSavedInterestsAction',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufSyncAction'),
      createEmptyInstance: NewsletterSavedInterestsAction.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'newsletterSavedInterests',
        protoName: 'newsletterSavedInterests')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  NewsletterSavedInterestsAction clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  NewsletterSavedInterestsAction copyWith(
          void Function(NewsletterSavedInterestsAction) updates) =>
      super.copyWith(
              (message) => updates(message as NewsletterSavedInterestsAction))
          as NewsletterSavedInterestsAction;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use NewsletterSavedInterestsAction() / NewsletterSavedInterestsAction.new instead')
  static NewsletterSavedInterestsAction create() =>
      NewsletterSavedInterestsAction._();
  static $pb.GeneratedMessage $_createMessage() =>
      NewsletterSavedInterestsAction._();
  @$core.override
  NewsletterSavedInterestsAction createEmptyInstance() =>
      NewsletterSavedInterestsAction._();
  @$core.pragma('dart2js:noInline')
  static NewsletterSavedInterestsAction getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<NewsletterSavedInterestsAction>(
          NewsletterSavedInterestsAction.$_createMessage);
  static NewsletterSavedInterestsAction? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get newsletterSavedInterests => $_getSZ(0);
  @$pb.TagNumber(1)
  set newsletterSavedInterests($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasNewsletterSavedInterests() => $_has(0);
  @$pb.TagNumber(1)
  void clearNewsletterSavedInterests() => $_clearField(1);
}

class MusicUserIdAction extends $pb.GeneratedMessage {
  factory MusicUserIdAction({
    $core.String? musicUserID,
  }) {
    final result = MusicUserIdAction._();
    if (musicUserID != null) result.musicUserID = musicUserID;
    return result;
  }

  MusicUserIdAction._();

  factory MusicUserIdAction.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      MusicUserIdAction()..mergeFromBuffer(data, registry);
  factory MusicUserIdAction.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      MusicUserIdAction()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'MusicUserIdAction',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufSyncAction'),
      createEmptyInstance: MusicUserIdAction.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'musicUserID', protoName: 'musicUserID')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  MusicUserIdAction clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  MusicUserIdAction copyWith(void Function(MusicUserIdAction) updates) =>
      super.copyWith((message) => updates(message as MusicUserIdAction))
          as MusicUserIdAction;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use MusicUserIdAction() / MusicUserIdAction.new instead')
  static MusicUserIdAction create() => MusicUserIdAction._();
  static $pb.GeneratedMessage $_createMessage() => MusicUserIdAction._();
  @$core.override
  MusicUserIdAction createEmptyInstance() => MusicUserIdAction._();
  @$core.pragma('dart2js:noInline')
  static MusicUserIdAction getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<MusicUserIdAction>(
          MusicUserIdAction.$_createMessage);
  static MusicUserIdAction? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get musicUserID => $_getSZ(0);
  @$pb.TagNumber(1)
  set musicUserID($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasMusicUserID() => $_has(0);
  @$pb.TagNumber(1)
  void clearMusicUserID() => $_clearField(1);
}

class UGCBot extends $pb.GeneratedMessage {
  factory UGCBot({
    $core.List<$core.int>? definition,
  }) {
    final result = UGCBot._();
    if (definition != null) result.definition = definition;
    return result;
  }

  UGCBot._();

  factory UGCBot.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UGCBot()..mergeFromBuffer(data, registry);
  factory UGCBot.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UGCBot()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UGCBot',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufSyncAction'),
      createEmptyInstance: UGCBot.$_createMessage)
    ..a<$core.List<$core.int>>(
        1, _omitFieldNames ? '' : 'definition', $pb.PbFieldType.OY)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UGCBot clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UGCBot copyWith(void Function(UGCBot) updates) =>
      super.copyWith((message) => updates(message as UGCBot)) as UGCBot;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use UGCBot() / UGCBot.new instead')
  static UGCBot create() => UGCBot._();
  static $pb.GeneratedMessage $_createMessage() => UGCBot._();
  @$core.override
  UGCBot createEmptyInstance() => UGCBot._();
  @$core.pragma('dart2js:noInline')
  static UGCBot getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<UGCBot>(UGCBot.$_createMessage);
  static UGCBot? _defaultInstance;

  @$pb.TagNumber(1)
  $core.List<$core.int> get definition => $_getN(0);
  @$pb.TagNumber(1)
  set definition($core.List<$core.int> value) => $_setBytes(0, value);
  @$pb.TagNumber(1)
  $core.bool hasDefinition() => $_has(0);
  @$pb.TagNumber(1)
  void clearDefinition() => $_clearField(1);
}

class CallLogAction extends $pb.GeneratedMessage {
  factory CallLogAction({
    CallLogRecord? callLogRecord,
  }) {
    final result = CallLogAction._();
    if (callLogRecord != null) result.callLogRecord = callLogRecord;
    return result;
  }

  CallLogAction._();

  factory CallLogAction.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CallLogAction()..mergeFromBuffer(data, registry);
  factory CallLogAction.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CallLogAction()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CallLogAction',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufSyncAction'),
      createEmptyInstance: CallLogAction.$_createMessage)
    ..aOM<CallLogRecord>(1, _omitFieldNames ? '' : 'callLogRecord',
        protoName: 'callLogRecord', subBuilder: CallLogRecord.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CallLogAction clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CallLogAction copyWith(void Function(CallLogAction) updates) =>
      super.copyWith((message) => updates(message as CallLogAction))
          as CallLogAction;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use CallLogAction() / CallLogAction.new instead')
  static CallLogAction create() => CallLogAction._();
  static $pb.GeneratedMessage $_createMessage() => CallLogAction._();
  @$core.override
  CallLogAction createEmptyInstance() => CallLogAction._();
  @$core.pragma('dart2js:noInline')
  static CallLogAction getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<CallLogAction>(
          CallLogAction.$_createMessage);
  static CallLogAction? _defaultInstance;

  @$pb.TagNumber(1)
  CallLogRecord get callLogRecord => $_getN(0);
  @$pb.TagNumber(1)
  set callLogRecord(CallLogRecord value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasCallLogRecord() => $_has(0);
  @$pb.TagNumber(1)
  void clearCallLogRecord() => $_clearField(1);
  @$pb.TagNumber(1)
  CallLogRecord ensureCallLogRecord() => $_ensure(0);
}

class PrivacySettingRelayAllCalls extends $pb.GeneratedMessage {
  factory PrivacySettingRelayAllCalls({
    $core.bool? isEnabled,
  }) {
    final result = PrivacySettingRelayAllCalls._();
    if (isEnabled != null) result.isEnabled = isEnabled;
    return result;
  }

  PrivacySettingRelayAllCalls._();

  factory PrivacySettingRelayAllCalls.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PrivacySettingRelayAllCalls()..mergeFromBuffer(data, registry);
  factory PrivacySettingRelayAllCalls.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PrivacySettingRelayAllCalls()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PrivacySettingRelayAllCalls',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufSyncAction'),
      createEmptyInstance: PrivacySettingRelayAllCalls.$_createMessage)
    ..aOB(1, _omitFieldNames ? '' : 'isEnabled', protoName: 'isEnabled')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PrivacySettingRelayAllCalls clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PrivacySettingRelayAllCalls copyWith(
          void Function(PrivacySettingRelayAllCalls) updates) =>
      super.copyWith(
              (message) => updates(message as PrivacySettingRelayAllCalls))
          as PrivacySettingRelayAllCalls;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use PrivacySettingRelayAllCalls() / PrivacySettingRelayAllCalls.new instead')
  static PrivacySettingRelayAllCalls create() =>
      PrivacySettingRelayAllCalls._();
  static $pb.GeneratedMessage $_createMessage() =>
      PrivacySettingRelayAllCalls._();
  @$core.override
  PrivacySettingRelayAllCalls createEmptyInstance() =>
      PrivacySettingRelayAllCalls._();
  @$core.pragma('dart2js:noInline')
  static PrivacySettingRelayAllCalls getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<PrivacySettingRelayAllCalls>(
          PrivacySettingRelayAllCalls.$_createMessage);
  static PrivacySettingRelayAllCalls? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get isEnabled => $_getBF(0);
  @$pb.TagNumber(1)
  set isEnabled($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasIsEnabled() => $_has(0);
  @$pb.TagNumber(1)
  void clearIsEnabled() => $_clearField(1);
}

class DetectedOutcomesStatusAction extends $pb.GeneratedMessage {
  factory DetectedOutcomesStatusAction({
    $core.bool? isEnabled,
  }) {
    final result = DetectedOutcomesStatusAction._();
    if (isEnabled != null) result.isEnabled = isEnabled;
    return result;
  }

  DetectedOutcomesStatusAction._();

  factory DetectedOutcomesStatusAction.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DetectedOutcomesStatusAction()..mergeFromBuffer(data, registry);
  factory DetectedOutcomesStatusAction.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DetectedOutcomesStatusAction()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DetectedOutcomesStatusAction',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufSyncAction'),
      createEmptyInstance: DetectedOutcomesStatusAction.$_createMessage)
    ..aOB(1, _omitFieldNames ? '' : 'isEnabled', protoName: 'isEnabled')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DetectedOutcomesStatusAction clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DetectedOutcomesStatusAction copyWith(
          void Function(DetectedOutcomesStatusAction) updates) =>
      super.copyWith(
              (message) => updates(message as DetectedOutcomesStatusAction))
          as DetectedOutcomesStatusAction;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use DetectedOutcomesStatusAction() / DetectedOutcomesStatusAction.new instead')
  static DetectedOutcomesStatusAction create() =>
      DetectedOutcomesStatusAction._();
  static $pb.GeneratedMessage $_createMessage() =>
      DetectedOutcomesStatusAction._();
  @$core.override
  DetectedOutcomesStatusAction createEmptyInstance() =>
      DetectedOutcomesStatusAction._();
  @$core.pragma('dart2js:noInline')
  static DetectedOutcomesStatusAction getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<DetectedOutcomesStatusAction>(
          DetectedOutcomesStatusAction.$_createMessage);
  static DetectedOutcomesStatusAction? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get isEnabled => $_getBF(0);
  @$pb.TagNumber(1)
  set isEnabled($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasIsEnabled() => $_has(0);
  @$pb.TagNumber(1)
  void clearIsEnabled() => $_clearField(1);
}

class ExternalWebBetaAction extends $pb.GeneratedMessage {
  factory ExternalWebBetaAction({
    $core.bool? isOptIn,
  }) {
    final result = ExternalWebBetaAction._();
    if (isOptIn != null) result.isOptIn = isOptIn;
    return result;
  }

  ExternalWebBetaAction._();

  factory ExternalWebBetaAction.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ExternalWebBetaAction()..mergeFromBuffer(data, registry);
  factory ExternalWebBetaAction.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ExternalWebBetaAction()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ExternalWebBetaAction',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufSyncAction'),
      createEmptyInstance: ExternalWebBetaAction.$_createMessage)
    ..aOB(1, _omitFieldNames ? '' : 'isOptIn', protoName: 'isOptIn')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ExternalWebBetaAction clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ExternalWebBetaAction copyWith(
          void Function(ExternalWebBetaAction) updates) =>
      super.copyWith((message) => updates(message as ExternalWebBetaAction))
          as ExternalWebBetaAction;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ExternalWebBetaAction() / ExternalWebBetaAction.new instead')
  static ExternalWebBetaAction create() => ExternalWebBetaAction._();
  static $pb.GeneratedMessage $_createMessage() => ExternalWebBetaAction._();
  @$core.override
  ExternalWebBetaAction createEmptyInstance() => ExternalWebBetaAction._();
  @$core.pragma('dart2js:noInline')
  static ExternalWebBetaAction getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ExternalWebBetaAction>(
          ExternalWebBetaAction.$_createMessage);
  static ExternalWebBetaAction? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get isOptIn => $_getBF(0);
  @$pb.TagNumber(1)
  set isOptIn($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasIsOptIn() => $_has(0);
  @$pb.TagNumber(1)
  void clearIsOptIn() => $_clearField(1);
}

class MarketingMessageBroadcastAction extends $pb.GeneratedMessage {
  factory MarketingMessageBroadcastAction({
    $core.int? repliedCount,
  }) {
    final result = MarketingMessageBroadcastAction._();
    if (repliedCount != null) result.repliedCount = repliedCount;
    return result;
  }

  MarketingMessageBroadcastAction._();

  factory MarketingMessageBroadcastAction.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      MarketingMessageBroadcastAction()..mergeFromBuffer(data, registry);
  factory MarketingMessageBroadcastAction.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      MarketingMessageBroadcastAction()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'MarketingMessageBroadcastAction',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufSyncAction'),
      createEmptyInstance: MarketingMessageBroadcastAction.$_createMessage)
    ..aI(1, _omitFieldNames ? '' : 'repliedCount', protoName: 'repliedCount')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  MarketingMessageBroadcastAction clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  MarketingMessageBroadcastAction copyWith(
          void Function(MarketingMessageBroadcastAction) updates) =>
      super.copyWith(
              (message) => updates(message as MarketingMessageBroadcastAction))
          as MarketingMessageBroadcastAction;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use MarketingMessageBroadcastAction() / MarketingMessageBroadcastAction.new instead')
  static MarketingMessageBroadcastAction create() =>
      MarketingMessageBroadcastAction._();
  static $pb.GeneratedMessage $_createMessage() =>
      MarketingMessageBroadcastAction._();
  @$core.override
  MarketingMessageBroadcastAction createEmptyInstance() =>
      MarketingMessageBroadcastAction._();
  @$core.pragma('dart2js:noInline')
  static MarketingMessageBroadcastAction getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<MarketingMessageBroadcastAction>(
          MarketingMessageBroadcastAction.$_createMessage);
  static MarketingMessageBroadcastAction? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get repliedCount => $_getIZ(0);
  @$pb.TagNumber(1)
  set repliedCount($core.int value) => $_setSignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasRepliedCount() => $_has(0);
  @$pb.TagNumber(1)
  void clearRepliedCount() => $_clearField(1);
}

class PnForLidChatAction extends $pb.GeneratedMessage {
  factory PnForLidChatAction({
    $core.String? pnJID,
  }) {
    final result = PnForLidChatAction._();
    if (pnJID != null) result.pnJID = pnJID;
    return result;
  }

  PnForLidChatAction._();

  factory PnForLidChatAction.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PnForLidChatAction()..mergeFromBuffer(data, registry);
  factory PnForLidChatAction.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PnForLidChatAction()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PnForLidChatAction',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufSyncAction'),
      createEmptyInstance: PnForLidChatAction.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'pnJID', protoName: 'pnJID')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PnForLidChatAction clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PnForLidChatAction copyWith(void Function(PnForLidChatAction) updates) =>
      super.copyWith((message) => updates(message as PnForLidChatAction))
          as PnForLidChatAction;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use PnForLidChatAction() / PnForLidChatAction.new instead')
  static PnForLidChatAction create() => PnForLidChatAction._();
  static $pb.GeneratedMessage $_createMessage() => PnForLidChatAction._();
  @$core.override
  PnForLidChatAction createEmptyInstance() => PnForLidChatAction._();
  @$core.pragma('dart2js:noInline')
  static PnForLidChatAction getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<PnForLidChatAction>(
          PnForLidChatAction.$_createMessage);
  static PnForLidChatAction? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get pnJID => $_getSZ(0);
  @$pb.TagNumber(1)
  set pnJID($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasPnJID() => $_has(0);
  @$pb.TagNumber(1)
  void clearPnJID() => $_clearField(1);
}

class ChatAssignmentOpenedStatusAction extends $pb.GeneratedMessage {
  factory ChatAssignmentOpenedStatusAction({
    $core.bool? chatOpened,
  }) {
    final result = ChatAssignmentOpenedStatusAction._();
    if (chatOpened != null) result.chatOpened = chatOpened;
    return result;
  }

  ChatAssignmentOpenedStatusAction._();

  factory ChatAssignmentOpenedStatusAction.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ChatAssignmentOpenedStatusAction()..mergeFromBuffer(data, registry);
  factory ChatAssignmentOpenedStatusAction.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ChatAssignmentOpenedStatusAction()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ChatAssignmentOpenedStatusAction',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufSyncAction'),
      createEmptyInstance: ChatAssignmentOpenedStatusAction.$_createMessage)
    ..aOB(1, _omitFieldNames ? '' : 'chatOpened', protoName: 'chatOpened')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ChatAssignmentOpenedStatusAction clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ChatAssignmentOpenedStatusAction copyWith(
          void Function(ChatAssignmentOpenedStatusAction) updates) =>
      super.copyWith(
              (message) => updates(message as ChatAssignmentOpenedStatusAction))
          as ChatAssignmentOpenedStatusAction;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ChatAssignmentOpenedStatusAction() / ChatAssignmentOpenedStatusAction.new instead')
  static ChatAssignmentOpenedStatusAction create() =>
      ChatAssignmentOpenedStatusAction._();
  static $pb.GeneratedMessage $_createMessage() =>
      ChatAssignmentOpenedStatusAction._();
  @$core.override
  ChatAssignmentOpenedStatusAction createEmptyInstance() =>
      ChatAssignmentOpenedStatusAction._();
  @$core.pragma('dart2js:noInline')
  static ChatAssignmentOpenedStatusAction getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ChatAssignmentOpenedStatusAction>(
          ChatAssignmentOpenedStatusAction.$_createMessage);
  static ChatAssignmentOpenedStatusAction? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get chatOpened => $_getBF(0);
  @$pb.TagNumber(1)
  set chatOpened($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasChatOpened() => $_has(0);
  @$pb.TagNumber(1)
  void clearChatOpened() => $_clearField(1);
}

class ChatAssignmentAction extends $pb.GeneratedMessage {
  factory ChatAssignmentAction({
    $core.String? deviceAgentID,
  }) {
    final result = ChatAssignmentAction._();
    if (deviceAgentID != null) result.deviceAgentID = deviceAgentID;
    return result;
  }

  ChatAssignmentAction._();

  factory ChatAssignmentAction.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ChatAssignmentAction()..mergeFromBuffer(data, registry);
  factory ChatAssignmentAction.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ChatAssignmentAction()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ChatAssignmentAction',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufSyncAction'),
      createEmptyInstance: ChatAssignmentAction.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'deviceAgentID', protoName: 'deviceAgentID')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ChatAssignmentAction clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ChatAssignmentAction copyWith(void Function(ChatAssignmentAction) updates) =>
      super.copyWith((message) => updates(message as ChatAssignmentAction))
          as ChatAssignmentAction;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ChatAssignmentAction() / ChatAssignmentAction.new instead')
  static ChatAssignmentAction create() => ChatAssignmentAction._();
  static $pb.GeneratedMessage $_createMessage() => ChatAssignmentAction._();
  @$core.override
  ChatAssignmentAction createEmptyInstance() => ChatAssignmentAction._();
  @$core.pragma('dart2js:noInline')
  static ChatAssignmentAction getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ChatAssignmentAction>(
          ChatAssignmentAction.$_createMessage);
  static ChatAssignmentAction? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get deviceAgentID => $_getSZ(0);
  @$pb.TagNumber(1)
  set deviceAgentID($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasDeviceAgentID() => $_has(0);
  @$pb.TagNumber(1)
  void clearDeviceAgentID() => $_clearField(1);
}

class StickerAction extends $pb.GeneratedMessage {
  factory StickerAction({
    $core.String? uRL,
    $core.List<$core.int>? fileEncSHA256,
    $core.List<$core.int>? mediaKey,
    $core.String? mimetype,
    $core.int? height,
    $core.int? width,
    $core.String? directPath,
    $fixnum.Int64? fileLength,
    $core.bool? isFavorite,
    $core.int? deviceIDHint,
    $core.bool? isLottie,
    $core.String? imageHash,
    $core.bool? isAvatarSticker,
    StickerAudio? audio,
  }) {
    final result = StickerAction._();
    if (uRL != null) result.uRL = uRL;
    if (fileEncSHA256 != null) result.fileEncSHA256 = fileEncSHA256;
    if (mediaKey != null) result.mediaKey = mediaKey;
    if (mimetype != null) result.mimetype = mimetype;
    if (height != null) result.height = height;
    if (width != null) result.width = width;
    if (directPath != null) result.directPath = directPath;
    if (fileLength != null) result.fileLength = fileLength;
    if (isFavorite != null) result.isFavorite = isFavorite;
    if (deviceIDHint != null) result.deviceIDHint = deviceIDHint;
    if (isLottie != null) result.isLottie = isLottie;
    if (imageHash != null) result.imageHash = imageHash;
    if (isAvatarSticker != null) result.isAvatarSticker = isAvatarSticker;
    if (audio != null) result.audio = audio;
    return result;
  }

  StickerAction._();

  factory StickerAction.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      StickerAction()..mergeFromBuffer(data, registry);
  factory StickerAction.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      StickerAction()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'StickerAction',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufSyncAction'),
      createEmptyInstance: StickerAction.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'URL', protoName: 'URL')
    ..a<$core.List<$core.int>>(
        2, _omitFieldNames ? '' : 'fileEncSHA256', $pb.PbFieldType.OY,
        protoName: 'fileEncSHA256')
    ..a<$core.List<$core.int>>(
        3, _omitFieldNames ? '' : 'mediaKey', $pb.PbFieldType.OY,
        protoName: 'mediaKey')
    ..aOS(4, _omitFieldNames ? '' : 'mimetype')
    ..aI(5, _omitFieldNames ? '' : 'height', fieldType: $pb.PbFieldType.OU3)
    ..aI(6, _omitFieldNames ? '' : 'width', fieldType: $pb.PbFieldType.OU3)
    ..aOS(7, _omitFieldNames ? '' : 'directPath', protoName: 'directPath')
    ..a<$fixnum.Int64>(
        8, _omitFieldNames ? '' : 'fileLength', $pb.PbFieldType.OU6,
        protoName: 'fileLength', defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOB(9, _omitFieldNames ? '' : 'isFavorite', protoName: 'isFavorite')
    ..aI(10, _omitFieldNames ? '' : 'deviceIDHint',
        protoName: 'deviceIDHint', fieldType: $pb.PbFieldType.OU3)
    ..aOB(11, _omitFieldNames ? '' : 'isLottie', protoName: 'isLottie')
    ..aOS(12, _omitFieldNames ? '' : 'imageHash', protoName: 'imageHash')
    ..aOB(13, _omitFieldNames ? '' : 'isAvatarSticker',
        protoName: 'isAvatarSticker')
    ..aOM<StickerAudio>(14, _omitFieldNames ? '' : 'audio',
        subBuilder: StickerAudio.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  StickerAction clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  StickerAction copyWith(void Function(StickerAction) updates) =>
      super.copyWith((message) => updates(message as StickerAction))
          as StickerAction;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use StickerAction() / StickerAction.new instead')
  static StickerAction create() => StickerAction._();
  static $pb.GeneratedMessage $_createMessage() => StickerAction._();
  @$core.override
  StickerAction createEmptyInstance() => StickerAction._();
  @$core.pragma('dart2js:noInline')
  static StickerAction getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<StickerAction>(
          StickerAction.$_createMessage);
  static StickerAction? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get uRL => $_getSZ(0);
  @$pb.TagNumber(1)
  set uRL($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasURL() => $_has(0);
  @$pb.TagNumber(1)
  void clearURL() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.List<$core.int> get fileEncSHA256 => $_getN(1);
  @$pb.TagNumber(2)
  set fileEncSHA256($core.List<$core.int> value) => $_setBytes(1, value);
  @$pb.TagNumber(2)
  $core.bool hasFileEncSHA256() => $_has(1);
  @$pb.TagNumber(2)
  void clearFileEncSHA256() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.List<$core.int> get mediaKey => $_getN(2);
  @$pb.TagNumber(3)
  set mediaKey($core.List<$core.int> value) => $_setBytes(2, value);
  @$pb.TagNumber(3)
  $core.bool hasMediaKey() => $_has(2);
  @$pb.TagNumber(3)
  void clearMediaKey() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get mimetype => $_getSZ(3);
  @$pb.TagNumber(4)
  set mimetype($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasMimetype() => $_has(3);
  @$pb.TagNumber(4)
  void clearMimetype() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.int get height => $_getIZ(4);
  @$pb.TagNumber(5)
  set height($core.int value) => $_setUnsignedInt32(4, value);
  @$pb.TagNumber(5)
  $core.bool hasHeight() => $_has(4);
  @$pb.TagNumber(5)
  void clearHeight() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.int get width => $_getIZ(5);
  @$pb.TagNumber(6)
  set width($core.int value) => $_setUnsignedInt32(5, value);
  @$pb.TagNumber(6)
  $core.bool hasWidth() => $_has(5);
  @$pb.TagNumber(6)
  void clearWidth() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.String get directPath => $_getSZ(6);
  @$pb.TagNumber(7)
  set directPath($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasDirectPath() => $_has(6);
  @$pb.TagNumber(7)
  void clearDirectPath() => $_clearField(7);

  @$pb.TagNumber(8)
  $fixnum.Int64 get fileLength => $_getI64(7);
  @$pb.TagNumber(8)
  set fileLength($fixnum.Int64 value) => $_setInt64(7, value);
  @$pb.TagNumber(8)
  $core.bool hasFileLength() => $_has(7);
  @$pb.TagNumber(8)
  void clearFileLength() => $_clearField(8);

  @$pb.TagNumber(9)
  $core.bool get isFavorite => $_getBF(8);
  @$pb.TagNumber(9)
  set isFavorite($core.bool value) => $_setBool(8, value);
  @$pb.TagNumber(9)
  $core.bool hasIsFavorite() => $_has(8);
  @$pb.TagNumber(9)
  void clearIsFavorite() => $_clearField(9);

  @$pb.TagNumber(10)
  $core.int get deviceIDHint => $_getIZ(9);
  @$pb.TagNumber(10)
  set deviceIDHint($core.int value) => $_setUnsignedInt32(9, value);
  @$pb.TagNumber(10)
  $core.bool hasDeviceIDHint() => $_has(9);
  @$pb.TagNumber(10)
  void clearDeviceIDHint() => $_clearField(10);

  @$pb.TagNumber(11)
  $core.bool get isLottie => $_getBF(10);
  @$pb.TagNumber(11)
  set isLottie($core.bool value) => $_setBool(10, value);
  @$pb.TagNumber(11)
  $core.bool hasIsLottie() => $_has(10);
  @$pb.TagNumber(11)
  void clearIsLottie() => $_clearField(11);

  @$pb.TagNumber(12)
  $core.String get imageHash => $_getSZ(11);
  @$pb.TagNumber(12)
  set imageHash($core.String value) => $_setString(11, value);
  @$pb.TagNumber(12)
  $core.bool hasImageHash() => $_has(11);
  @$pb.TagNumber(12)
  void clearImageHash() => $_clearField(12);

  @$pb.TagNumber(13)
  $core.bool get isAvatarSticker => $_getBF(12);
  @$pb.TagNumber(13)
  set isAvatarSticker($core.bool value) => $_setBool(12, value);
  @$pb.TagNumber(13)
  $core.bool hasIsAvatarSticker() => $_has(12);
  @$pb.TagNumber(13)
  void clearIsAvatarSticker() => $_clearField(13);

  @$pb.TagNumber(14)
  StickerAudio get audio => $_getN(13);
  @$pb.TagNumber(14)
  set audio(StickerAudio value) => $_setField(14, value);
  @$pb.TagNumber(14)
  $core.bool hasAudio() => $_has(13);
  @$pb.TagNumber(14)
  void clearAudio() => $_clearField(14);
  @$pb.TagNumber(14)
  StickerAudio ensureAudio() => $_ensure(13);
}

class RemoveRecentStickerAction extends $pb.GeneratedMessage {
  factory RemoveRecentStickerAction({
    $fixnum.Int64? lastStickerSentTS,
  }) {
    final result = RemoveRecentStickerAction._();
    if (lastStickerSentTS != null) result.lastStickerSentTS = lastStickerSentTS;
    return result;
  }

  RemoveRecentStickerAction._();

  factory RemoveRecentStickerAction.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RemoveRecentStickerAction()..mergeFromBuffer(data, registry);
  factory RemoveRecentStickerAction.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RemoveRecentStickerAction()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'RemoveRecentStickerAction',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufSyncAction'),
      createEmptyInstance: RemoveRecentStickerAction.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'lastStickerSentTS',
        protoName: 'lastStickerSentTS')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RemoveRecentStickerAction clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RemoveRecentStickerAction copyWith(
          void Function(RemoveRecentStickerAction) updates) =>
      super.copyWith((message) => updates(message as RemoveRecentStickerAction))
          as RemoveRecentStickerAction;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use RemoveRecentStickerAction() / RemoveRecentStickerAction.new instead')
  static RemoveRecentStickerAction create() => RemoveRecentStickerAction._();
  static $pb.GeneratedMessage $_createMessage() =>
      RemoveRecentStickerAction._();
  @$core.override
  RemoveRecentStickerAction createEmptyInstance() =>
      RemoveRecentStickerAction._();
  @$core.pragma('dart2js:noInline')
  static RemoveRecentStickerAction getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<RemoveRecentStickerAction>(
          RemoveRecentStickerAction.$_createMessage);
  static RemoveRecentStickerAction? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get lastStickerSentTS => $_getI64(0);
  @$pb.TagNumber(1)
  set lastStickerSentTS($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasLastStickerSentTS() => $_has(0);
  @$pb.TagNumber(1)
  void clearLastStickerSentTS() => $_clearField(1);
}

class PrimaryVersionAction extends $pb.GeneratedMessage {
  factory PrimaryVersionAction({
    $core.String? version,
  }) {
    final result = PrimaryVersionAction._();
    if (version != null) result.version = version;
    return result;
  }

  PrimaryVersionAction._();

  factory PrimaryVersionAction.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PrimaryVersionAction()..mergeFromBuffer(data, registry);
  factory PrimaryVersionAction.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PrimaryVersionAction()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PrimaryVersionAction',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufSyncAction'),
      createEmptyInstance: PrimaryVersionAction.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'version')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PrimaryVersionAction clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PrimaryVersionAction copyWith(void Function(PrimaryVersionAction) updates) =>
      super.copyWith((message) => updates(message as PrimaryVersionAction))
          as PrimaryVersionAction;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use PrimaryVersionAction() / PrimaryVersionAction.new instead')
  static PrimaryVersionAction create() => PrimaryVersionAction._();
  static $pb.GeneratedMessage $_createMessage() => PrimaryVersionAction._();
  @$core.override
  PrimaryVersionAction createEmptyInstance() => PrimaryVersionAction._();
  @$core.pragma('dart2js:noInline')
  static PrimaryVersionAction getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<PrimaryVersionAction>(
          PrimaryVersionAction.$_createMessage);
  static PrimaryVersionAction? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get version => $_getSZ(0);
  @$pb.TagNumber(1)
  set version($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasVersion() => $_has(0);
  @$pb.TagNumber(1)
  void clearVersion() => $_clearField(1);
}

class NuxAction extends $pb.GeneratedMessage {
  factory NuxAction({
    $core.bool? acknowledged,
  }) {
    final result = NuxAction._();
    if (acknowledged != null) result.acknowledged = acknowledged;
    return result;
  }

  NuxAction._();

  factory NuxAction.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      NuxAction()..mergeFromBuffer(data, registry);
  factory NuxAction.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      NuxAction()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'NuxAction',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufSyncAction'),
      createEmptyInstance: NuxAction.$_createMessage)
    ..aOB(1, _omitFieldNames ? '' : 'acknowledged')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  NuxAction clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  NuxAction copyWith(void Function(NuxAction) updates) =>
      super.copyWith((message) => updates(message as NuxAction)) as NuxAction;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use NuxAction() / NuxAction.new instead')
  static NuxAction create() => NuxAction._();
  static $pb.GeneratedMessage $_createMessage() => NuxAction._();
  @$core.override
  NuxAction createEmptyInstance() => NuxAction._();
  @$core.pragma('dart2js:noInline')
  static NuxAction getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<NuxAction>(NuxAction.$_createMessage);
  static NuxAction? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get acknowledged => $_getBF(0);
  @$pb.TagNumber(1)
  set acknowledged($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasAcknowledged() => $_has(0);
  @$pb.TagNumber(1)
  void clearAcknowledged() => $_clearField(1);
}

class TimeFormatAction extends $pb.GeneratedMessage {
  factory TimeFormatAction({
    $core.bool? isTwentyFourHourFormatEnabled,
  }) {
    final result = TimeFormatAction._();
    if (isTwentyFourHourFormatEnabled != null)
      result.isTwentyFourHourFormatEnabled = isTwentyFourHourFormatEnabled;
    return result;
  }

  TimeFormatAction._();

  factory TimeFormatAction.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      TimeFormatAction()..mergeFromBuffer(data, registry);
  factory TimeFormatAction.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      TimeFormatAction()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'TimeFormatAction',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufSyncAction'),
      createEmptyInstance: TimeFormatAction.$_createMessage)
    ..aOB(1, _omitFieldNames ? '' : 'isTwentyFourHourFormatEnabled',
        protoName: 'isTwentyFourHourFormatEnabled')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TimeFormatAction clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TimeFormatAction copyWith(void Function(TimeFormatAction) updates) =>
      super.copyWith((message) => updates(message as TimeFormatAction))
          as TimeFormatAction;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use TimeFormatAction() / TimeFormatAction.new instead')
  static TimeFormatAction create() => TimeFormatAction._();
  static $pb.GeneratedMessage $_createMessage() => TimeFormatAction._();
  @$core.override
  TimeFormatAction createEmptyInstance() => TimeFormatAction._();
  @$core.pragma('dart2js:noInline')
  static TimeFormatAction getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<TimeFormatAction>(
          TimeFormatAction.$_createMessage);
  static TimeFormatAction? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get isTwentyFourHourFormatEnabled => $_getBF(0);
  @$pb.TagNumber(1)
  set isTwentyFourHourFormatEnabled($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasIsTwentyFourHourFormatEnabled() => $_has(0);
  @$pb.TagNumber(1)
  void clearIsTwentyFourHourFormatEnabled() => $_clearField(1);
}

class UserStatusMuteAction extends $pb.GeneratedMessage {
  factory UserStatusMuteAction({
    $core.bool? muted,
  }) {
    final result = UserStatusMuteAction._();
    if (muted != null) result.muted = muted;
    return result;
  }

  UserStatusMuteAction._();

  factory UserStatusMuteAction.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UserStatusMuteAction()..mergeFromBuffer(data, registry);
  factory UserStatusMuteAction.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UserStatusMuteAction()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UserStatusMuteAction',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufSyncAction'),
      createEmptyInstance: UserStatusMuteAction.$_createMessage)
    ..aOB(1, _omitFieldNames ? '' : 'muted')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UserStatusMuteAction clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UserStatusMuteAction copyWith(void Function(UserStatusMuteAction) updates) =>
      super.copyWith((message) => updates(message as UserStatusMuteAction))
          as UserStatusMuteAction;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use UserStatusMuteAction() / UserStatusMuteAction.new instead')
  static UserStatusMuteAction create() => UserStatusMuteAction._();
  static $pb.GeneratedMessage $_createMessage() => UserStatusMuteAction._();
  @$core.override
  UserStatusMuteAction createEmptyInstance() => UserStatusMuteAction._();
  @$core.pragma('dart2js:noInline')
  static UserStatusMuteAction getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<UserStatusMuteAction>(
          UserStatusMuteAction.$_createMessage);
  static UserStatusMuteAction? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get muted => $_getBF(0);
  @$pb.TagNumber(1)
  set muted($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasMuted() => $_has(0);
  @$pb.TagNumber(1)
  void clearMuted() => $_clearField(1);
}

class SubscriptionAction extends $pb.GeneratedMessage {
  factory SubscriptionAction({
    $core.bool? isDeactivated,
    $core.bool? isAutoRenewing,
    $fixnum.Int64? expirationDate,
  }) {
    final result = SubscriptionAction._();
    if (isDeactivated != null) result.isDeactivated = isDeactivated;
    if (isAutoRenewing != null) result.isAutoRenewing = isAutoRenewing;
    if (expirationDate != null) result.expirationDate = expirationDate;
    return result;
  }

  SubscriptionAction._();

  factory SubscriptionAction.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SubscriptionAction()..mergeFromBuffer(data, registry);
  factory SubscriptionAction.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SubscriptionAction()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SubscriptionAction',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufSyncAction'),
      createEmptyInstance: SubscriptionAction.$_createMessage)
    ..aOB(1, _omitFieldNames ? '' : 'isDeactivated', protoName: 'isDeactivated')
    ..aOB(2, _omitFieldNames ? '' : 'isAutoRenewing',
        protoName: 'isAutoRenewing')
    ..aInt64(3, _omitFieldNames ? '' : 'expirationDate',
        protoName: 'expirationDate')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SubscriptionAction clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SubscriptionAction copyWith(void Function(SubscriptionAction) updates) =>
      super.copyWith((message) => updates(message as SubscriptionAction))
          as SubscriptionAction;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use SubscriptionAction() / SubscriptionAction.new instead')
  static SubscriptionAction create() => SubscriptionAction._();
  static $pb.GeneratedMessage $_createMessage() => SubscriptionAction._();
  @$core.override
  SubscriptionAction createEmptyInstance() => SubscriptionAction._();
  @$core.pragma('dart2js:noInline')
  static SubscriptionAction getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SubscriptionAction>(
          SubscriptionAction.$_createMessage);
  static SubscriptionAction? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get isDeactivated => $_getBF(0);
  @$pb.TagNumber(1)
  set isDeactivated($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasIsDeactivated() => $_has(0);
  @$pb.TagNumber(1)
  void clearIsDeactivated() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.bool get isAutoRenewing => $_getBF(1);
  @$pb.TagNumber(2)
  set isAutoRenewing($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasIsAutoRenewing() => $_has(1);
  @$pb.TagNumber(2)
  void clearIsAutoRenewing() => $_clearField(2);

  @$pb.TagNumber(3)
  $fixnum.Int64 get expirationDate => $_getI64(2);
  @$pb.TagNumber(3)
  set expirationDate($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(3)
  $core.bool hasExpirationDate() => $_has(2);
  @$pb.TagNumber(3)
  void clearExpirationDate() => $_clearField(3);
}

class AgentAction extends $pb.GeneratedMessage {
  factory AgentAction({
    $core.String? name,
    $core.int? deviceID,
    $core.bool? isDeleted,
  }) {
    final result = AgentAction._();
    if (name != null) result.name = name;
    if (deviceID != null) result.deviceID = deviceID;
    if (isDeleted != null) result.isDeleted = isDeleted;
    return result;
  }

  AgentAction._();

  factory AgentAction.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AgentAction()..mergeFromBuffer(data, registry);
  factory AgentAction.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AgentAction()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'AgentAction',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufSyncAction'),
      createEmptyInstance: AgentAction.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'name')
    ..aI(2, _omitFieldNames ? '' : 'deviceID', protoName: 'deviceID')
    ..aOB(3, _omitFieldNames ? '' : 'isDeleted', protoName: 'isDeleted')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AgentAction clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AgentAction copyWith(void Function(AgentAction) updates) =>
      super.copyWith((message) => updates(message as AgentAction))
          as AgentAction;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use AgentAction() / AgentAction.new instead')
  static AgentAction create() => AgentAction._();
  static $pb.GeneratedMessage $_createMessage() => AgentAction._();
  @$core.override
  AgentAction createEmptyInstance() => AgentAction._();
  @$core.pragma('dart2js:noInline')
  static AgentAction getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<AgentAction>(
          AgentAction.$_createMessage);
  static AgentAction? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get name => $_getSZ(0);
  @$pb.TagNumber(1)
  set name($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasName() => $_has(0);
  @$pb.TagNumber(1)
  void clearName() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get deviceID => $_getIZ(1);
  @$pb.TagNumber(2)
  set deviceID($core.int value) => $_setSignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasDeviceID() => $_has(1);
  @$pb.TagNumber(2)
  void clearDeviceID() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.bool get isDeleted => $_getBF(2);
  @$pb.TagNumber(3)
  set isDeleted($core.bool value) => $_setBool(2, value);
  @$pb.TagNumber(3)
  $core.bool hasIsDeleted() => $_has(2);
  @$pb.TagNumber(3)
  void clearIsDeleted() => $_clearField(3);
}

class AndroidUnsupportedActions extends $pb.GeneratedMessage {
  factory AndroidUnsupportedActions({
    $core.bool? allowed,
  }) {
    final result = AndroidUnsupportedActions._();
    if (allowed != null) result.allowed = allowed;
    return result;
  }

  AndroidUnsupportedActions._();

  factory AndroidUnsupportedActions.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AndroidUnsupportedActions()..mergeFromBuffer(data, registry);
  factory AndroidUnsupportedActions.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AndroidUnsupportedActions()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'AndroidUnsupportedActions',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufSyncAction'),
      createEmptyInstance: AndroidUnsupportedActions.$_createMessage)
    ..aOB(1, _omitFieldNames ? '' : 'allowed')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AndroidUnsupportedActions clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AndroidUnsupportedActions copyWith(
          void Function(AndroidUnsupportedActions) updates) =>
      super.copyWith((message) => updates(message as AndroidUnsupportedActions))
          as AndroidUnsupportedActions;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use AndroidUnsupportedActions() / AndroidUnsupportedActions.new instead')
  static AndroidUnsupportedActions create() => AndroidUnsupportedActions._();
  static $pb.GeneratedMessage $_createMessage() =>
      AndroidUnsupportedActions._();
  @$core.override
  AndroidUnsupportedActions createEmptyInstance() =>
      AndroidUnsupportedActions._();
  @$core.pragma('dart2js:noInline')
  static AndroidUnsupportedActions getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<AndroidUnsupportedActions>(
          AndroidUnsupportedActions.$_createMessage);
  static AndroidUnsupportedActions? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get allowed => $_getBF(0);
  @$pb.TagNumber(1)
  set allowed($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasAllowed() => $_has(0);
  @$pb.TagNumber(1)
  void clearAllowed() => $_clearField(1);
}

class PrimaryFeature extends $pb.GeneratedMessage {
  factory PrimaryFeature({
    $core.Iterable<$core.String>? flags,
  }) {
    final result = PrimaryFeature._();
    if (flags != null) result.flags.addAll(flags);
    return result;
  }

  PrimaryFeature._();

  factory PrimaryFeature.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PrimaryFeature()..mergeFromBuffer(data, registry);
  factory PrimaryFeature.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PrimaryFeature()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PrimaryFeature',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufSyncAction'),
      createEmptyInstance: PrimaryFeature.$_createMessage)
    ..pPS(1, _omitFieldNames ? '' : 'flags')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PrimaryFeature clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PrimaryFeature copyWith(void Function(PrimaryFeature) updates) =>
      super.copyWith((message) => updates(message as PrimaryFeature))
          as PrimaryFeature;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use PrimaryFeature() / PrimaryFeature.new instead')
  static PrimaryFeature create() => PrimaryFeature._();
  static $pb.GeneratedMessage $_createMessage() => PrimaryFeature._();
  @$core.override
  PrimaryFeature createEmptyInstance() => PrimaryFeature._();
  @$core.pragma('dart2js:noInline')
  static PrimaryFeature getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<PrimaryFeature>(
          PrimaryFeature.$_createMessage);
  static PrimaryFeature? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<$core.String> get flags => $_getList(0);
}

class KeyExpiration extends $pb.GeneratedMessage {
  factory KeyExpiration({
    $core.int? expiredKeyEpoch,
  }) {
    final result = KeyExpiration._();
    if (expiredKeyEpoch != null) result.expiredKeyEpoch = expiredKeyEpoch;
    return result;
  }

  KeyExpiration._();

  factory KeyExpiration.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      KeyExpiration()..mergeFromBuffer(data, registry);
  factory KeyExpiration.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      KeyExpiration()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'KeyExpiration',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufSyncAction'),
      createEmptyInstance: KeyExpiration.$_createMessage)
    ..aI(1, _omitFieldNames ? '' : 'expiredKeyEpoch',
        protoName: 'expiredKeyEpoch')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  KeyExpiration clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  KeyExpiration copyWith(void Function(KeyExpiration) updates) =>
      super.copyWith((message) => updates(message as KeyExpiration))
          as KeyExpiration;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use KeyExpiration() / KeyExpiration.new instead')
  static KeyExpiration create() => KeyExpiration._();
  static $pb.GeneratedMessage $_createMessage() => KeyExpiration._();
  @$core.override
  KeyExpiration createEmptyInstance() => KeyExpiration._();
  @$core.pragma('dart2js:noInline')
  static KeyExpiration getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<KeyExpiration>(
          KeyExpiration.$_createMessage);
  static KeyExpiration? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get expiredKeyEpoch => $_getIZ(0);
  @$pb.TagNumber(1)
  set expiredKeyEpoch($core.int value) => $_setSignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasExpiredKeyEpoch() => $_has(0);
  @$pb.TagNumber(1)
  void clearExpiredKeyEpoch() => $_clearField(1);
}

class SyncActionMessage extends $pb.GeneratedMessage {
  factory SyncActionMessage({
    $2.MessageKey? key,
    $fixnum.Int64? timestamp,
  }) {
    final result = SyncActionMessage._();
    if (key != null) result.key = key;
    if (timestamp != null) result.timestamp = timestamp;
    return result;
  }

  SyncActionMessage._();

  factory SyncActionMessage.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SyncActionMessage()..mergeFromBuffer(data, registry);
  factory SyncActionMessage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SyncActionMessage()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SyncActionMessage',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufSyncAction'),
      createEmptyInstance: SyncActionMessage.$_createMessage)
    ..aOM<$2.MessageKey>(1, _omitFieldNames ? '' : 'key',
        subBuilder: $2.MessageKey.$_createMessage)
    ..aInt64(2, _omitFieldNames ? '' : 'timestamp')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SyncActionMessage clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SyncActionMessage copyWith(void Function(SyncActionMessage) updates) =>
      super.copyWith((message) => updates(message as SyncActionMessage))
          as SyncActionMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use SyncActionMessage() / SyncActionMessage.new instead')
  static SyncActionMessage create() => SyncActionMessage._();
  static $pb.GeneratedMessage $_createMessage() => SyncActionMessage._();
  @$core.override
  SyncActionMessage createEmptyInstance() => SyncActionMessage._();
  @$core.pragma('dart2js:noInline')
  static SyncActionMessage getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<SyncActionMessage>(
          SyncActionMessage.$_createMessage);
  static SyncActionMessage? _defaultInstance;

  @$pb.TagNumber(1)
  $2.MessageKey get key => $_getN(0);
  @$pb.TagNumber(1)
  set key($2.MessageKey value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasKey() => $_has(0);
  @$pb.TagNumber(1)
  void clearKey() => $_clearField(1);
  @$pb.TagNumber(1)
  $2.MessageKey ensureKey() => $_ensure(0);

  @$pb.TagNumber(2)
  $fixnum.Int64 get timestamp => $_getI64(1);
  @$pb.TagNumber(2)
  set timestamp($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasTimestamp() => $_has(1);
  @$pb.TagNumber(2)
  void clearTimestamp() => $_clearField(2);
}

class SyncActionMessageRange extends $pb.GeneratedMessage {
  factory SyncActionMessageRange({
    $fixnum.Int64? lastMessageTimestamp,
    $fixnum.Int64? lastSystemMessageTimestamp,
    $core.Iterable<SyncActionMessage>? messages,
  }) {
    final result = SyncActionMessageRange._();
    if (lastMessageTimestamp != null)
      result.lastMessageTimestamp = lastMessageTimestamp;
    if (lastSystemMessageTimestamp != null)
      result.lastSystemMessageTimestamp = lastSystemMessageTimestamp;
    if (messages != null) result.messages.addAll(messages);
    return result;
  }

  SyncActionMessageRange._();

  factory SyncActionMessageRange.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SyncActionMessageRange()..mergeFromBuffer(data, registry);
  factory SyncActionMessageRange.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SyncActionMessageRange()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SyncActionMessageRange',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufSyncAction'),
      createEmptyInstance: SyncActionMessageRange.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'lastMessageTimestamp',
        protoName: 'lastMessageTimestamp')
    ..aInt64(2, _omitFieldNames ? '' : 'lastSystemMessageTimestamp',
        protoName: 'lastSystemMessageTimestamp')
    ..pPM<SyncActionMessage>(3, _omitFieldNames ? '' : 'messages',
        subBuilder: SyncActionMessage.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SyncActionMessageRange clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SyncActionMessageRange copyWith(
          void Function(SyncActionMessageRange) updates) =>
      super.copyWith((message) => updates(message as SyncActionMessageRange))
          as SyncActionMessageRange;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use SyncActionMessageRange() / SyncActionMessageRange.new instead')
  static SyncActionMessageRange create() => SyncActionMessageRange._();
  static $pb.GeneratedMessage $_createMessage() => SyncActionMessageRange._();
  @$core.override
  SyncActionMessageRange createEmptyInstance() => SyncActionMessageRange._();
  @$core.pragma('dart2js:noInline')
  static SyncActionMessageRange getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SyncActionMessageRange>(
          SyncActionMessageRange.$_createMessage);
  static SyncActionMessageRange? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get lastMessageTimestamp => $_getI64(0);
  @$pb.TagNumber(1)
  set lastMessageTimestamp($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasLastMessageTimestamp() => $_has(0);
  @$pb.TagNumber(1)
  void clearLastMessageTimestamp() => $_clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get lastSystemMessageTimestamp => $_getI64(1);
  @$pb.TagNumber(2)
  set lastSystemMessageTimestamp($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasLastSystemMessageTimestamp() => $_has(1);
  @$pb.TagNumber(2)
  void clearLastSystemMessageTimestamp() => $_clearField(2);

  @$pb.TagNumber(3)
  $pb.PbList<SyncActionMessage> get messages => $_getList(2);
}

class UnarchiveChatsSetting extends $pb.GeneratedMessage {
  factory UnarchiveChatsSetting({
    $core.bool? unarchiveChats,
    $core.bool? unarchiveChannels,
  }) {
    final result = UnarchiveChatsSetting._();
    if (unarchiveChats != null) result.unarchiveChats = unarchiveChats;
    if (unarchiveChannels != null) result.unarchiveChannels = unarchiveChannels;
    return result;
  }

  UnarchiveChatsSetting._();

  factory UnarchiveChatsSetting.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UnarchiveChatsSetting()..mergeFromBuffer(data, registry);
  factory UnarchiveChatsSetting.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UnarchiveChatsSetting()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UnarchiveChatsSetting',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufSyncAction'),
      createEmptyInstance: UnarchiveChatsSetting.$_createMessage)
    ..aOB(1, _omitFieldNames ? '' : 'unarchiveChats',
        protoName: 'unarchiveChats')
    ..aOB(2, _omitFieldNames ? '' : 'unarchiveChannels',
        protoName: 'unarchiveChannels')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UnarchiveChatsSetting clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UnarchiveChatsSetting copyWith(
          void Function(UnarchiveChatsSetting) updates) =>
      super.copyWith((message) => updates(message as UnarchiveChatsSetting))
          as UnarchiveChatsSetting;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use UnarchiveChatsSetting() / UnarchiveChatsSetting.new instead')
  static UnarchiveChatsSetting create() => UnarchiveChatsSetting._();
  static $pb.GeneratedMessage $_createMessage() => UnarchiveChatsSetting._();
  @$core.override
  UnarchiveChatsSetting createEmptyInstance() => UnarchiveChatsSetting._();
  @$core.pragma('dart2js:noInline')
  static UnarchiveChatsSetting getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<UnarchiveChatsSetting>(
          UnarchiveChatsSetting.$_createMessage);
  static UnarchiveChatsSetting? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get unarchiveChats => $_getBF(0);
  @$pb.TagNumber(1)
  set unarchiveChats($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasUnarchiveChats() => $_has(0);
  @$pb.TagNumber(1)
  void clearUnarchiveChats() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.bool get unarchiveChannels => $_getBF(1);
  @$pb.TagNumber(2)
  set unarchiveChannels($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasUnarchiveChannels() => $_has(1);
  @$pb.TagNumber(2)
  void clearUnarchiveChannels() => $_clearField(2);
}

class DeleteChatAction extends $pb.GeneratedMessage {
  factory DeleteChatAction({
    SyncActionMessageRange? messageRange,
  }) {
    final result = DeleteChatAction._();
    if (messageRange != null) result.messageRange = messageRange;
    return result;
  }

  DeleteChatAction._();

  factory DeleteChatAction.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeleteChatAction()..mergeFromBuffer(data, registry);
  factory DeleteChatAction.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeleteChatAction()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DeleteChatAction',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufSyncAction'),
      createEmptyInstance: DeleteChatAction.$_createMessage)
    ..aOM<SyncActionMessageRange>(1, _omitFieldNames ? '' : 'messageRange',
        protoName: 'messageRange',
        subBuilder: SyncActionMessageRange.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeleteChatAction clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeleteChatAction copyWith(void Function(DeleteChatAction) updates) =>
      super.copyWith((message) => updates(message as DeleteChatAction))
          as DeleteChatAction;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use DeleteChatAction() / DeleteChatAction.new instead')
  static DeleteChatAction create() => DeleteChatAction._();
  static $pb.GeneratedMessage $_createMessage() => DeleteChatAction._();
  @$core.override
  DeleteChatAction createEmptyInstance() => DeleteChatAction._();
  @$core.pragma('dart2js:noInline')
  static DeleteChatAction getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<DeleteChatAction>(
          DeleteChatAction.$_createMessage);
  static DeleteChatAction? _defaultInstance;

  @$pb.TagNumber(1)
  SyncActionMessageRange get messageRange => $_getN(0);
  @$pb.TagNumber(1)
  set messageRange(SyncActionMessageRange value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasMessageRange() => $_has(0);
  @$pb.TagNumber(1)
  void clearMessageRange() => $_clearField(1);
  @$pb.TagNumber(1)
  SyncActionMessageRange ensureMessageRange() => $_ensure(0);
}

class ClearChatAction extends $pb.GeneratedMessage {
  factory ClearChatAction({
    SyncActionMessageRange? messageRange,
  }) {
    final result = ClearChatAction._();
    if (messageRange != null) result.messageRange = messageRange;
    return result;
  }

  ClearChatAction._();

  factory ClearChatAction.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ClearChatAction()..mergeFromBuffer(data, registry);
  factory ClearChatAction.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ClearChatAction()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ClearChatAction',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufSyncAction'),
      createEmptyInstance: ClearChatAction.$_createMessage)
    ..aOM<SyncActionMessageRange>(1, _omitFieldNames ? '' : 'messageRange',
        protoName: 'messageRange',
        subBuilder: SyncActionMessageRange.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ClearChatAction clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ClearChatAction copyWith(void Function(ClearChatAction) updates) =>
      super.copyWith((message) => updates(message as ClearChatAction))
          as ClearChatAction;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ClearChatAction() / ClearChatAction.new instead')
  static ClearChatAction create() => ClearChatAction._();
  static $pb.GeneratedMessage $_createMessage() => ClearChatAction._();
  @$core.override
  ClearChatAction createEmptyInstance() => ClearChatAction._();
  @$core.pragma('dart2js:noInline')
  static ClearChatAction getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ClearChatAction>(
          ClearChatAction.$_createMessage);
  static ClearChatAction? _defaultInstance;

  @$pb.TagNumber(1)
  SyncActionMessageRange get messageRange => $_getN(0);
  @$pb.TagNumber(1)
  set messageRange(SyncActionMessageRange value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasMessageRange() => $_has(0);
  @$pb.TagNumber(1)
  void clearMessageRange() => $_clearField(1);
  @$pb.TagNumber(1)
  SyncActionMessageRange ensureMessageRange() => $_ensure(0);
}

class MarkChatAsReadAction extends $pb.GeneratedMessage {
  factory MarkChatAsReadAction({
    $core.bool? read,
    SyncActionMessageRange? messageRange,
  }) {
    final result = MarkChatAsReadAction._();
    if (read != null) result.read = read;
    if (messageRange != null) result.messageRange = messageRange;
    return result;
  }

  MarkChatAsReadAction._();

  factory MarkChatAsReadAction.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      MarkChatAsReadAction()..mergeFromBuffer(data, registry);
  factory MarkChatAsReadAction.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      MarkChatAsReadAction()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'MarkChatAsReadAction',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufSyncAction'),
      createEmptyInstance: MarkChatAsReadAction.$_createMessage)
    ..aOB(1, _omitFieldNames ? '' : 'read')
    ..aOM<SyncActionMessageRange>(2, _omitFieldNames ? '' : 'messageRange',
        protoName: 'messageRange',
        subBuilder: SyncActionMessageRange.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  MarkChatAsReadAction clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  MarkChatAsReadAction copyWith(void Function(MarkChatAsReadAction) updates) =>
      super.copyWith((message) => updates(message as MarkChatAsReadAction))
          as MarkChatAsReadAction;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use MarkChatAsReadAction() / MarkChatAsReadAction.new instead')
  static MarkChatAsReadAction create() => MarkChatAsReadAction._();
  static $pb.GeneratedMessage $_createMessage() => MarkChatAsReadAction._();
  @$core.override
  MarkChatAsReadAction createEmptyInstance() => MarkChatAsReadAction._();
  @$core.pragma('dart2js:noInline')
  static MarkChatAsReadAction getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<MarkChatAsReadAction>(
          MarkChatAsReadAction.$_createMessage);
  static MarkChatAsReadAction? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get read => $_getBF(0);
  @$pb.TagNumber(1)
  set read($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasRead() => $_has(0);
  @$pb.TagNumber(1)
  void clearRead() => $_clearField(1);

  @$pb.TagNumber(2)
  SyncActionMessageRange get messageRange => $_getN(1);
  @$pb.TagNumber(2)
  set messageRange(SyncActionMessageRange value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasMessageRange() => $_has(1);
  @$pb.TagNumber(2)
  void clearMessageRange() => $_clearField(2);
  @$pb.TagNumber(2)
  SyncActionMessageRange ensureMessageRange() => $_ensure(1);
}

class DeleteMessageForMeAction extends $pb.GeneratedMessage {
  factory DeleteMessageForMeAction({
    $core.bool? deleteMedia,
    $fixnum.Int64? messageTimestamp,
  }) {
    final result = DeleteMessageForMeAction._();
    if (deleteMedia != null) result.deleteMedia = deleteMedia;
    if (messageTimestamp != null) result.messageTimestamp = messageTimestamp;
    return result;
  }

  DeleteMessageForMeAction._();

  factory DeleteMessageForMeAction.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeleteMessageForMeAction()..mergeFromBuffer(data, registry);
  factory DeleteMessageForMeAction.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeleteMessageForMeAction()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DeleteMessageForMeAction',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufSyncAction'),
      createEmptyInstance: DeleteMessageForMeAction.$_createMessage)
    ..aOB(1, _omitFieldNames ? '' : 'deleteMedia', protoName: 'deleteMedia')
    ..aInt64(2, _omitFieldNames ? '' : 'messageTimestamp',
        protoName: 'messageTimestamp')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeleteMessageForMeAction clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeleteMessageForMeAction copyWith(
          void Function(DeleteMessageForMeAction) updates) =>
      super.copyWith((message) => updates(message as DeleteMessageForMeAction))
          as DeleteMessageForMeAction;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use DeleteMessageForMeAction() / DeleteMessageForMeAction.new instead')
  static DeleteMessageForMeAction create() => DeleteMessageForMeAction._();
  static $pb.GeneratedMessage $_createMessage() => DeleteMessageForMeAction._();
  @$core.override
  DeleteMessageForMeAction createEmptyInstance() =>
      DeleteMessageForMeAction._();
  @$core.pragma('dart2js:noInline')
  static DeleteMessageForMeAction getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<DeleteMessageForMeAction>(
          DeleteMessageForMeAction.$_createMessage);
  static DeleteMessageForMeAction? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get deleteMedia => $_getBF(0);
  @$pb.TagNumber(1)
  set deleteMedia($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasDeleteMedia() => $_has(0);
  @$pb.TagNumber(1)
  void clearDeleteMedia() => $_clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get messageTimestamp => $_getI64(1);
  @$pb.TagNumber(2)
  set messageTimestamp($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasMessageTimestamp() => $_has(1);
  @$pb.TagNumber(2)
  void clearMessageTimestamp() => $_clearField(2);
}

class ArchiveChatAction extends $pb.GeneratedMessage {
  factory ArchiveChatAction({
    $core.bool? archived,
    SyncActionMessageRange? messageRange,
  }) {
    final result = ArchiveChatAction._();
    if (archived != null) result.archived = archived;
    if (messageRange != null) result.messageRange = messageRange;
    return result;
  }

  ArchiveChatAction._();

  factory ArchiveChatAction.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ArchiveChatAction()..mergeFromBuffer(data, registry);
  factory ArchiveChatAction.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ArchiveChatAction()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ArchiveChatAction',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufSyncAction'),
      createEmptyInstance: ArchiveChatAction.$_createMessage)
    ..aOB(1, _omitFieldNames ? '' : 'archived')
    ..aOM<SyncActionMessageRange>(2, _omitFieldNames ? '' : 'messageRange',
        protoName: 'messageRange',
        subBuilder: SyncActionMessageRange.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ArchiveChatAction clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ArchiveChatAction copyWith(void Function(ArchiveChatAction) updates) =>
      super.copyWith((message) => updates(message as ArchiveChatAction))
          as ArchiveChatAction;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ArchiveChatAction() / ArchiveChatAction.new instead')
  static ArchiveChatAction create() => ArchiveChatAction._();
  static $pb.GeneratedMessage $_createMessage() => ArchiveChatAction._();
  @$core.override
  ArchiveChatAction createEmptyInstance() => ArchiveChatAction._();
  @$core.pragma('dart2js:noInline')
  static ArchiveChatAction getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ArchiveChatAction>(
          ArchiveChatAction.$_createMessage);
  static ArchiveChatAction? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get archived => $_getBF(0);
  @$pb.TagNumber(1)
  set archived($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasArchived() => $_has(0);
  @$pb.TagNumber(1)
  void clearArchived() => $_clearField(1);

  @$pb.TagNumber(2)
  SyncActionMessageRange get messageRange => $_getN(1);
  @$pb.TagNumber(2)
  set messageRange(SyncActionMessageRange value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasMessageRange() => $_has(1);
  @$pb.TagNumber(2)
  void clearMessageRange() => $_clearField(2);
  @$pb.TagNumber(2)
  SyncActionMessageRange ensureMessageRange() => $_ensure(1);
}

class RecentEmojiWeightsAction extends $pb.GeneratedMessage {
  factory RecentEmojiWeightsAction({
    $core.Iterable<RecentEmojiWeight>? weights,
  }) {
    final result = RecentEmojiWeightsAction._();
    if (weights != null) result.weights.addAll(weights);
    return result;
  }

  RecentEmojiWeightsAction._();

  factory RecentEmojiWeightsAction.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RecentEmojiWeightsAction()..mergeFromBuffer(data, registry);
  factory RecentEmojiWeightsAction.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RecentEmojiWeightsAction()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'RecentEmojiWeightsAction',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufSyncAction'),
      createEmptyInstance: RecentEmojiWeightsAction.$_createMessage)
    ..pPM<RecentEmojiWeight>(1, _omitFieldNames ? '' : 'weights',
        subBuilder: RecentEmojiWeight.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RecentEmojiWeightsAction clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RecentEmojiWeightsAction copyWith(
          void Function(RecentEmojiWeightsAction) updates) =>
      super.copyWith((message) => updates(message as RecentEmojiWeightsAction))
          as RecentEmojiWeightsAction;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use RecentEmojiWeightsAction() / RecentEmojiWeightsAction.new instead')
  static RecentEmojiWeightsAction create() => RecentEmojiWeightsAction._();
  static $pb.GeneratedMessage $_createMessage() => RecentEmojiWeightsAction._();
  @$core.override
  RecentEmojiWeightsAction createEmptyInstance() =>
      RecentEmojiWeightsAction._();
  @$core.pragma('dart2js:noInline')
  static RecentEmojiWeightsAction getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<RecentEmojiWeightsAction>(
          RecentEmojiWeightsAction.$_createMessage);
  static RecentEmojiWeightsAction? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<RecentEmojiWeight> get weights => $_getList(0);
}

class LabelSublistAction extends $pb.GeneratedMessage {
  factory LabelSublistAction({
    $core.int? subListID,
  }) {
    final result = LabelSublistAction._();
    if (subListID != null) result.subListID = subListID;
    return result;
  }

  LabelSublistAction._();

  factory LabelSublistAction.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      LabelSublistAction()..mergeFromBuffer(data, registry);
  factory LabelSublistAction.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      LabelSublistAction()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'LabelSublistAction',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufSyncAction'),
      createEmptyInstance: LabelSublistAction.$_createMessage)
    ..aI(1, _omitFieldNames ? '' : 'subListID', protoName: 'subListID')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  LabelSublistAction clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  LabelSublistAction copyWith(void Function(LabelSublistAction) updates) =>
      super.copyWith((message) => updates(message as LabelSublistAction))
          as LabelSublistAction;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use LabelSublistAction() / LabelSublistAction.new instead')
  static LabelSublistAction create() => LabelSublistAction._();
  static $pb.GeneratedMessage $_createMessage() => LabelSublistAction._();
  @$core.override
  LabelSublistAction createEmptyInstance() => LabelSublistAction._();
  @$core.pragma('dart2js:noInline')
  static LabelSublistAction getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<LabelSublistAction>(
          LabelSublistAction.$_createMessage);
  static LabelSublistAction? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get subListID => $_getIZ(0);
  @$pb.TagNumber(1)
  set subListID($core.int value) => $_setSignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSubListID() => $_has(0);
  @$pb.TagNumber(1)
  void clearSubListID() => $_clearField(1);
}

class LabelAssociationAction extends $pb.GeneratedMessage {
  factory LabelAssociationAction({
    $core.bool? labeled,
    $core.String? modelMetaData,
  }) {
    final result = LabelAssociationAction._();
    if (labeled != null) result.labeled = labeled;
    if (modelMetaData != null) result.modelMetaData = modelMetaData;
    return result;
  }

  LabelAssociationAction._();

  factory LabelAssociationAction.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      LabelAssociationAction()..mergeFromBuffer(data, registry);
  factory LabelAssociationAction.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      LabelAssociationAction()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'LabelAssociationAction',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufSyncAction'),
      createEmptyInstance: LabelAssociationAction.$_createMessage)
    ..aOB(1, _omitFieldNames ? '' : 'labeled')
    ..aOS(2, _omitFieldNames ? '' : 'modelMetaData', protoName: 'modelMetaData')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  LabelAssociationAction clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  LabelAssociationAction copyWith(
          void Function(LabelAssociationAction) updates) =>
      super.copyWith((message) => updates(message as LabelAssociationAction))
          as LabelAssociationAction;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use LabelAssociationAction() / LabelAssociationAction.new instead')
  static LabelAssociationAction create() => LabelAssociationAction._();
  static $pb.GeneratedMessage $_createMessage() => LabelAssociationAction._();
  @$core.override
  LabelAssociationAction createEmptyInstance() => LabelAssociationAction._();
  @$core.pragma('dart2js:noInline')
  static LabelAssociationAction getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<LabelAssociationAction>(
          LabelAssociationAction.$_createMessage);
  static LabelAssociationAction? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get labeled => $_getBF(0);
  @$pb.TagNumber(1)
  set labeled($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasLabeled() => $_has(0);
  @$pb.TagNumber(1)
  void clearLabeled() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get modelMetaData => $_getSZ(1);
  @$pb.TagNumber(2)
  set modelMetaData($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasModelMetaData() => $_has(1);
  @$pb.TagNumber(2)
  void clearModelMetaData() => $_clearField(2);
}

class QuickReplyAction extends $pb.GeneratedMessage {
  factory QuickReplyAction({
    $core.String? shortcut,
    $core.String? message,
    $core.Iterable<$core.String>? keywords,
    $core.int? count,
    $core.bool? deleted,
    $core.Iterable<$core.String>? associatedLabelIDs,
  }) {
    final result = QuickReplyAction._();
    if (shortcut != null) result.shortcut = shortcut;
    if (message != null) result.message = message;
    if (keywords != null) result.keywords.addAll(keywords);
    if (count != null) result.count = count;
    if (deleted != null) result.deleted = deleted;
    if (associatedLabelIDs != null)
      result.associatedLabelIDs.addAll(associatedLabelIDs);
    return result;
  }

  QuickReplyAction._();

  factory QuickReplyAction.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      QuickReplyAction()..mergeFromBuffer(data, registry);
  factory QuickReplyAction.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      QuickReplyAction()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'QuickReplyAction',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufSyncAction'),
      createEmptyInstance: QuickReplyAction.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'shortcut')
    ..aOS(2, _omitFieldNames ? '' : 'message')
    ..pPS(3, _omitFieldNames ? '' : 'keywords')
    ..aI(4, _omitFieldNames ? '' : 'count')
    ..aOB(5, _omitFieldNames ? '' : 'deleted')
    ..pPS(6, _omitFieldNames ? '' : 'associatedLabelIDs',
        protoName: 'associatedLabelIDs')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  QuickReplyAction clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  QuickReplyAction copyWith(void Function(QuickReplyAction) updates) =>
      super.copyWith((message) => updates(message as QuickReplyAction))
          as QuickReplyAction;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use QuickReplyAction() / QuickReplyAction.new instead')
  static QuickReplyAction create() => QuickReplyAction._();
  static $pb.GeneratedMessage $_createMessage() => QuickReplyAction._();
  @$core.override
  QuickReplyAction createEmptyInstance() => QuickReplyAction._();
  @$core.pragma('dart2js:noInline')
  static QuickReplyAction getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<QuickReplyAction>(
          QuickReplyAction.$_createMessage);
  static QuickReplyAction? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get shortcut => $_getSZ(0);
  @$pb.TagNumber(1)
  set shortcut($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasShortcut() => $_has(0);
  @$pb.TagNumber(1)
  void clearShortcut() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get message => $_getSZ(1);
  @$pb.TagNumber(2)
  set message($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasMessage() => $_has(1);
  @$pb.TagNumber(2)
  void clearMessage() => $_clearField(2);

  @$pb.TagNumber(3)
  $pb.PbList<$core.String> get keywords => $_getList(2);

  @$pb.TagNumber(4)
  $core.int get count => $_getIZ(3);
  @$pb.TagNumber(4)
  set count($core.int value) => $_setSignedInt32(3, value);
  @$pb.TagNumber(4)
  $core.bool hasCount() => $_has(3);
  @$pb.TagNumber(4)
  void clearCount() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.bool get deleted => $_getBF(4);
  @$pb.TagNumber(5)
  set deleted($core.bool value) => $_setBool(4, value);
  @$pb.TagNumber(5)
  $core.bool hasDeleted() => $_has(4);
  @$pb.TagNumber(5)
  void clearDeleted() => $_clearField(5);

  @$pb.TagNumber(6)
  $pb.PbList<$core.String> get associatedLabelIDs => $_getList(5);
}

class LocaleSetting extends $pb.GeneratedMessage {
  factory LocaleSetting({
    $core.String? locale,
  }) {
    final result = LocaleSetting._();
    if (locale != null) result.locale = locale;
    return result;
  }

  LocaleSetting._();

  factory LocaleSetting.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      LocaleSetting()..mergeFromBuffer(data, registry);
  factory LocaleSetting.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      LocaleSetting()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'LocaleSetting',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufSyncAction'),
      createEmptyInstance: LocaleSetting.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'locale')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  LocaleSetting clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  LocaleSetting copyWith(void Function(LocaleSetting) updates) =>
      super.copyWith((message) => updates(message as LocaleSetting))
          as LocaleSetting;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use LocaleSetting() / LocaleSetting.new instead')
  static LocaleSetting create() => LocaleSetting._();
  static $pb.GeneratedMessage $_createMessage() => LocaleSetting._();
  @$core.override
  LocaleSetting createEmptyInstance() => LocaleSetting._();
  @$core.pragma('dart2js:noInline')
  static LocaleSetting getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<LocaleSetting>(
          LocaleSetting.$_createMessage);
  static LocaleSetting? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get locale => $_getSZ(0);
  @$pb.TagNumber(1)
  set locale($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasLocale() => $_has(0);
  @$pb.TagNumber(1)
  void clearLocale() => $_clearField(1);
}

class PushNameSetting extends $pb.GeneratedMessage {
  factory PushNameSetting({
    $core.String? name,
  }) {
    final result = PushNameSetting._();
    if (name != null) result.name = name;
    return result;
  }

  PushNameSetting._();

  factory PushNameSetting.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PushNameSetting()..mergeFromBuffer(data, registry);
  factory PushNameSetting.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PushNameSetting()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PushNameSetting',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufSyncAction'),
      createEmptyInstance: PushNameSetting.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'name')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PushNameSetting clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PushNameSetting copyWith(void Function(PushNameSetting) updates) =>
      super.copyWith((message) => updates(message as PushNameSetting))
          as PushNameSetting;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use PushNameSetting() / PushNameSetting.new instead')
  static PushNameSetting create() => PushNameSetting._();
  static $pb.GeneratedMessage $_createMessage() => PushNameSetting._();
  @$core.override
  PushNameSetting createEmptyInstance() => PushNameSetting._();
  @$core.pragma('dart2js:noInline')
  static PushNameSetting getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<PushNameSetting>(
          PushNameSetting.$_createMessage);
  static PushNameSetting? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get name => $_getSZ(0);
  @$pb.TagNumber(1)
  set name($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasName() => $_has(0);
  @$pb.TagNumber(1)
  void clearName() => $_clearField(1);
}

class PinAction extends $pb.GeneratedMessage {
  factory PinAction({
    $core.bool? pinned,
  }) {
    final result = PinAction._();
    if (pinned != null) result.pinned = pinned;
    return result;
  }

  PinAction._();

  factory PinAction.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PinAction()..mergeFromBuffer(data, registry);
  factory PinAction.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PinAction()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PinAction',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufSyncAction'),
      createEmptyInstance: PinAction.$_createMessage)
    ..aOB(1, _omitFieldNames ? '' : 'pinned')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PinAction clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PinAction copyWith(void Function(PinAction) updates) =>
      super.copyWith((message) => updates(message as PinAction)) as PinAction;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use PinAction() / PinAction.new instead')
  static PinAction create() => PinAction._();
  static $pb.GeneratedMessage $_createMessage() => PinAction._();
  @$core.override
  PinAction createEmptyInstance() => PinAction._();
  @$core.pragma('dart2js:noInline')
  static PinAction getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<PinAction>(PinAction.$_createMessage);
  static PinAction? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get pinned => $_getBF(0);
  @$pb.TagNumber(1)
  set pinned($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasPinned() => $_has(0);
  @$pb.TagNumber(1)
  void clearPinned() => $_clearField(1);
}

class MuteAction extends $pb.GeneratedMessage {
  factory MuteAction({
    $core.bool? muted,
    $fixnum.Int64? muteEndTimestamp,
    $core.bool? autoMuted,
    $fixnum.Int64? muteEveryoneMentionEndTimestamp,
  }) {
    final result = MuteAction._();
    if (muted != null) result.muted = muted;
    if (muteEndTimestamp != null) result.muteEndTimestamp = muteEndTimestamp;
    if (autoMuted != null) result.autoMuted = autoMuted;
    if (muteEveryoneMentionEndTimestamp != null)
      result.muteEveryoneMentionEndTimestamp = muteEveryoneMentionEndTimestamp;
    return result;
  }

  MuteAction._();

  factory MuteAction.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      MuteAction()..mergeFromBuffer(data, registry);
  factory MuteAction.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      MuteAction()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'MuteAction',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufSyncAction'),
      createEmptyInstance: MuteAction.$_createMessage)
    ..aOB(1, _omitFieldNames ? '' : 'muted')
    ..aInt64(2, _omitFieldNames ? '' : 'muteEndTimestamp',
        protoName: 'muteEndTimestamp')
    ..aOB(3, _omitFieldNames ? '' : 'autoMuted', protoName: 'autoMuted')
    ..aInt64(4, _omitFieldNames ? '' : 'muteEveryoneMentionEndTimestamp',
        protoName: 'muteEveryoneMentionEndTimestamp')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  MuteAction clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  MuteAction copyWith(void Function(MuteAction) updates) =>
      super.copyWith((message) => updates(message as MuteAction)) as MuteAction;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use MuteAction() / MuteAction.new instead')
  static MuteAction create() => MuteAction._();
  static $pb.GeneratedMessage $_createMessage() => MuteAction._();
  @$core.override
  MuteAction createEmptyInstance() => MuteAction._();
  @$core.pragma('dart2js:noInline')
  static MuteAction getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<MuteAction>(MuteAction.$_createMessage);
  static MuteAction? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get muted => $_getBF(0);
  @$pb.TagNumber(1)
  set muted($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasMuted() => $_has(0);
  @$pb.TagNumber(1)
  void clearMuted() => $_clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get muteEndTimestamp => $_getI64(1);
  @$pb.TagNumber(2)
  set muteEndTimestamp($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasMuteEndTimestamp() => $_has(1);
  @$pb.TagNumber(2)
  void clearMuteEndTimestamp() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.bool get autoMuted => $_getBF(2);
  @$pb.TagNumber(3)
  set autoMuted($core.bool value) => $_setBool(2, value);
  @$pb.TagNumber(3)
  $core.bool hasAutoMuted() => $_has(2);
  @$pb.TagNumber(3)
  void clearAutoMuted() => $_clearField(3);

  @$pb.TagNumber(4)
  $fixnum.Int64 get muteEveryoneMentionEndTimestamp => $_getI64(3);
  @$pb.TagNumber(4)
  set muteEveryoneMentionEndTimestamp($fixnum.Int64 value) =>
      $_setInt64(3, value);
  @$pb.TagNumber(4)
  $core.bool hasMuteEveryoneMentionEndTimestamp() => $_has(3);
  @$pb.TagNumber(4)
  void clearMuteEveryoneMentionEndTimestamp() => $_clearField(4);
}

class LabelScheduleAction_ScheduleWindow extends $pb.GeneratedMessage {
  factory LabelScheduleAction_ScheduleWindow({
    $core.int? days,
    $core.int? startMinutes,
    $core.int? endMinutes,
  }) {
    final result = LabelScheduleAction_ScheduleWindow._();
    if (days != null) result.days = days;
    if (startMinutes != null) result.startMinutes = startMinutes;
    if (endMinutes != null) result.endMinutes = endMinutes;
    return result;
  }

  LabelScheduleAction_ScheduleWindow._();

  factory LabelScheduleAction_ScheduleWindow.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      LabelScheduleAction_ScheduleWindow()..mergeFromBuffer(data, registry);
  factory LabelScheduleAction_ScheduleWindow.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      LabelScheduleAction_ScheduleWindow()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'LabelScheduleAction.ScheduleWindow',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufSyncAction'),
      createEmptyInstance: LabelScheduleAction_ScheduleWindow.$_createMessage)
    ..aI(1, _omitFieldNames ? '' : 'days')
    ..aI(2, _omitFieldNames ? '' : 'startMinutes', protoName: 'startMinutes')
    ..aI(3, _omitFieldNames ? '' : 'endMinutes', protoName: 'endMinutes')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  LabelScheduleAction_ScheduleWindow clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  LabelScheduleAction_ScheduleWindow copyWith(
          void Function(LabelScheduleAction_ScheduleWindow) updates) =>
      super.copyWith((message) =>
              updates(message as LabelScheduleAction_ScheduleWindow))
          as LabelScheduleAction_ScheduleWindow;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use LabelScheduleAction_ScheduleWindow() / LabelScheduleAction_ScheduleWindow.new instead')
  static LabelScheduleAction_ScheduleWindow create() =>
      LabelScheduleAction_ScheduleWindow._();
  static $pb.GeneratedMessage $_createMessage() =>
      LabelScheduleAction_ScheduleWindow._();
  @$core.override
  LabelScheduleAction_ScheduleWindow createEmptyInstance() =>
      LabelScheduleAction_ScheduleWindow._();
  @$core.pragma('dart2js:noInline')
  static LabelScheduleAction_ScheduleWindow getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<LabelScheduleAction_ScheduleWindow>(
          LabelScheduleAction_ScheduleWindow.$_createMessage);
  static LabelScheduleAction_ScheduleWindow? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get days => $_getIZ(0);
  @$pb.TagNumber(1)
  set days($core.int value) => $_setSignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasDays() => $_has(0);
  @$pb.TagNumber(1)
  void clearDays() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get startMinutes => $_getIZ(1);
  @$pb.TagNumber(2)
  set startMinutes($core.int value) => $_setSignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasStartMinutes() => $_has(1);
  @$pb.TagNumber(2)
  void clearStartMinutes() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.int get endMinutes => $_getIZ(2);
  @$pb.TagNumber(3)
  set endMinutes($core.int value) => $_setSignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasEndMinutes() => $_has(2);
  @$pb.TagNumber(3)
  void clearEndMinutes() => $_clearField(3);
}

class LabelScheduleAction extends $pb.GeneratedMessage {
  factory LabelScheduleAction({
    $core.bool? notificationScheduleEnabled,
    $core.Iterable<LabelScheduleAction_ScheduleWindow>? windows,
    $core.bool? muteOutside,
    $core.bool? hideOutside,
    $fixnum.Int64? unmutedUntilMS,
    $fixnum.Int64? unhiddenUntilMS,
  }) {
    final result = LabelScheduleAction._();
    if (notificationScheduleEnabled != null)
      result.notificationScheduleEnabled = notificationScheduleEnabled;
    if (windows != null) result.windows.addAll(windows);
    if (muteOutside != null) result.muteOutside = muteOutside;
    if (hideOutside != null) result.hideOutside = hideOutside;
    if (unmutedUntilMS != null) result.unmutedUntilMS = unmutedUntilMS;
    if (unhiddenUntilMS != null) result.unhiddenUntilMS = unhiddenUntilMS;
    return result;
  }

  LabelScheduleAction._();

  factory LabelScheduleAction.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      LabelScheduleAction()..mergeFromBuffer(data, registry);
  factory LabelScheduleAction.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      LabelScheduleAction()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'LabelScheduleAction',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufSyncAction'),
      createEmptyInstance: LabelScheduleAction.$_createMessage)
    ..aOB(1, _omitFieldNames ? '' : 'notificationScheduleEnabled',
        protoName: 'notificationScheduleEnabled')
    ..pPM<LabelScheduleAction_ScheduleWindow>(
        2, _omitFieldNames ? '' : 'windows',
        subBuilder: LabelScheduleAction_ScheduleWindow.$_createMessage)
    ..aOB(3, _omitFieldNames ? '' : 'muteOutside', protoName: 'muteOutside')
    ..aOB(4, _omitFieldNames ? '' : 'hideOutside', protoName: 'hideOutside')
    ..aInt64(5, _omitFieldNames ? '' : 'unmutedUntilMS',
        protoName: 'unmutedUntilMS')
    ..aInt64(6, _omitFieldNames ? '' : 'unhiddenUntilMS',
        protoName: 'unhiddenUntilMS')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  LabelScheduleAction clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  LabelScheduleAction copyWith(void Function(LabelScheduleAction) updates) =>
      super.copyWith((message) => updates(message as LabelScheduleAction))
          as LabelScheduleAction;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core
      .Deprecated('Use LabelScheduleAction() / LabelScheduleAction.new instead')
  static LabelScheduleAction create() => LabelScheduleAction._();
  static $pb.GeneratedMessage $_createMessage() => LabelScheduleAction._();
  @$core.override
  LabelScheduleAction createEmptyInstance() => LabelScheduleAction._();
  @$core.pragma('dart2js:noInline')
  static LabelScheduleAction getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<LabelScheduleAction>(
          LabelScheduleAction.$_createMessage);
  static LabelScheduleAction? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get notificationScheduleEnabled => $_getBF(0);
  @$pb.TagNumber(1)
  set notificationScheduleEnabled($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasNotificationScheduleEnabled() => $_has(0);
  @$pb.TagNumber(1)
  void clearNotificationScheduleEnabled() => $_clearField(1);

  @$pb.TagNumber(2)
  $pb.PbList<LabelScheduleAction_ScheduleWindow> get windows => $_getList(1);

  @$pb.TagNumber(3)
  $core.bool get muteOutside => $_getBF(2);
  @$pb.TagNumber(3)
  set muteOutside($core.bool value) => $_setBool(2, value);
  @$pb.TagNumber(3)
  $core.bool hasMuteOutside() => $_has(2);
  @$pb.TagNumber(3)
  void clearMuteOutside() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.bool get hideOutside => $_getBF(3);
  @$pb.TagNumber(4)
  set hideOutside($core.bool value) => $_setBool(3, value);
  @$pb.TagNumber(4)
  $core.bool hasHideOutside() => $_has(3);
  @$pb.TagNumber(4)
  void clearHideOutside() => $_clearField(4);

  @$pb.TagNumber(5)
  $fixnum.Int64 get unmutedUntilMS => $_getI64(4);
  @$pb.TagNumber(5)
  set unmutedUntilMS($fixnum.Int64 value) => $_setInt64(4, value);
  @$pb.TagNumber(5)
  $core.bool hasUnmutedUntilMS() => $_has(4);
  @$pb.TagNumber(5)
  void clearUnmutedUntilMS() => $_clearField(5);

  @$pb.TagNumber(6)
  $fixnum.Int64 get unhiddenUntilMS => $_getI64(5);
  @$pb.TagNumber(6)
  set unhiddenUntilMS($fixnum.Int64 value) => $_setInt64(5, value);
  @$pb.TagNumber(6)
  $core.bool hasUnhiddenUntilMS() => $_has(5);
  @$pb.TagNumber(6)
  void clearUnhiddenUntilMS() => $_clearField(6);
}

class SharedDeviceSecretAction extends $pb.GeneratedMessage {
  factory SharedDeviceSecretAction({
    $core.List<$core.int>? secret,
    $fixnum.Int64? ttlMS,
  }) {
    final result = SharedDeviceSecretAction._();
    if (secret != null) result.secret = secret;
    if (ttlMS != null) result.ttlMS = ttlMS;
    return result;
  }

  SharedDeviceSecretAction._();

  factory SharedDeviceSecretAction.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SharedDeviceSecretAction()..mergeFromBuffer(data, registry);
  factory SharedDeviceSecretAction.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SharedDeviceSecretAction()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SharedDeviceSecretAction',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufSyncAction'),
      createEmptyInstance: SharedDeviceSecretAction.$_createMessage)
    ..a<$core.List<$core.int>>(
        1, _omitFieldNames ? '' : 'secret', $pb.PbFieldType.OY)
    ..aInt64(2, _omitFieldNames ? '' : 'ttlMS', protoName: 'ttlMS')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SharedDeviceSecretAction clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SharedDeviceSecretAction copyWith(
          void Function(SharedDeviceSecretAction) updates) =>
      super.copyWith((message) => updates(message as SharedDeviceSecretAction))
          as SharedDeviceSecretAction;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use SharedDeviceSecretAction() / SharedDeviceSecretAction.new instead')
  static SharedDeviceSecretAction create() => SharedDeviceSecretAction._();
  static $pb.GeneratedMessage $_createMessage() => SharedDeviceSecretAction._();
  @$core.override
  SharedDeviceSecretAction createEmptyInstance() =>
      SharedDeviceSecretAction._();
  @$core.pragma('dart2js:noInline')
  static SharedDeviceSecretAction getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SharedDeviceSecretAction>(
          SharedDeviceSecretAction.$_createMessage);
  static SharedDeviceSecretAction? _defaultInstance;

  @$pb.TagNumber(1)
  $core.List<$core.int> get secret => $_getN(0);
  @$pb.TagNumber(1)
  set secret($core.List<$core.int> value) => $_setBytes(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSecret() => $_has(0);
  @$pb.TagNumber(1)
  void clearSecret() => $_clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get ttlMS => $_getI64(1);
  @$pb.TagNumber(2)
  set ttlMS($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasTtlMS() => $_has(1);
  @$pb.TagNumber(2)
  void clearTtlMS() => $_clearField(2);
}

class SharedDeviceAllowlistAction extends $pb.GeneratedMessage {
  factory SharedDeviceAllowlistAction({
    $core.bool? allowed,
  }) {
    final result = SharedDeviceAllowlistAction._();
    if (allowed != null) result.allowed = allowed;
    return result;
  }

  SharedDeviceAllowlistAction._();

  factory SharedDeviceAllowlistAction.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SharedDeviceAllowlistAction()..mergeFromBuffer(data, registry);
  factory SharedDeviceAllowlistAction.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SharedDeviceAllowlistAction()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SharedDeviceAllowlistAction',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufSyncAction'),
      createEmptyInstance: SharedDeviceAllowlistAction.$_createMessage)
    ..aOB(1, _omitFieldNames ? '' : 'allowed')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SharedDeviceAllowlistAction clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SharedDeviceAllowlistAction copyWith(
          void Function(SharedDeviceAllowlistAction) updates) =>
      super.copyWith(
              (message) => updates(message as SharedDeviceAllowlistAction))
          as SharedDeviceAllowlistAction;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use SharedDeviceAllowlistAction() / SharedDeviceAllowlistAction.new instead')
  static SharedDeviceAllowlistAction create() =>
      SharedDeviceAllowlistAction._();
  static $pb.GeneratedMessage $_createMessage() =>
      SharedDeviceAllowlistAction._();
  @$core.override
  SharedDeviceAllowlistAction createEmptyInstance() =>
      SharedDeviceAllowlistAction._();
  @$core.pragma('dart2js:noInline')
  static SharedDeviceAllowlistAction getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SharedDeviceAllowlistAction>(
          SharedDeviceAllowlistAction.$_createMessage);
  static SharedDeviceAllowlistAction? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get allowed => $_getBF(0);
  @$pb.TagNumber(1)
  set allowed($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasAllowed() => $_has(0);
  @$pb.TagNumber(1)
  void clearAllowed() => $_clearField(1);
}

class ContactAction extends $pb.GeneratedMessage {
  factory ContactAction({
    $core.String? fullName,
    $core.String? firstName,
    $core.String? lidJID,
    $core.bool? saveOnPrimaryAddressbook,
    $core.String? pnJID,
    $core.String? username,
    $core.String? birthday,
    $core.int? nonE2EeType,
  }) {
    final result = ContactAction._();
    if (fullName != null) result.fullName = fullName;
    if (firstName != null) result.firstName = firstName;
    if (lidJID != null) result.lidJID = lidJID;
    if (saveOnPrimaryAddressbook != null)
      result.saveOnPrimaryAddressbook = saveOnPrimaryAddressbook;
    if (pnJID != null) result.pnJID = pnJID;
    if (username != null) result.username = username;
    if (birthday != null) result.birthday = birthday;
    if (nonE2EeType != null) result.nonE2EeType = nonE2EeType;
    return result;
  }

  ContactAction._();

  factory ContactAction.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ContactAction()..mergeFromBuffer(data, registry);
  factory ContactAction.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ContactAction()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ContactAction',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufSyncAction'),
      createEmptyInstance: ContactAction.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'fullName', protoName: 'fullName')
    ..aOS(2, _omitFieldNames ? '' : 'firstName', protoName: 'firstName')
    ..aOS(3, _omitFieldNames ? '' : 'lidJID', protoName: 'lidJID')
    ..aOB(4, _omitFieldNames ? '' : 'saveOnPrimaryAddressbook',
        protoName: 'saveOnPrimaryAddressbook')
    ..aOS(5, _omitFieldNames ? '' : 'pnJID', protoName: 'pnJID')
    ..aOS(6, _omitFieldNames ? '' : 'username')
    ..aOS(7, _omitFieldNames ? '' : 'birthday')
    ..aI(8, _omitFieldNames ? '' : 'nonE2EeType', protoName: 'nonE2EeType')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ContactAction clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ContactAction copyWith(void Function(ContactAction) updates) =>
      super.copyWith((message) => updates(message as ContactAction))
          as ContactAction;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ContactAction() / ContactAction.new instead')
  static ContactAction create() => ContactAction._();
  static $pb.GeneratedMessage $_createMessage() => ContactAction._();
  @$core.override
  ContactAction createEmptyInstance() => ContactAction._();
  @$core.pragma('dart2js:noInline')
  static ContactAction getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ContactAction>(
          ContactAction.$_createMessage);
  static ContactAction? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get fullName => $_getSZ(0);
  @$pb.TagNumber(1)
  set fullName($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasFullName() => $_has(0);
  @$pb.TagNumber(1)
  void clearFullName() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get firstName => $_getSZ(1);
  @$pb.TagNumber(2)
  set firstName($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasFirstName() => $_has(1);
  @$pb.TagNumber(2)
  void clearFirstName() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get lidJID => $_getSZ(2);
  @$pb.TagNumber(3)
  set lidJID($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasLidJID() => $_has(2);
  @$pb.TagNumber(3)
  void clearLidJID() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.bool get saveOnPrimaryAddressbook => $_getBF(3);
  @$pb.TagNumber(4)
  set saveOnPrimaryAddressbook($core.bool value) => $_setBool(3, value);
  @$pb.TagNumber(4)
  $core.bool hasSaveOnPrimaryAddressbook() => $_has(3);
  @$pb.TagNumber(4)
  void clearSaveOnPrimaryAddressbook() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get pnJID => $_getSZ(4);
  @$pb.TagNumber(5)
  set pnJID($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasPnJID() => $_has(4);
  @$pb.TagNumber(5)
  void clearPnJID() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get username => $_getSZ(5);
  @$pb.TagNumber(6)
  set username($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasUsername() => $_has(5);
  @$pb.TagNumber(6)
  void clearUsername() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.String get birthday => $_getSZ(6);
  @$pb.TagNumber(7)
  set birthday($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasBirthday() => $_has(6);
  @$pb.TagNumber(7)
  void clearBirthday() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.int get nonE2EeType => $_getIZ(7);
  @$pb.TagNumber(8)
  set nonE2EeType($core.int value) => $_setSignedInt32(7, value);
  @$pb.TagNumber(8)
  $core.bool hasNonE2EeType() => $_has(7);
  @$pb.TagNumber(8)
  void clearNonE2EeType() => $_clearField(8);
}

class StarAction extends $pb.GeneratedMessage {
  factory StarAction({
    $core.bool? starred,
  }) {
    final result = StarAction._();
    if (starred != null) result.starred = starred;
    return result;
  }

  StarAction._();

  factory StarAction.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      StarAction()..mergeFromBuffer(data, registry);
  factory StarAction.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      StarAction()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'StarAction',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufSyncAction'),
      createEmptyInstance: StarAction.$_createMessage)
    ..aOB(1, _omitFieldNames ? '' : 'starred')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  StarAction clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  StarAction copyWith(void Function(StarAction) updates) =>
      super.copyWith((message) => updates(message as StarAction)) as StarAction;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use StarAction() / StarAction.new instead')
  static StarAction create() => StarAction._();
  static $pb.GeneratedMessage $_createMessage() => StarAction._();
  @$core.override
  StarAction createEmptyInstance() => StarAction._();
  @$core.pragma('dart2js:noInline')
  static StarAction getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<StarAction>(StarAction.$_createMessage);
  static StarAction? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get starred => $_getBF(0);
  @$pb.TagNumber(1)
  set starred($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasStarred() => $_has(0);
  @$pb.TagNumber(1)
  void clearStarred() => $_clearField(1);
}

class SyncActionData extends $pb.GeneratedMessage {
  factory SyncActionData({
    $core.List<$core.int>? index,
    SyncActionValue? value,
    $core.List<$core.int>? padding,
    $core.int? version,
  }) {
    final result = SyncActionData._();
    if (index != null) result.index = index;
    if (value != null) result.value = value;
    if (padding != null) result.padding = padding;
    if (version != null) result.version = version;
    return result;
  }

  SyncActionData._();

  factory SyncActionData.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SyncActionData()..mergeFromBuffer(data, registry);
  factory SyncActionData.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SyncActionData()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SyncActionData',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufSyncAction'),
      createEmptyInstance: SyncActionData.$_createMessage)
    ..a<$core.List<$core.int>>(
        1, _omitFieldNames ? '' : 'index', $pb.PbFieldType.OY)
    ..aOM<SyncActionValue>(2, _omitFieldNames ? '' : 'value',
        subBuilder: SyncActionValue.$_createMessage)
    ..a<$core.List<$core.int>>(
        3, _omitFieldNames ? '' : 'padding', $pb.PbFieldType.OY)
    ..aI(4, _omitFieldNames ? '' : 'version');

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SyncActionData clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SyncActionData copyWith(void Function(SyncActionData) updates) =>
      super.copyWith((message) => updates(message as SyncActionData))
          as SyncActionData;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use SyncActionData() / SyncActionData.new instead')
  static SyncActionData create() => SyncActionData._();
  static $pb.GeneratedMessage $_createMessage() => SyncActionData._();
  @$core.override
  SyncActionData createEmptyInstance() => SyncActionData._();
  @$core.pragma('dart2js:noInline')
  static SyncActionData getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<SyncActionData>(
          SyncActionData.$_createMessage);
  static SyncActionData? _defaultInstance;

  @$pb.TagNumber(1)
  $core.List<$core.int> get index => $_getN(0);
  @$pb.TagNumber(1)
  set index($core.List<$core.int> value) => $_setBytes(0, value);
  @$pb.TagNumber(1)
  $core.bool hasIndex() => $_has(0);
  @$pb.TagNumber(1)
  void clearIndex() => $_clearField(1);

  @$pb.TagNumber(2)
  SyncActionValue get value => $_getN(1);
  @$pb.TagNumber(2)
  set value(SyncActionValue value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasValue() => $_has(1);
  @$pb.TagNumber(2)
  void clearValue() => $_clearField(2);
  @$pb.TagNumber(2)
  SyncActionValue ensureValue() => $_ensure(1);

  @$pb.TagNumber(3)
  $core.List<$core.int> get padding => $_getN(2);
  @$pb.TagNumber(3)
  set padding($core.List<$core.int> value) => $_setBytes(2, value);
  @$pb.TagNumber(3)
  $core.bool hasPadding() => $_has(2);
  @$pb.TagNumber(3)
  void clearPadding() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.int get version => $_getIZ(3);
  @$pb.TagNumber(4)
  set version($core.int value) => $_setSignedInt32(3, value);
  @$pb.TagNumber(4)
  $core.bool hasVersion() => $_has(3);
  @$pb.TagNumber(4)
  void clearVersion() => $_clearField(4);
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
