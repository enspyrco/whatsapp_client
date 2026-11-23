// This is a generated file - do not edit.
//
// Generated from waCompanionReg/WACompanionReg.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

import 'WACompanionReg.pbenum.dart';

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

export 'WACompanionReg.pbenum.dart';

class DeviceProps_HistorySyncConfig extends $pb.GeneratedMessage {
  factory DeviceProps_HistorySyncConfig({
    $core.int? fullSyncDaysLimit,
    $core.int? fullSyncSizeMbLimit,
    $core.int? storageQuotaMb,
    $core.bool? inlineInitialPayloadInE2EeMsg,
    $core.int? recentSyncDaysLimit,
    $core.bool? supportCallLogHistory,
    $core.bool? supportBotUserAgentChatHistory,
    $core.bool? supportCagReactionsAndPolls,
    $core.bool? supportBizHostedMsg,
    $core.bool? supportRecentSyncChunkMessageCountTuning,
    $core.bool? supportHostedGroupMsg,
    $core.bool? supportFbidBotChatHistory,
    $core.bool? supportAddOnHistorySyncMigration,
    $core.bool? supportMessageAssociation,
    $core.bool? supportGroupHistory,
    $core.bool? onDemandReady,
    $core.bool? supportGuestChat,
    $core.bool? completeOnDemandReady,
    $core.int? thumbnailSyncDaysLimit,
    $core.int? initialSyncMaxMessagesPerChat,
    $core.bool? supportManusHistory,
    $core.bool? supportHatchHistory,
    $core.Iterable<$core.String>? supportedBotChannelFbids,
    $core.bool? supportInlineContacts,
  }) {
    final result = DeviceProps_HistorySyncConfig._();
    if (fullSyncDaysLimit != null) result.fullSyncDaysLimit = fullSyncDaysLimit;
    if (fullSyncSizeMbLimit != null)
      result.fullSyncSizeMbLimit = fullSyncSizeMbLimit;
    if (storageQuotaMb != null) result.storageQuotaMb = storageQuotaMb;
    if (inlineInitialPayloadInE2EeMsg != null)
      result.inlineInitialPayloadInE2EeMsg = inlineInitialPayloadInE2EeMsg;
    if (recentSyncDaysLimit != null)
      result.recentSyncDaysLimit = recentSyncDaysLimit;
    if (supportCallLogHistory != null)
      result.supportCallLogHistory = supportCallLogHistory;
    if (supportBotUserAgentChatHistory != null)
      result.supportBotUserAgentChatHistory = supportBotUserAgentChatHistory;
    if (supportCagReactionsAndPolls != null)
      result.supportCagReactionsAndPolls = supportCagReactionsAndPolls;
    if (supportBizHostedMsg != null)
      result.supportBizHostedMsg = supportBizHostedMsg;
    if (supportRecentSyncChunkMessageCountTuning != null)
      result.supportRecentSyncChunkMessageCountTuning =
          supportRecentSyncChunkMessageCountTuning;
    if (supportHostedGroupMsg != null)
      result.supportHostedGroupMsg = supportHostedGroupMsg;
    if (supportFbidBotChatHistory != null)
      result.supportFbidBotChatHistory = supportFbidBotChatHistory;
    if (supportAddOnHistorySyncMigration != null)
      result.supportAddOnHistorySyncMigration =
          supportAddOnHistorySyncMigration;
    if (supportMessageAssociation != null)
      result.supportMessageAssociation = supportMessageAssociation;
    if (supportGroupHistory != null)
      result.supportGroupHistory = supportGroupHistory;
    if (onDemandReady != null) result.onDemandReady = onDemandReady;
    if (supportGuestChat != null) result.supportGuestChat = supportGuestChat;
    if (completeOnDemandReady != null)
      result.completeOnDemandReady = completeOnDemandReady;
    if (thumbnailSyncDaysLimit != null)
      result.thumbnailSyncDaysLimit = thumbnailSyncDaysLimit;
    if (initialSyncMaxMessagesPerChat != null)
      result.initialSyncMaxMessagesPerChat = initialSyncMaxMessagesPerChat;
    if (supportManusHistory != null)
      result.supportManusHistory = supportManusHistory;
    if (supportHatchHistory != null)
      result.supportHatchHistory = supportHatchHistory;
    if (supportedBotChannelFbids != null)
      result.supportedBotChannelFbids.addAll(supportedBotChannelFbids);
    if (supportInlineContacts != null)
      result.supportInlineContacts = supportInlineContacts;
    return result;
  }

  DeviceProps_HistorySyncConfig._();

  factory DeviceProps_HistorySyncConfig.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeviceProps_HistorySyncConfig()..mergeFromBuffer(data, registry);
  factory DeviceProps_HistorySyncConfig.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeviceProps_HistorySyncConfig()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DeviceProps.HistorySyncConfig',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'WACompanionReg'),
      createEmptyInstance: DeviceProps_HistorySyncConfig.$_createMessage)
    ..aI(1, _omitFieldNames ? '' : 'fullSyncDaysLimit',
        protoName: 'fullSyncDaysLimit', fieldType: $pb.PbFieldType.OU3)
    ..aI(2, _omitFieldNames ? '' : 'fullSyncSizeMbLimit',
        protoName: 'fullSyncSizeMbLimit', fieldType: $pb.PbFieldType.OU3)
    ..aI(3, _omitFieldNames ? '' : 'storageQuotaMb',
        protoName: 'storageQuotaMb', fieldType: $pb.PbFieldType.OU3)
    ..aOB(4, _omitFieldNames ? '' : 'inlineInitialPayloadInE2EeMsg',
        protoName: 'inlineInitialPayloadInE2EeMsg')
    ..aI(5, _omitFieldNames ? '' : 'recentSyncDaysLimit',
        protoName: 'recentSyncDaysLimit', fieldType: $pb.PbFieldType.OU3)
    ..aOB(6, _omitFieldNames ? '' : 'supportCallLogHistory',
        protoName: 'supportCallLogHistory')
    ..aOB(7, _omitFieldNames ? '' : 'supportBotUserAgentChatHistory',
        protoName: 'supportBotUserAgentChatHistory')
    ..aOB(8, _omitFieldNames ? '' : 'supportCagReactionsAndPolls',
        protoName: 'supportCagReactionsAndPolls')
    ..aOB(9, _omitFieldNames ? '' : 'supportBizHostedMsg',
        protoName: 'supportBizHostedMsg')
    ..aOB(10, _omitFieldNames ? '' : 'supportRecentSyncChunkMessageCountTuning',
        protoName: 'supportRecentSyncChunkMessageCountTuning')
    ..aOB(11, _omitFieldNames ? '' : 'supportHostedGroupMsg',
        protoName: 'supportHostedGroupMsg')
    ..aOB(12, _omitFieldNames ? '' : 'supportFbidBotChatHistory',
        protoName: 'supportFbidBotChatHistory')
    ..aOB(13, _omitFieldNames ? '' : 'supportAddOnHistorySyncMigration',
        protoName: 'supportAddOnHistorySyncMigration')
    ..aOB(14, _omitFieldNames ? '' : 'supportMessageAssociation',
        protoName: 'supportMessageAssociation')
    ..aOB(15, _omitFieldNames ? '' : 'supportGroupHistory',
        protoName: 'supportGroupHistory')
    ..aOB(16, _omitFieldNames ? '' : 'onDemandReady',
        protoName: 'onDemandReady')
    ..aOB(17, _omitFieldNames ? '' : 'supportGuestChat',
        protoName: 'supportGuestChat')
    ..aOB(18, _omitFieldNames ? '' : 'completeOnDemandReady',
        protoName: 'completeOnDemandReady')
    ..aI(19, _omitFieldNames ? '' : 'thumbnailSyncDaysLimit',
        protoName: 'thumbnailSyncDaysLimit', fieldType: $pb.PbFieldType.OU3)
    ..aI(20, _omitFieldNames ? '' : 'initialSyncMaxMessagesPerChat',
        protoName: 'initialSyncMaxMessagesPerChat',
        fieldType: $pb.PbFieldType.OU3)
    ..aOB(21, _omitFieldNames ? '' : 'supportManusHistory',
        protoName: 'supportManusHistory')
    ..aOB(22, _omitFieldNames ? '' : 'supportHatchHistory',
        protoName: 'supportHatchHistory')
    ..pPS(23, _omitFieldNames ? '' : 'supportedBotChannelFbids',
        protoName: 'supportedBotChannelFbids')
    ..aOB(24, _omitFieldNames ? '' : 'supportInlineContacts',
        protoName: 'supportInlineContacts')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeviceProps_HistorySyncConfig clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeviceProps_HistorySyncConfig copyWith(
          void Function(DeviceProps_HistorySyncConfig) updates) =>
      super.copyWith(
              (message) => updates(message as DeviceProps_HistorySyncConfig))
          as DeviceProps_HistorySyncConfig;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use DeviceProps_HistorySyncConfig() / DeviceProps_HistorySyncConfig.new instead')
  static DeviceProps_HistorySyncConfig create() =>
      DeviceProps_HistorySyncConfig._();
  static $pb.GeneratedMessage $_createMessage() =>
      DeviceProps_HistorySyncConfig._();
  @$core.override
  DeviceProps_HistorySyncConfig createEmptyInstance() =>
      DeviceProps_HistorySyncConfig._();
  @$core.pragma('dart2js:noInline')
  static DeviceProps_HistorySyncConfig getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<DeviceProps_HistorySyncConfig>(
          DeviceProps_HistorySyncConfig.$_createMessage);
  static DeviceProps_HistorySyncConfig? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get fullSyncDaysLimit => $_getIZ(0);
  @$pb.TagNumber(1)
  set fullSyncDaysLimit($core.int value) => $_setUnsignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasFullSyncDaysLimit() => $_has(0);
  @$pb.TagNumber(1)
  void clearFullSyncDaysLimit() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get fullSyncSizeMbLimit => $_getIZ(1);
  @$pb.TagNumber(2)
  set fullSyncSizeMbLimit($core.int value) => $_setUnsignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasFullSyncSizeMbLimit() => $_has(1);
  @$pb.TagNumber(2)
  void clearFullSyncSizeMbLimit() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.int get storageQuotaMb => $_getIZ(2);
  @$pb.TagNumber(3)
  set storageQuotaMb($core.int value) => $_setUnsignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasStorageQuotaMb() => $_has(2);
  @$pb.TagNumber(3)
  void clearStorageQuotaMb() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.bool get inlineInitialPayloadInE2EeMsg => $_getBF(3);
  @$pb.TagNumber(4)
  set inlineInitialPayloadInE2EeMsg($core.bool value) => $_setBool(3, value);
  @$pb.TagNumber(4)
  $core.bool hasInlineInitialPayloadInE2EeMsg() => $_has(3);
  @$pb.TagNumber(4)
  void clearInlineInitialPayloadInE2EeMsg() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.int get recentSyncDaysLimit => $_getIZ(4);
  @$pb.TagNumber(5)
  set recentSyncDaysLimit($core.int value) => $_setUnsignedInt32(4, value);
  @$pb.TagNumber(5)
  $core.bool hasRecentSyncDaysLimit() => $_has(4);
  @$pb.TagNumber(5)
  void clearRecentSyncDaysLimit() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.bool get supportCallLogHistory => $_getBF(5);
  @$pb.TagNumber(6)
  set supportCallLogHistory($core.bool value) => $_setBool(5, value);
  @$pb.TagNumber(6)
  $core.bool hasSupportCallLogHistory() => $_has(5);
  @$pb.TagNumber(6)
  void clearSupportCallLogHistory() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.bool get supportBotUserAgentChatHistory => $_getBF(6);
  @$pb.TagNumber(7)
  set supportBotUserAgentChatHistory($core.bool value) => $_setBool(6, value);
  @$pb.TagNumber(7)
  $core.bool hasSupportBotUserAgentChatHistory() => $_has(6);
  @$pb.TagNumber(7)
  void clearSupportBotUserAgentChatHistory() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.bool get supportCagReactionsAndPolls => $_getBF(7);
  @$pb.TagNumber(8)
  set supportCagReactionsAndPolls($core.bool value) => $_setBool(7, value);
  @$pb.TagNumber(8)
  $core.bool hasSupportCagReactionsAndPolls() => $_has(7);
  @$pb.TagNumber(8)
  void clearSupportCagReactionsAndPolls() => $_clearField(8);

  @$pb.TagNumber(9)
  $core.bool get supportBizHostedMsg => $_getBF(8);
  @$pb.TagNumber(9)
  set supportBizHostedMsg($core.bool value) => $_setBool(8, value);
  @$pb.TagNumber(9)
  $core.bool hasSupportBizHostedMsg() => $_has(8);
  @$pb.TagNumber(9)
  void clearSupportBizHostedMsg() => $_clearField(9);

  @$pb.TagNumber(10)
  $core.bool get supportRecentSyncChunkMessageCountTuning => $_getBF(9);
  @$pb.TagNumber(10)
  set supportRecentSyncChunkMessageCountTuning($core.bool value) =>
      $_setBool(9, value);
  @$pb.TagNumber(10)
  $core.bool hasSupportRecentSyncChunkMessageCountTuning() => $_has(9);
  @$pb.TagNumber(10)
  void clearSupportRecentSyncChunkMessageCountTuning() => $_clearField(10);

  @$pb.TagNumber(11)
  $core.bool get supportHostedGroupMsg => $_getBF(10);
  @$pb.TagNumber(11)
  set supportHostedGroupMsg($core.bool value) => $_setBool(10, value);
  @$pb.TagNumber(11)
  $core.bool hasSupportHostedGroupMsg() => $_has(10);
  @$pb.TagNumber(11)
  void clearSupportHostedGroupMsg() => $_clearField(11);

  @$pb.TagNumber(12)
  $core.bool get supportFbidBotChatHistory => $_getBF(11);
  @$pb.TagNumber(12)
  set supportFbidBotChatHistory($core.bool value) => $_setBool(11, value);
  @$pb.TagNumber(12)
  $core.bool hasSupportFbidBotChatHistory() => $_has(11);
  @$pb.TagNumber(12)
  void clearSupportFbidBotChatHistory() => $_clearField(12);

  @$pb.TagNumber(13)
  $core.bool get supportAddOnHistorySyncMigration => $_getBF(12);
  @$pb.TagNumber(13)
  set supportAddOnHistorySyncMigration($core.bool value) =>
      $_setBool(12, value);
  @$pb.TagNumber(13)
  $core.bool hasSupportAddOnHistorySyncMigration() => $_has(12);
  @$pb.TagNumber(13)
  void clearSupportAddOnHistorySyncMigration() => $_clearField(13);

  @$pb.TagNumber(14)
  $core.bool get supportMessageAssociation => $_getBF(13);
  @$pb.TagNumber(14)
  set supportMessageAssociation($core.bool value) => $_setBool(13, value);
  @$pb.TagNumber(14)
  $core.bool hasSupportMessageAssociation() => $_has(13);
  @$pb.TagNumber(14)
  void clearSupportMessageAssociation() => $_clearField(14);

  @$pb.TagNumber(15)
  $core.bool get supportGroupHistory => $_getBF(14);
  @$pb.TagNumber(15)
  set supportGroupHistory($core.bool value) => $_setBool(14, value);
  @$pb.TagNumber(15)
  $core.bool hasSupportGroupHistory() => $_has(14);
  @$pb.TagNumber(15)
  void clearSupportGroupHistory() => $_clearField(15);

  @$pb.TagNumber(16)
  $core.bool get onDemandReady => $_getBF(15);
  @$pb.TagNumber(16)
  set onDemandReady($core.bool value) => $_setBool(15, value);
  @$pb.TagNumber(16)
  $core.bool hasOnDemandReady() => $_has(15);
  @$pb.TagNumber(16)
  void clearOnDemandReady() => $_clearField(16);

  @$pb.TagNumber(17)
  $core.bool get supportGuestChat => $_getBF(16);
  @$pb.TagNumber(17)
  set supportGuestChat($core.bool value) => $_setBool(16, value);
  @$pb.TagNumber(17)
  $core.bool hasSupportGuestChat() => $_has(16);
  @$pb.TagNumber(17)
  void clearSupportGuestChat() => $_clearField(17);

  @$pb.TagNumber(18)
  $core.bool get completeOnDemandReady => $_getBF(17);
  @$pb.TagNumber(18)
  set completeOnDemandReady($core.bool value) => $_setBool(17, value);
  @$pb.TagNumber(18)
  $core.bool hasCompleteOnDemandReady() => $_has(17);
  @$pb.TagNumber(18)
  void clearCompleteOnDemandReady() => $_clearField(18);

  @$pb.TagNumber(19)
  $core.int get thumbnailSyncDaysLimit => $_getIZ(18);
  @$pb.TagNumber(19)
  set thumbnailSyncDaysLimit($core.int value) => $_setUnsignedInt32(18, value);
  @$pb.TagNumber(19)
  $core.bool hasThumbnailSyncDaysLimit() => $_has(18);
  @$pb.TagNumber(19)
  void clearThumbnailSyncDaysLimit() => $_clearField(19);

  @$pb.TagNumber(20)
  $core.int get initialSyncMaxMessagesPerChat => $_getIZ(19);
  @$pb.TagNumber(20)
  set initialSyncMaxMessagesPerChat($core.int value) =>
      $_setUnsignedInt32(19, value);
  @$pb.TagNumber(20)
  $core.bool hasInitialSyncMaxMessagesPerChat() => $_has(19);
  @$pb.TagNumber(20)
  void clearInitialSyncMaxMessagesPerChat() => $_clearField(20);

  @$pb.TagNumber(21)
  $core.bool get supportManusHistory => $_getBF(20);
  @$pb.TagNumber(21)
  set supportManusHistory($core.bool value) => $_setBool(20, value);
  @$pb.TagNumber(21)
  $core.bool hasSupportManusHistory() => $_has(20);
  @$pb.TagNumber(21)
  void clearSupportManusHistory() => $_clearField(21);

  @$pb.TagNumber(22)
  $core.bool get supportHatchHistory => $_getBF(21);
  @$pb.TagNumber(22)
  set supportHatchHistory($core.bool value) => $_setBool(21, value);
  @$pb.TagNumber(22)
  $core.bool hasSupportHatchHistory() => $_has(21);
  @$pb.TagNumber(22)
  void clearSupportHatchHistory() => $_clearField(22);

  @$pb.TagNumber(23)
  $pb.PbList<$core.String> get supportedBotChannelFbids => $_getList(22);

  @$pb.TagNumber(24)
  $core.bool get supportInlineContacts => $_getBF(23);
  @$pb.TagNumber(24)
  set supportInlineContacts($core.bool value) => $_setBool(23, value);
  @$pb.TagNumber(24)
  $core.bool hasSupportInlineContacts() => $_has(23);
  @$pb.TagNumber(24)
  void clearSupportInlineContacts() => $_clearField(24);
}

class DeviceProps_AppVersion extends $pb.GeneratedMessage {
  factory DeviceProps_AppVersion({
    $core.int? primary,
    $core.int? secondary,
    $core.int? tertiary,
    $core.int? quaternary,
    $core.int? quinary,
  }) {
    final result = DeviceProps_AppVersion._();
    if (primary != null) result.primary = primary;
    if (secondary != null) result.secondary = secondary;
    if (tertiary != null) result.tertiary = tertiary;
    if (quaternary != null) result.quaternary = quaternary;
    if (quinary != null) result.quinary = quinary;
    return result;
  }

  DeviceProps_AppVersion._();

  factory DeviceProps_AppVersion.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeviceProps_AppVersion()..mergeFromBuffer(data, registry);
  factory DeviceProps_AppVersion.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeviceProps_AppVersion()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DeviceProps.AppVersion',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'WACompanionReg'),
      createEmptyInstance: DeviceProps_AppVersion.$_createMessage)
    ..aI(1, _omitFieldNames ? '' : 'primary', fieldType: $pb.PbFieldType.OU3)
    ..aI(2, _omitFieldNames ? '' : 'secondary', fieldType: $pb.PbFieldType.OU3)
    ..aI(3, _omitFieldNames ? '' : 'tertiary', fieldType: $pb.PbFieldType.OU3)
    ..aI(4, _omitFieldNames ? '' : 'quaternary', fieldType: $pb.PbFieldType.OU3)
    ..aI(5, _omitFieldNames ? '' : 'quinary', fieldType: $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeviceProps_AppVersion clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeviceProps_AppVersion copyWith(
          void Function(DeviceProps_AppVersion) updates) =>
      super.copyWith((message) => updates(message as DeviceProps_AppVersion))
          as DeviceProps_AppVersion;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use DeviceProps_AppVersion() / DeviceProps_AppVersion.new instead')
  static DeviceProps_AppVersion create() => DeviceProps_AppVersion._();
  static $pb.GeneratedMessage $_createMessage() => DeviceProps_AppVersion._();
  @$core.override
  DeviceProps_AppVersion createEmptyInstance() => DeviceProps_AppVersion._();
  @$core.pragma('dart2js:noInline')
  static DeviceProps_AppVersion getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<DeviceProps_AppVersion>(
          DeviceProps_AppVersion.$_createMessage);
  static DeviceProps_AppVersion? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get primary => $_getIZ(0);
  @$pb.TagNumber(1)
  set primary($core.int value) => $_setUnsignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasPrimary() => $_has(0);
  @$pb.TagNumber(1)
  void clearPrimary() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get secondary => $_getIZ(1);
  @$pb.TagNumber(2)
  set secondary($core.int value) => $_setUnsignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasSecondary() => $_has(1);
  @$pb.TagNumber(2)
  void clearSecondary() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.int get tertiary => $_getIZ(2);
  @$pb.TagNumber(3)
  set tertiary($core.int value) => $_setUnsignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasTertiary() => $_has(2);
  @$pb.TagNumber(3)
  void clearTertiary() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.int get quaternary => $_getIZ(3);
  @$pb.TagNumber(4)
  set quaternary($core.int value) => $_setUnsignedInt32(3, value);
  @$pb.TagNumber(4)
  $core.bool hasQuaternary() => $_has(3);
  @$pb.TagNumber(4)
  void clearQuaternary() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.int get quinary => $_getIZ(4);
  @$pb.TagNumber(5)
  set quinary($core.int value) => $_setUnsignedInt32(4, value);
  @$pb.TagNumber(5)
  $core.bool hasQuinary() => $_has(4);
  @$pb.TagNumber(5)
  void clearQuinary() => $_clearField(5);
}

class DeviceProps extends $pb.GeneratedMessage {
  factory DeviceProps({
    $core.String? os,
    DeviceProps_AppVersion? version,
    DeviceProps_PlatformType? platformType,
    $core.bool? requireFullSync,
    DeviceProps_HistorySyncConfig? historySyncConfig,
  }) {
    final result = DeviceProps._();
    if (os != null) result.os = os;
    if (version != null) result.version = version;
    if (platformType != null) result.platformType = platformType;
    if (requireFullSync != null) result.requireFullSync = requireFullSync;
    if (historySyncConfig != null) result.historySyncConfig = historySyncConfig;
    return result;
  }

  DeviceProps._();

  factory DeviceProps.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeviceProps()..mergeFromBuffer(data, registry);
  factory DeviceProps.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeviceProps()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DeviceProps',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'WACompanionReg'),
      createEmptyInstance: DeviceProps.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'os')
    ..aOM<DeviceProps_AppVersion>(2, _omitFieldNames ? '' : 'version',
        subBuilder: DeviceProps_AppVersion.$_createMessage)
    ..aE<DeviceProps_PlatformType>(3, _omitFieldNames ? '' : 'platformType',
        protoName: 'platformType', enumValues: DeviceProps_PlatformType.values)
    ..aOB(4, _omitFieldNames ? '' : 'requireFullSync',
        protoName: 'requireFullSync')
    ..aOM<DeviceProps_HistorySyncConfig>(
        5, _omitFieldNames ? '' : 'historySyncConfig',
        protoName: 'historySyncConfig',
        subBuilder: DeviceProps_HistorySyncConfig.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeviceProps clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeviceProps copyWith(void Function(DeviceProps) updates) =>
      super.copyWith((message) => updates(message as DeviceProps))
          as DeviceProps;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use DeviceProps() / DeviceProps.new instead')
  static DeviceProps create() => DeviceProps._();
  static $pb.GeneratedMessage $_createMessage() => DeviceProps._();
  @$core.override
  DeviceProps createEmptyInstance() => DeviceProps._();
  @$core.pragma('dart2js:noInline')
  static DeviceProps getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<DeviceProps>(
          DeviceProps.$_createMessage);
  static DeviceProps? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get os => $_getSZ(0);
  @$pb.TagNumber(1)
  set os($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasOs() => $_has(0);
  @$pb.TagNumber(1)
  void clearOs() => $_clearField(1);

  @$pb.TagNumber(2)
  DeviceProps_AppVersion get version => $_getN(1);
  @$pb.TagNumber(2)
  set version(DeviceProps_AppVersion value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasVersion() => $_has(1);
  @$pb.TagNumber(2)
  void clearVersion() => $_clearField(2);
  @$pb.TagNumber(2)
  DeviceProps_AppVersion ensureVersion() => $_ensure(1);

  @$pb.TagNumber(3)
  DeviceProps_PlatformType get platformType => $_getN(2);
  @$pb.TagNumber(3)
  set platformType(DeviceProps_PlatformType value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasPlatformType() => $_has(2);
  @$pb.TagNumber(3)
  void clearPlatformType() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.bool get requireFullSync => $_getBF(3);
  @$pb.TagNumber(4)
  set requireFullSync($core.bool value) => $_setBool(3, value);
  @$pb.TagNumber(4)
  $core.bool hasRequireFullSync() => $_has(3);
  @$pb.TagNumber(4)
  void clearRequireFullSync() => $_clearField(4);

  @$pb.TagNumber(5)
  DeviceProps_HistorySyncConfig get historySyncConfig => $_getN(4);
  @$pb.TagNumber(5)
  set historySyncConfig(DeviceProps_HistorySyncConfig value) =>
      $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasHistorySyncConfig() => $_has(4);
  @$pb.TagNumber(5)
  void clearHistorySyncConfig() => $_clearField(5);
  @$pb.TagNumber(5)
  DeviceProps_HistorySyncConfig ensureHistorySyncConfig() => $_ensure(4);
}

class CompanionEphemeralIdentity extends $pb.GeneratedMessage {
  factory CompanionEphemeralIdentity({
    $core.List<$core.int>? publicKey,
    DeviceProps_PlatformType? deviceType,
    $core.String? ref,
  }) {
    final result = CompanionEphemeralIdentity._();
    if (publicKey != null) result.publicKey = publicKey;
    if (deviceType != null) result.deviceType = deviceType;
    if (ref != null) result.ref = ref;
    return result;
  }

  CompanionEphemeralIdentity._();

  factory CompanionEphemeralIdentity.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CompanionEphemeralIdentity()..mergeFromBuffer(data, registry);
  factory CompanionEphemeralIdentity.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CompanionEphemeralIdentity()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CompanionEphemeralIdentity',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'WACompanionReg'),
      createEmptyInstance: CompanionEphemeralIdentity.$_createMessage)
    ..a<$core.List<$core.int>>(
        1, _omitFieldNames ? '' : 'publicKey', $pb.PbFieldType.OY,
        protoName: 'publicKey')
    ..aE<DeviceProps_PlatformType>(2, _omitFieldNames ? '' : 'deviceType',
        protoName: 'deviceType', enumValues: DeviceProps_PlatformType.values)
    ..aOS(3, _omitFieldNames ? '' : 'ref')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CompanionEphemeralIdentity clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CompanionEphemeralIdentity copyWith(
          void Function(CompanionEphemeralIdentity) updates) =>
      super.copyWith(
              (message) => updates(message as CompanionEphemeralIdentity))
          as CompanionEphemeralIdentity;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use CompanionEphemeralIdentity() / CompanionEphemeralIdentity.new instead')
  static CompanionEphemeralIdentity create() => CompanionEphemeralIdentity._();
  static $pb.GeneratedMessage $_createMessage() =>
      CompanionEphemeralIdentity._();
  @$core.override
  CompanionEphemeralIdentity createEmptyInstance() =>
      CompanionEphemeralIdentity._();
  @$core.pragma('dart2js:noInline')
  static CompanionEphemeralIdentity getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<CompanionEphemeralIdentity>(
          CompanionEphemeralIdentity.$_createMessage);
  static CompanionEphemeralIdentity? _defaultInstance;

  @$pb.TagNumber(1)
  $core.List<$core.int> get publicKey => $_getN(0);
  @$pb.TagNumber(1)
  set publicKey($core.List<$core.int> value) => $_setBytes(0, value);
  @$pb.TagNumber(1)
  $core.bool hasPublicKey() => $_has(0);
  @$pb.TagNumber(1)
  void clearPublicKey() => $_clearField(1);

  @$pb.TagNumber(2)
  DeviceProps_PlatformType get deviceType => $_getN(1);
  @$pb.TagNumber(2)
  set deviceType(DeviceProps_PlatformType value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasDeviceType() => $_has(1);
  @$pb.TagNumber(2)
  void clearDeviceType() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get ref => $_getSZ(2);
  @$pb.TagNumber(3)
  set ref($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasRef() => $_has(2);
  @$pb.TagNumber(3)
  void clearRef() => $_clearField(3);
}

class CompanionCommitment extends $pb.GeneratedMessage {
  factory CompanionCommitment({
    $core.List<$core.int>? hash,
  }) {
    final result = CompanionCommitment._();
    if (hash != null) result.hash = hash;
    return result;
  }

  CompanionCommitment._();

  factory CompanionCommitment.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CompanionCommitment()..mergeFromBuffer(data, registry);
  factory CompanionCommitment.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CompanionCommitment()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CompanionCommitment',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'WACompanionReg'),
      createEmptyInstance: CompanionCommitment.$_createMessage)
    ..a<$core.List<$core.int>>(
        1, _omitFieldNames ? '' : 'hash', $pb.PbFieldType.OY)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CompanionCommitment clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CompanionCommitment copyWith(void Function(CompanionCommitment) updates) =>
      super.copyWith((message) => updates(message as CompanionCommitment))
          as CompanionCommitment;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core
      .Deprecated('Use CompanionCommitment() / CompanionCommitment.new instead')
  static CompanionCommitment create() => CompanionCommitment._();
  static $pb.GeneratedMessage $_createMessage() => CompanionCommitment._();
  @$core.override
  CompanionCommitment createEmptyInstance() => CompanionCommitment._();
  @$core.pragma('dart2js:noInline')
  static CompanionCommitment getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<CompanionCommitment>(
          CompanionCommitment.$_createMessage);
  static CompanionCommitment? _defaultInstance;

  @$pb.TagNumber(1)
  $core.List<$core.int> get hash => $_getN(0);
  @$pb.TagNumber(1)
  set hash($core.List<$core.int> value) => $_setBytes(0, value);
  @$pb.TagNumber(1)
  $core.bool hasHash() => $_has(0);
  @$pb.TagNumber(1)
  void clearHash() => $_clearField(1);
}

class ProloguePayload extends $pb.GeneratedMessage {
  factory ProloguePayload({
    $core.List<$core.int>? companionEphemeralIdentity,
    CompanionCommitment? commitment,
  }) {
    final result = ProloguePayload._();
    if (companionEphemeralIdentity != null)
      result.companionEphemeralIdentity = companionEphemeralIdentity;
    if (commitment != null) result.commitment = commitment;
    return result;
  }

  ProloguePayload._();

  factory ProloguePayload.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ProloguePayload()..mergeFromBuffer(data, registry);
  factory ProloguePayload.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ProloguePayload()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ProloguePayload',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'WACompanionReg'),
      createEmptyInstance: ProloguePayload.$_createMessage)
    ..a<$core.List<$core.int>>(1,
        _omitFieldNames ? '' : 'companionEphemeralIdentity', $pb.PbFieldType.OY,
        protoName: 'companionEphemeralIdentity')
    ..aOM<CompanionCommitment>(2, _omitFieldNames ? '' : 'commitment',
        subBuilder: CompanionCommitment.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ProloguePayload clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ProloguePayload copyWith(void Function(ProloguePayload) updates) =>
      super.copyWith((message) => updates(message as ProloguePayload))
          as ProloguePayload;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ProloguePayload() / ProloguePayload.new instead')
  static ProloguePayload create() => ProloguePayload._();
  static $pb.GeneratedMessage $_createMessage() => ProloguePayload._();
  @$core.override
  ProloguePayload createEmptyInstance() => ProloguePayload._();
  @$core.pragma('dart2js:noInline')
  static ProloguePayload getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ProloguePayload>(
          ProloguePayload.$_createMessage);
  static ProloguePayload? _defaultInstance;

  @$pb.TagNumber(1)
  $core.List<$core.int> get companionEphemeralIdentity => $_getN(0);
  @$pb.TagNumber(1)
  set companionEphemeralIdentity($core.List<$core.int> value) =>
      $_setBytes(0, value);
  @$pb.TagNumber(1)
  $core.bool hasCompanionEphemeralIdentity() => $_has(0);
  @$pb.TagNumber(1)
  void clearCompanionEphemeralIdentity() => $_clearField(1);

  @$pb.TagNumber(2)
  CompanionCommitment get commitment => $_getN(1);
  @$pb.TagNumber(2)
  set commitment(CompanionCommitment value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasCommitment() => $_has(1);
  @$pb.TagNumber(2)
  void clearCommitment() => $_clearField(2);
  @$pb.TagNumber(2)
  CompanionCommitment ensureCommitment() => $_ensure(1);
}

class PrimaryEphemeralIdentity extends $pb.GeneratedMessage {
  factory PrimaryEphemeralIdentity({
    $core.List<$core.int>? publicKey,
    $core.List<$core.int>? nonce,
  }) {
    final result = PrimaryEphemeralIdentity._();
    if (publicKey != null) result.publicKey = publicKey;
    if (nonce != null) result.nonce = nonce;
    return result;
  }

  PrimaryEphemeralIdentity._();

  factory PrimaryEphemeralIdentity.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PrimaryEphemeralIdentity()..mergeFromBuffer(data, registry);
  factory PrimaryEphemeralIdentity.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PrimaryEphemeralIdentity()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PrimaryEphemeralIdentity',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'WACompanionReg'),
      createEmptyInstance: PrimaryEphemeralIdentity.$_createMessage)
    ..a<$core.List<$core.int>>(
        1, _omitFieldNames ? '' : 'publicKey', $pb.PbFieldType.OY,
        protoName: 'publicKey')
    ..a<$core.List<$core.int>>(
        2, _omitFieldNames ? '' : 'nonce', $pb.PbFieldType.OY)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PrimaryEphemeralIdentity clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PrimaryEphemeralIdentity copyWith(
          void Function(PrimaryEphemeralIdentity) updates) =>
      super.copyWith((message) => updates(message as PrimaryEphemeralIdentity))
          as PrimaryEphemeralIdentity;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use PrimaryEphemeralIdentity() / PrimaryEphemeralIdentity.new instead')
  static PrimaryEphemeralIdentity create() => PrimaryEphemeralIdentity._();
  static $pb.GeneratedMessage $_createMessage() => PrimaryEphemeralIdentity._();
  @$core.override
  PrimaryEphemeralIdentity createEmptyInstance() =>
      PrimaryEphemeralIdentity._();
  @$core.pragma('dart2js:noInline')
  static PrimaryEphemeralIdentity getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<PrimaryEphemeralIdentity>(
          PrimaryEphemeralIdentity.$_createMessage);
  static PrimaryEphemeralIdentity? _defaultInstance;

  @$pb.TagNumber(1)
  $core.List<$core.int> get publicKey => $_getN(0);
  @$pb.TagNumber(1)
  set publicKey($core.List<$core.int> value) => $_setBytes(0, value);
  @$pb.TagNumber(1)
  $core.bool hasPublicKey() => $_has(0);
  @$pb.TagNumber(1)
  void clearPublicKey() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.List<$core.int> get nonce => $_getN(1);
  @$pb.TagNumber(2)
  set nonce($core.List<$core.int> value) => $_setBytes(1, value);
  @$pb.TagNumber(2)
  $core.bool hasNonce() => $_has(1);
  @$pb.TagNumber(2)
  void clearNonce() => $_clearField(2);
}

class PairingRequest extends $pb.GeneratedMessage {
  factory PairingRequest({
    $core.List<$core.int>? companionPublicKey,
    $core.List<$core.int>? companionIdentityKey,
    $core.List<$core.int>? advSecret,
  }) {
    final result = PairingRequest._();
    if (companionPublicKey != null)
      result.companionPublicKey = companionPublicKey;
    if (companionIdentityKey != null)
      result.companionIdentityKey = companionIdentityKey;
    if (advSecret != null) result.advSecret = advSecret;
    return result;
  }

  PairingRequest._();

  factory PairingRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PairingRequest()..mergeFromBuffer(data, registry);
  factory PairingRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PairingRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PairingRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'WACompanionReg'),
      createEmptyInstance: PairingRequest.$_createMessage)
    ..a<$core.List<$core.int>>(
        1, _omitFieldNames ? '' : 'companionPublicKey', $pb.PbFieldType.OY,
        protoName: 'companionPublicKey')
    ..a<$core.List<$core.int>>(
        2, _omitFieldNames ? '' : 'companionIdentityKey', $pb.PbFieldType.OY,
        protoName: 'companionIdentityKey')
    ..a<$core.List<$core.int>>(
        3, _omitFieldNames ? '' : 'advSecret', $pb.PbFieldType.OY,
        protoName: 'advSecret')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PairingRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PairingRequest copyWith(void Function(PairingRequest) updates) =>
      super.copyWith((message) => updates(message as PairingRequest))
          as PairingRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use PairingRequest() / PairingRequest.new instead')
  static PairingRequest create() => PairingRequest._();
  static $pb.GeneratedMessage $_createMessage() => PairingRequest._();
  @$core.override
  PairingRequest createEmptyInstance() => PairingRequest._();
  @$core.pragma('dart2js:noInline')
  static PairingRequest getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<PairingRequest>(
          PairingRequest.$_createMessage);
  static PairingRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.List<$core.int> get companionPublicKey => $_getN(0);
  @$pb.TagNumber(1)
  set companionPublicKey($core.List<$core.int> value) => $_setBytes(0, value);
  @$pb.TagNumber(1)
  $core.bool hasCompanionPublicKey() => $_has(0);
  @$pb.TagNumber(1)
  void clearCompanionPublicKey() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.List<$core.int> get companionIdentityKey => $_getN(1);
  @$pb.TagNumber(2)
  set companionIdentityKey($core.List<$core.int> value) => $_setBytes(1, value);
  @$pb.TagNumber(2)
  $core.bool hasCompanionIdentityKey() => $_has(1);
  @$pb.TagNumber(2)
  void clearCompanionIdentityKey() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.List<$core.int> get advSecret => $_getN(2);
  @$pb.TagNumber(3)
  set advSecret($core.List<$core.int> value) => $_setBytes(2, value);
  @$pb.TagNumber(3)
  $core.bool hasAdvSecret() => $_has(2);
  @$pb.TagNumber(3)
  void clearAdvSecret() => $_clearField(3);
}

class EncryptedPairingRequest extends $pb.GeneratedMessage {
  factory EncryptedPairingRequest({
    $core.List<$core.int>? encryptedPayload,
    $core.List<$core.int>? iV,
  }) {
    final result = EncryptedPairingRequest._();
    if (encryptedPayload != null) result.encryptedPayload = encryptedPayload;
    if (iV != null) result.iV = iV;
    return result;
  }

  EncryptedPairingRequest._();

  factory EncryptedPairingRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      EncryptedPairingRequest()..mergeFromBuffer(data, registry);
  factory EncryptedPairingRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      EncryptedPairingRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'EncryptedPairingRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'WACompanionReg'),
      createEmptyInstance: EncryptedPairingRequest.$_createMessage)
    ..a<$core.List<$core.int>>(
        1, _omitFieldNames ? '' : 'encryptedPayload', $pb.PbFieldType.OY,
        protoName: 'encryptedPayload')
    ..a<$core.List<$core.int>>(
        2, _omitFieldNames ? '' : 'IV', $pb.PbFieldType.OY,
        protoName: 'IV')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  EncryptedPairingRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  EncryptedPairingRequest copyWith(
          void Function(EncryptedPairingRequest) updates) =>
      super.copyWith((message) => updates(message as EncryptedPairingRequest))
          as EncryptedPairingRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use EncryptedPairingRequest() / EncryptedPairingRequest.new instead')
  static EncryptedPairingRequest create() => EncryptedPairingRequest._();
  static $pb.GeneratedMessage $_createMessage() => EncryptedPairingRequest._();
  @$core.override
  EncryptedPairingRequest createEmptyInstance() => EncryptedPairingRequest._();
  @$core.pragma('dart2js:noInline')
  static EncryptedPairingRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<EncryptedPairingRequest>(
          EncryptedPairingRequest.$_createMessage);
  static EncryptedPairingRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.List<$core.int> get encryptedPayload => $_getN(0);
  @$pb.TagNumber(1)
  set encryptedPayload($core.List<$core.int> value) => $_setBytes(0, value);
  @$pb.TagNumber(1)
  $core.bool hasEncryptedPayload() => $_has(0);
  @$pb.TagNumber(1)
  void clearEncryptedPayload() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.List<$core.int> get iV => $_getN(1);
  @$pb.TagNumber(2)
  set iV($core.List<$core.int> value) => $_setBytes(1, value);
  @$pb.TagNumber(2)
  $core.bool hasIV() => $_has(1);
  @$pb.TagNumber(2)
  void clearIV() => $_clearField(2);
}

class ClientPairingProps extends $pb.GeneratedMessage {
  factory ClientPairingProps({
    $core.bool? isChatDbLidMigrated,
    $core.bool? isSyncdPureLidSession,
    $core.bool? isSyncdSnapshotRecoveryEnabled,
    $core.bool? isHsThumbnailSyncEnabled,
    $core.List<$core.int>? subscriptionSyncPayload,
  }) {
    final result = ClientPairingProps._();
    if (isChatDbLidMigrated != null)
      result.isChatDbLidMigrated = isChatDbLidMigrated;
    if (isSyncdPureLidSession != null)
      result.isSyncdPureLidSession = isSyncdPureLidSession;
    if (isSyncdSnapshotRecoveryEnabled != null)
      result.isSyncdSnapshotRecoveryEnabled = isSyncdSnapshotRecoveryEnabled;
    if (isHsThumbnailSyncEnabled != null)
      result.isHsThumbnailSyncEnabled = isHsThumbnailSyncEnabled;
    if (subscriptionSyncPayload != null)
      result.subscriptionSyncPayload = subscriptionSyncPayload;
    return result;
  }

  ClientPairingProps._();

  factory ClientPairingProps.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ClientPairingProps()..mergeFromBuffer(data, registry);
  factory ClientPairingProps.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ClientPairingProps()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ClientPairingProps',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'WACompanionReg'),
      createEmptyInstance: ClientPairingProps.$_createMessage)
    ..aOB(1, _omitFieldNames ? '' : 'isChatDbLidMigrated',
        protoName: 'isChatDbLidMigrated')
    ..aOB(2, _omitFieldNames ? '' : 'isSyncdPureLidSession',
        protoName: 'isSyncdPureLidSession')
    ..aOB(3, _omitFieldNames ? '' : 'isSyncdSnapshotRecoveryEnabled',
        protoName: 'isSyncdSnapshotRecoveryEnabled')
    ..aOB(4, _omitFieldNames ? '' : 'isHsThumbnailSyncEnabled',
        protoName: 'isHsThumbnailSyncEnabled')
    ..a<$core.List<$core.int>>(
        5, _omitFieldNames ? '' : 'subscriptionSyncPayload', $pb.PbFieldType.OY,
        protoName: 'subscriptionSyncPayload')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ClientPairingProps clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ClientPairingProps copyWith(void Function(ClientPairingProps) updates) =>
      super.copyWith((message) => updates(message as ClientPairingProps))
          as ClientPairingProps;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ClientPairingProps() / ClientPairingProps.new instead')
  static ClientPairingProps create() => ClientPairingProps._();
  static $pb.GeneratedMessage $_createMessage() => ClientPairingProps._();
  @$core.override
  ClientPairingProps createEmptyInstance() => ClientPairingProps._();
  @$core.pragma('dart2js:noInline')
  static ClientPairingProps getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ClientPairingProps>(
          ClientPairingProps.$_createMessage);
  static ClientPairingProps? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get isChatDbLidMigrated => $_getBF(0);
  @$pb.TagNumber(1)
  set isChatDbLidMigrated($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasIsChatDbLidMigrated() => $_has(0);
  @$pb.TagNumber(1)
  void clearIsChatDbLidMigrated() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.bool get isSyncdPureLidSession => $_getBF(1);
  @$pb.TagNumber(2)
  set isSyncdPureLidSession($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasIsSyncdPureLidSession() => $_has(1);
  @$pb.TagNumber(2)
  void clearIsSyncdPureLidSession() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.bool get isSyncdSnapshotRecoveryEnabled => $_getBF(2);
  @$pb.TagNumber(3)
  set isSyncdSnapshotRecoveryEnabled($core.bool value) => $_setBool(2, value);
  @$pb.TagNumber(3)
  $core.bool hasIsSyncdSnapshotRecoveryEnabled() => $_has(2);
  @$pb.TagNumber(3)
  void clearIsSyncdSnapshotRecoveryEnabled() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.bool get isHsThumbnailSyncEnabled => $_getBF(3);
  @$pb.TagNumber(4)
  set isHsThumbnailSyncEnabled($core.bool value) => $_setBool(3, value);
  @$pb.TagNumber(4)
  $core.bool hasIsHsThumbnailSyncEnabled() => $_has(3);
  @$pb.TagNumber(4)
  void clearIsHsThumbnailSyncEnabled() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.List<$core.int> get subscriptionSyncPayload => $_getN(4);
  @$pb.TagNumber(5)
  set subscriptionSyncPayload($core.List<$core.int> value) =>
      $_setBytes(4, value);
  @$pb.TagNumber(5)
  $core.bool hasSubscriptionSyncPayload() => $_has(4);
  @$pb.TagNumber(5)
  void clearSubscriptionSyncPayload() => $_clearField(5);
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
