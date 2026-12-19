// This is a generated file - do not edit.
//
// Generated from waHistorySync/WAWebProtobufsHistorySync.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:fixnum/fixnum.dart' as $fixnum;
import 'package:protobuf/protobuf.dart' as $pb;

import '../waAea/WAWebProtobufsAea.pbenum.dart' as $5;
import '../waChatLockSettings/WAWebProtobufsChatLockSettings.pb.dart' as $4;
import '../waCommon/WACommon.pb.dart' as $3;
import '../waE2E/WAWebProtobufsE2E.pb.dart' as $2;
import '../waSyncAction/WAWebProtobufSyncAction.pb.dart' as $1;
import '../waWeb/WAWebProtobufsWeb.pb.dart' as $0;
import 'WAWebProtobufsHistorySync.pbenum.dart';

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

export 'WAWebProtobufsHistorySync.pbenum.dart';

class HistorySync extends $pb.GeneratedMessage {
  factory HistorySync({
    HistorySync_HistorySyncType? syncType,
    $core.Iterable<Conversation>? conversations,
    $core.Iterable<$0.WebMessageInfo>? statusV3Messages,
    $core.int? chunkOrder,
    $core.int? progress,
    $core.Iterable<Pushname>? pushnames,
    GlobalSettings? globalSettings,
    $core.List<$core.int>? threadIDUserSecret,
    $core.int? threadDsTimeframeOffset,
    $core.Iterable<StickerMetadata>? recentStickers,
    $core.Iterable<PastParticipants>? pastParticipants,
    $core.Iterable<$1.CallLogRecord>? callLogRecords,
    HistorySync_BotAIWaitListState? aiWaitListState,
    $core.Iterable<PhoneNumberToLIDMapping>? phoneNumberToLidMappings,
    $core.String? companionMetaNonce,
    $core.List<$core.int>? shareableChatIdentifierEncryptionKey,
    $core.Iterable<Account>? accounts,
    $core.List<$core.int>? nctSalt,
    $core.Iterable<InlineContact>? inlineContacts,
    $core.bool? inlineContactsProvided,
    $core.Iterable<StickerMetadata>? favoriteStickers,
    OmittedConversationMetadata? omittedConversationMetadata,
    $core.String? omittedConversationMetadataSnapshotID,
    $core.List<$core.int>? spieKey,
  }) {
    final result = HistorySync._();
    if (syncType != null) result.syncType = syncType;
    if (conversations != null) result.conversations.addAll(conversations);
    if (statusV3Messages != null)
      result.statusV3Messages.addAll(statusV3Messages);
    if (chunkOrder != null) result.chunkOrder = chunkOrder;
    if (progress != null) result.progress = progress;
    if (pushnames != null) result.pushnames.addAll(pushnames);
    if (globalSettings != null) result.globalSettings = globalSettings;
    if (threadIDUserSecret != null)
      result.threadIDUserSecret = threadIDUserSecret;
    if (threadDsTimeframeOffset != null)
      result.threadDsTimeframeOffset = threadDsTimeframeOffset;
    if (recentStickers != null) result.recentStickers.addAll(recentStickers);
    if (pastParticipants != null)
      result.pastParticipants.addAll(pastParticipants);
    if (callLogRecords != null) result.callLogRecords.addAll(callLogRecords);
    if (aiWaitListState != null) result.aiWaitListState = aiWaitListState;
    if (phoneNumberToLidMappings != null)
      result.phoneNumberToLidMappings.addAll(phoneNumberToLidMappings);
    if (companionMetaNonce != null)
      result.companionMetaNonce = companionMetaNonce;
    if (shareableChatIdentifierEncryptionKey != null)
      result.shareableChatIdentifierEncryptionKey =
          shareableChatIdentifierEncryptionKey;
    if (accounts != null) result.accounts.addAll(accounts);
    if (nctSalt != null) result.nctSalt = nctSalt;
    if (inlineContacts != null) result.inlineContacts.addAll(inlineContacts);
    if (inlineContactsProvided != null)
      result.inlineContactsProvided = inlineContactsProvided;
    if (favoriteStickers != null)
      result.favoriteStickers.addAll(favoriteStickers);
    if (omittedConversationMetadata != null)
      result.omittedConversationMetadata = omittedConversationMetadata;
    if (omittedConversationMetadataSnapshotID != null)
      result.omittedConversationMetadataSnapshotID =
          omittedConversationMetadataSnapshotID;
    if (spieKey != null) result.spieKey = spieKey;
    return result;
  }

  HistorySync._();

  factory HistorySync.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      HistorySync()..mergeFromBuffer(data, registry);
  factory HistorySync.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      HistorySync()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'HistorySync',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufsHistorySync'),
      createEmptyInstance: HistorySync.$_createMessage)
    ..aE<HistorySync_HistorySyncType>(1, _omitFieldNames ? '' : 'syncType',
        protoName: 'syncType',
        fieldType: $pb.PbFieldType.QE,
        enumValues: HistorySync_HistorySyncType.values)
    ..pPM<Conversation>(2, _omitFieldNames ? '' : 'conversations',
        subBuilder: Conversation.$_createMessage)
    ..pPM<$0.WebMessageInfo>(3, _omitFieldNames ? '' : 'statusV3Messages',
        protoName: 'statusV3Messages',
        subBuilder: $0.WebMessageInfo.$_createMessage)
    ..aI(5, _omitFieldNames ? '' : 'chunkOrder',
        protoName: 'chunkOrder', fieldType: $pb.PbFieldType.OU3)
    ..aI(6, _omitFieldNames ? '' : 'progress', fieldType: $pb.PbFieldType.OU3)
    ..pPM<Pushname>(7, _omitFieldNames ? '' : 'pushnames',
        subBuilder: Pushname.$_createMessage)
    ..aOM<GlobalSettings>(8, _omitFieldNames ? '' : 'globalSettings',
        protoName: 'globalSettings', subBuilder: GlobalSettings.$_createMessage)
    ..a<$core.List<$core.int>>(
        9, _omitFieldNames ? '' : 'threadIDUserSecret', $pb.PbFieldType.OY,
        protoName: 'threadIDUserSecret')
    ..aI(10, _omitFieldNames ? '' : 'threadDsTimeframeOffset',
        protoName: 'threadDsTimeframeOffset', fieldType: $pb.PbFieldType.OU3)
    ..pPM<StickerMetadata>(11, _omitFieldNames ? '' : 'recentStickers',
        protoName: 'recentStickers',
        subBuilder: StickerMetadata.$_createMessage)
    ..pPM<PastParticipants>(12, _omitFieldNames ? '' : 'pastParticipants',
        protoName: 'pastParticipants',
        subBuilder: PastParticipants.$_createMessage)
    ..pPM<$1.CallLogRecord>(13, _omitFieldNames ? '' : 'callLogRecords',
        protoName: 'callLogRecords',
        subBuilder: $1.CallLogRecord.$_createMessage)
    ..aE<HistorySync_BotAIWaitListState>(
        14, _omitFieldNames ? '' : 'aiWaitListState',
        protoName: 'aiWaitListState',
        enumValues: HistorySync_BotAIWaitListState.values)
    ..pPM<PhoneNumberToLIDMapping>(
        15, _omitFieldNames ? '' : 'phoneNumberToLidMappings',
        protoName: 'phoneNumberToLidMappings',
        subBuilder: PhoneNumberToLIDMapping.$_createMessage)
    ..aOS(16, _omitFieldNames ? '' : 'companionMetaNonce',
        protoName: 'companionMetaNonce')
    ..a<$core.List<$core.int>>(
        17,
        _omitFieldNames ? '' : 'shareableChatIdentifierEncryptionKey',
        $pb.PbFieldType.OY,
        protoName: 'shareableChatIdentifierEncryptionKey')
    ..pPM<Account>(18, _omitFieldNames ? '' : 'accounts',
        subBuilder: Account.$_createMessage)
    ..a<$core.List<$core.int>>(
        19, _omitFieldNames ? '' : 'nctSalt', $pb.PbFieldType.OY,
        protoName: 'nctSalt')
    ..pPM<InlineContact>(20, _omitFieldNames ? '' : 'inlineContacts',
        protoName: 'inlineContacts', subBuilder: InlineContact.$_createMessage)
    ..aOB(21, _omitFieldNames ? '' : 'inlineContactsProvided',
        protoName: 'inlineContactsProvided')
    ..pPM<StickerMetadata>(22, _omitFieldNames ? '' : 'favoriteStickers',
        protoName: 'favoriteStickers',
        subBuilder: StickerMetadata.$_createMessage)
    ..aOM<OmittedConversationMetadata>(
        25, _omitFieldNames ? '' : 'omittedConversationMetadata',
        protoName: 'omittedConversationMetadata',
        subBuilder: OmittedConversationMetadata.$_createMessage)
    ..aOS(26, _omitFieldNames ? '' : 'omittedConversationMetadataSnapshotID',
        protoName: 'omittedConversationMetadataSnapshotID')
    ..a<$core.List<$core.int>>(
        27, _omitFieldNames ? '' : 'spieKey', $pb.PbFieldType.OY,
        protoName: 'spieKey');

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  HistorySync clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  HistorySync copyWith(void Function(HistorySync) updates) =>
      super.copyWith((message) => updates(message as HistorySync))
          as HistorySync;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use HistorySync() / HistorySync.new instead')
  static HistorySync create() => HistorySync._();
  static $pb.GeneratedMessage $_createMessage() => HistorySync._();
  @$core.override
  HistorySync createEmptyInstance() => HistorySync._();
  @$core.pragma('dart2js:noInline')
  static HistorySync getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<HistorySync>(
          HistorySync.$_createMessage);
  static HistorySync? _defaultInstance;

  @$pb.TagNumber(1)
  HistorySync_HistorySyncType get syncType => $_getN(0);
  @$pb.TagNumber(1)
  set syncType(HistorySync_HistorySyncType value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasSyncType() => $_has(0);
  @$pb.TagNumber(1)
  void clearSyncType() => $_clearField(1);

  @$pb.TagNumber(2)
  $pb.PbList<Conversation> get conversations => $_getList(1);

  @$pb.TagNumber(3)
  $pb.PbList<$0.WebMessageInfo> get statusV3Messages => $_getList(2);

  @$pb.TagNumber(5)
  $core.int get chunkOrder => $_getIZ(3);
  @$pb.TagNumber(5)
  set chunkOrder($core.int value) => $_setUnsignedInt32(3, value);
  @$pb.TagNumber(5)
  $core.bool hasChunkOrder() => $_has(3);
  @$pb.TagNumber(5)
  void clearChunkOrder() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.int get progress => $_getIZ(4);
  @$pb.TagNumber(6)
  set progress($core.int value) => $_setUnsignedInt32(4, value);
  @$pb.TagNumber(6)
  $core.bool hasProgress() => $_has(4);
  @$pb.TagNumber(6)
  void clearProgress() => $_clearField(6);

  @$pb.TagNumber(7)
  $pb.PbList<Pushname> get pushnames => $_getList(5);

  @$pb.TagNumber(8)
  GlobalSettings get globalSettings => $_getN(6);
  @$pb.TagNumber(8)
  set globalSettings(GlobalSettings value) => $_setField(8, value);
  @$pb.TagNumber(8)
  $core.bool hasGlobalSettings() => $_has(6);
  @$pb.TagNumber(8)
  void clearGlobalSettings() => $_clearField(8);
  @$pb.TagNumber(8)
  GlobalSettings ensureGlobalSettings() => $_ensure(6);

  @$pb.TagNumber(9)
  $core.List<$core.int> get threadIDUserSecret => $_getN(7);
  @$pb.TagNumber(9)
  set threadIDUserSecret($core.List<$core.int> value) => $_setBytes(7, value);
  @$pb.TagNumber(9)
  $core.bool hasThreadIDUserSecret() => $_has(7);
  @$pb.TagNumber(9)
  void clearThreadIDUserSecret() => $_clearField(9);

  @$pb.TagNumber(10)
  $core.int get threadDsTimeframeOffset => $_getIZ(8);
  @$pb.TagNumber(10)
  set threadDsTimeframeOffset($core.int value) => $_setUnsignedInt32(8, value);
  @$pb.TagNumber(10)
  $core.bool hasThreadDsTimeframeOffset() => $_has(8);
  @$pb.TagNumber(10)
  void clearThreadDsTimeframeOffset() => $_clearField(10);

  @$pb.TagNumber(11)
  $pb.PbList<StickerMetadata> get recentStickers => $_getList(9);

  @$pb.TagNumber(12)
  $pb.PbList<PastParticipants> get pastParticipants => $_getList(10);

  @$pb.TagNumber(13)
  $pb.PbList<$1.CallLogRecord> get callLogRecords => $_getList(11);

  @$pb.TagNumber(14)
  HistorySync_BotAIWaitListState get aiWaitListState => $_getN(12);
  @$pb.TagNumber(14)
  set aiWaitListState(HistorySync_BotAIWaitListState value) =>
      $_setField(14, value);
  @$pb.TagNumber(14)
  $core.bool hasAiWaitListState() => $_has(12);
  @$pb.TagNumber(14)
  void clearAiWaitListState() => $_clearField(14);

  @$pb.TagNumber(15)
  $pb.PbList<PhoneNumberToLIDMapping> get phoneNumberToLidMappings =>
      $_getList(13);

  @$pb.TagNumber(16)
  $core.String get companionMetaNonce => $_getSZ(14);
  @$pb.TagNumber(16)
  set companionMetaNonce($core.String value) => $_setString(14, value);
  @$pb.TagNumber(16)
  $core.bool hasCompanionMetaNonce() => $_has(14);
  @$pb.TagNumber(16)
  void clearCompanionMetaNonce() => $_clearField(16);

  @$pb.TagNumber(17)
  $core.List<$core.int> get shareableChatIdentifierEncryptionKey => $_getN(15);
  @$pb.TagNumber(17)
  set shareableChatIdentifierEncryptionKey($core.List<$core.int> value) =>
      $_setBytes(15, value);
  @$pb.TagNumber(17)
  $core.bool hasShareableChatIdentifierEncryptionKey() => $_has(15);
  @$pb.TagNumber(17)
  void clearShareableChatIdentifierEncryptionKey() => $_clearField(17);

  @$pb.TagNumber(18)
  $pb.PbList<Account> get accounts => $_getList(16);

  @$pb.TagNumber(19)
  $core.List<$core.int> get nctSalt => $_getN(17);
  @$pb.TagNumber(19)
  set nctSalt($core.List<$core.int> value) => $_setBytes(17, value);
  @$pb.TagNumber(19)
  $core.bool hasNctSalt() => $_has(17);
  @$pb.TagNumber(19)
  void clearNctSalt() => $_clearField(19);

  @$pb.TagNumber(20)
  $pb.PbList<InlineContact> get inlineContacts => $_getList(18);

  @$pb.TagNumber(21)
  $core.bool get inlineContactsProvided => $_getBF(19);
  @$pb.TagNumber(21)
  set inlineContactsProvided($core.bool value) => $_setBool(19, value);
  @$pb.TagNumber(21)
  $core.bool hasInlineContactsProvided() => $_has(19);
  @$pb.TagNumber(21)
  void clearInlineContactsProvided() => $_clearField(21);

  @$pb.TagNumber(22)
  $pb.PbList<StickerMetadata> get favoriteStickers => $_getList(20);

  @$pb.TagNumber(25)
  OmittedConversationMetadata get omittedConversationMetadata => $_getN(21);
  @$pb.TagNumber(25)
  set omittedConversationMetadata(OmittedConversationMetadata value) =>
      $_setField(25, value);
  @$pb.TagNumber(25)
  $core.bool hasOmittedConversationMetadata() => $_has(21);
  @$pb.TagNumber(25)
  void clearOmittedConversationMetadata() => $_clearField(25);
  @$pb.TagNumber(25)
  OmittedConversationMetadata ensureOmittedConversationMetadata() =>
      $_ensure(21);

  @$pb.TagNumber(26)
  $core.String get omittedConversationMetadataSnapshotID => $_getSZ(22);
  @$pb.TagNumber(26)
  set omittedConversationMetadataSnapshotID($core.String value) =>
      $_setString(22, value);
  @$pb.TagNumber(26)
  $core.bool hasOmittedConversationMetadataSnapshotID() => $_has(22);
  @$pb.TagNumber(26)
  void clearOmittedConversationMetadataSnapshotID() => $_clearField(26);

  @$pb.TagNumber(27)
  $core.List<$core.int> get spieKey => $_getN(23);
  @$pb.TagNumber(27)
  set spieKey($core.List<$core.int> value) => $_setBytes(23, value);
  @$pb.TagNumber(27)
  $core.bool hasSpieKey() => $_has(23);
  @$pb.TagNumber(27)
  void clearSpieKey() => $_clearField(27);
}

class Conversation extends $pb.GeneratedMessage {
  factory Conversation({
    $core.String? iD,
    $core.Iterable<HistorySyncMsg>? messages,
    $core.String? newJID,
    $core.String? oldJID,
    $fixnum.Int64? lastMsgTimestamp,
    $core.int? unreadCount,
    $core.bool? readOnly,
    $core.bool? endOfHistoryTransfer,
    $core.int? ephemeralExpiration,
    $fixnum.Int64? ephemeralSettingTimestamp,
    Conversation_EndOfHistoryTransferType? endOfHistoryTransferType,
    $fixnum.Int64? conversationTimestamp,
    $core.String? name,
    $core.String? pHash,
    $core.bool? notSpam,
    $core.bool? archived,
    $2.DisappearingMode? disappearingMode,
    $core.int? unreadMentionCount,
    $core.bool? markedAsUnread,
    $core.Iterable<GroupParticipant>? participant,
    $core.List<$core.int>? tcToken,
    $fixnum.Int64? tcTokenTimestamp,
    $core.List<$core.int>? contactPrimaryIdentityKey,
    $core.int? pinned,
    $fixnum.Int64? muteEndTime,
    WallpaperSettings? wallpaper,
    MediaVisibility? mediaVisibility,
    $fixnum.Int64? tcTokenSenderTimestamp,
    $core.bool? suspended,
    $core.bool? terminated,
    $fixnum.Int64? createdAt,
    $core.String? createdBy,
    $core.String? description,
    $core.bool? support,
    $core.bool? isParentGroup,
    $core.bool? isDefaultSubgroup,
    $core.String? parentGroupID,
    $core.String? displayName,
    $core.String? pnJID,
    $core.bool? shareOwnPn,
    $core.bool? pnhDuplicateLidThread,
    $core.String? lidJID,
    $core.String? username,
    $core.String? lidOriginType,
    $core.int? commentsCount,
    $core.bool? locked,
    PrivacySystemMessage? systemMessageToInsert,
    $core.bool? capiCreatedGroup,
    $core.String? accountLid,
    $core.bool? limitSharing,
    $fixnum.Int64? limitSharingSettingTimestamp,
    $3.LimitSharing_Trigger? limitSharingTrigger,
    $core.bool? limitSharingInitiatedByMe,
    $core.bool? maibaAiThreadEnabled,
    $core.bool? isMarketingMessageThread,
    $core.bool? isSenderNewAccount,
    $core.int? afterReadDuration,
    $core.bool? isSenderSuspicious,
    Conversation_GroupAppealStatus? appealStatus,
    $fixnum.Int64? appealUpdateTime,
    $core.String? authAgentParentCompanyName,
    $core.String? authAgentObaPhoneNumber,
    IdentityVerificationState? identityVerification,
    $3.ACP2Setting? acp2Setting,
    $core.bool? acp2HistoryWithheld,
    $core.Iterable<GroupRootKey>? groupRootKeys,
    $core.bool? isWorkGroup,
    $core.int? nonE2EeType,
    $5.NonE2EEAttestation_AccountType? contactAccountEncryptionAttestationType,
    $core.int? unreadReplyToMyMessageCount,
    ConversationDraft? draft,
  }) {
    final result = Conversation._();
    if (iD != null) result.iD = iD;
    if (messages != null) result.messages.addAll(messages);
    if (newJID != null) result.newJID = newJID;
    if (oldJID != null) result.oldJID = oldJID;
    if (lastMsgTimestamp != null) result.lastMsgTimestamp = lastMsgTimestamp;
    if (unreadCount != null) result.unreadCount = unreadCount;
    if (readOnly != null) result.readOnly = readOnly;
    if (endOfHistoryTransfer != null)
      result.endOfHistoryTransfer = endOfHistoryTransfer;
    if (ephemeralExpiration != null)
      result.ephemeralExpiration = ephemeralExpiration;
    if (ephemeralSettingTimestamp != null)
      result.ephemeralSettingTimestamp = ephemeralSettingTimestamp;
    if (endOfHistoryTransferType != null)
      result.endOfHistoryTransferType = endOfHistoryTransferType;
    if (conversationTimestamp != null)
      result.conversationTimestamp = conversationTimestamp;
    if (name != null) result.name = name;
    if (pHash != null) result.pHash = pHash;
    if (notSpam != null) result.notSpam = notSpam;
    if (archived != null) result.archived = archived;
    if (disappearingMode != null) result.disappearingMode = disappearingMode;
    if (unreadMentionCount != null)
      result.unreadMentionCount = unreadMentionCount;
    if (markedAsUnread != null) result.markedAsUnread = markedAsUnread;
    if (participant != null) result.participant.addAll(participant);
    if (tcToken != null) result.tcToken = tcToken;
    if (tcTokenTimestamp != null) result.tcTokenTimestamp = tcTokenTimestamp;
    if (contactPrimaryIdentityKey != null)
      result.contactPrimaryIdentityKey = contactPrimaryIdentityKey;
    if (pinned != null) result.pinned = pinned;
    if (muteEndTime != null) result.muteEndTime = muteEndTime;
    if (wallpaper != null) result.wallpaper = wallpaper;
    if (mediaVisibility != null) result.mediaVisibility = mediaVisibility;
    if (tcTokenSenderTimestamp != null)
      result.tcTokenSenderTimestamp = tcTokenSenderTimestamp;
    if (suspended != null) result.suspended = suspended;
    if (terminated != null) result.terminated = terminated;
    if (createdAt != null) result.createdAt = createdAt;
    if (createdBy != null) result.createdBy = createdBy;
    if (description != null) result.description = description;
    if (support != null) result.support = support;
    if (isParentGroup != null) result.isParentGroup = isParentGroup;
    if (isDefaultSubgroup != null) result.isDefaultSubgroup = isDefaultSubgroup;
    if (parentGroupID != null) result.parentGroupID = parentGroupID;
    if (displayName != null) result.displayName = displayName;
    if (pnJID != null) result.pnJID = pnJID;
    if (shareOwnPn != null) result.shareOwnPn = shareOwnPn;
    if (pnhDuplicateLidThread != null)
      result.pnhDuplicateLidThread = pnhDuplicateLidThread;
    if (lidJID != null) result.lidJID = lidJID;
    if (username != null) result.username = username;
    if (lidOriginType != null) result.lidOriginType = lidOriginType;
    if (commentsCount != null) result.commentsCount = commentsCount;
    if (locked != null) result.locked = locked;
    if (systemMessageToInsert != null)
      result.systemMessageToInsert = systemMessageToInsert;
    if (capiCreatedGroup != null) result.capiCreatedGroup = capiCreatedGroup;
    if (accountLid != null) result.accountLid = accountLid;
    if (limitSharing != null) result.limitSharing = limitSharing;
    if (limitSharingSettingTimestamp != null)
      result.limitSharingSettingTimestamp = limitSharingSettingTimestamp;
    if (limitSharingTrigger != null)
      result.limitSharingTrigger = limitSharingTrigger;
    if (limitSharingInitiatedByMe != null)
      result.limitSharingInitiatedByMe = limitSharingInitiatedByMe;
    if (maibaAiThreadEnabled != null)
      result.maibaAiThreadEnabled = maibaAiThreadEnabled;
    if (isMarketingMessageThread != null)
      result.isMarketingMessageThread = isMarketingMessageThread;
    if (isSenderNewAccount != null)
      result.isSenderNewAccount = isSenderNewAccount;
    if (afterReadDuration != null) result.afterReadDuration = afterReadDuration;
    if (isSenderSuspicious != null)
      result.isSenderSuspicious = isSenderSuspicious;
    if (appealStatus != null) result.appealStatus = appealStatus;
    if (appealUpdateTime != null) result.appealUpdateTime = appealUpdateTime;
    if (authAgentParentCompanyName != null)
      result.authAgentParentCompanyName = authAgentParentCompanyName;
    if (authAgentObaPhoneNumber != null)
      result.authAgentObaPhoneNumber = authAgentObaPhoneNumber;
    if (identityVerification != null)
      result.identityVerification = identityVerification;
    if (acp2Setting != null) result.acp2Setting = acp2Setting;
    if (acp2HistoryWithheld != null)
      result.acp2HistoryWithheld = acp2HistoryWithheld;
    if (groupRootKeys != null) result.groupRootKeys.addAll(groupRootKeys);
    if (isWorkGroup != null) result.isWorkGroup = isWorkGroup;
    if (nonE2EeType != null) result.nonE2EeType = nonE2EeType;
    if (contactAccountEncryptionAttestationType != null)
      result.contactAccountEncryptionAttestationType =
          contactAccountEncryptionAttestationType;
    if (unreadReplyToMyMessageCount != null)
      result.unreadReplyToMyMessageCount = unreadReplyToMyMessageCount;
    if (draft != null) result.draft = draft;
    return result;
  }

  Conversation._();

  factory Conversation.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Conversation()..mergeFromBuffer(data, registry);
  factory Conversation.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Conversation()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'Conversation',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufsHistorySync'),
      createEmptyInstance: Conversation.$_createMessage)
    ..aQS(1, _omitFieldNames ? '' : 'ID', protoName: 'ID')
    ..pPM<HistorySyncMsg>(2, _omitFieldNames ? '' : 'messages',
        subBuilder: HistorySyncMsg.$_createMessage)
    ..aOS(3, _omitFieldNames ? '' : 'newJID', protoName: 'newJID')
    ..aOS(4, _omitFieldNames ? '' : 'oldJID', protoName: 'oldJID')
    ..a<$fixnum.Int64>(
        5, _omitFieldNames ? '' : 'lastMsgTimestamp', $pb.PbFieldType.OU6,
        protoName: 'lastMsgTimestamp', defaultOrMaker: $fixnum.Int64.ZERO)
    ..aI(6, _omitFieldNames ? '' : 'unreadCount',
        protoName: 'unreadCount', fieldType: $pb.PbFieldType.OU3)
    ..aOB(7, _omitFieldNames ? '' : 'readOnly', protoName: 'readOnly')
    ..aOB(8, _omitFieldNames ? '' : 'endOfHistoryTransfer',
        protoName: 'endOfHistoryTransfer')
    ..aI(9, _omitFieldNames ? '' : 'ephemeralExpiration',
        protoName: 'ephemeralExpiration', fieldType: $pb.PbFieldType.OU3)
    ..aInt64(10, _omitFieldNames ? '' : 'ephemeralSettingTimestamp',
        protoName: 'ephemeralSettingTimestamp')
    ..aE<Conversation_EndOfHistoryTransferType>(
        11, _omitFieldNames ? '' : 'endOfHistoryTransferType',
        protoName: 'endOfHistoryTransferType',
        enumValues: Conversation_EndOfHistoryTransferType.values)
    ..a<$fixnum.Int64>(
        12, _omitFieldNames ? '' : 'conversationTimestamp', $pb.PbFieldType.OU6,
        protoName: 'conversationTimestamp', defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOS(13, _omitFieldNames ? '' : 'name')
    ..aOS(14, _omitFieldNames ? '' : 'pHash', protoName: 'pHash')
    ..aOB(15, _omitFieldNames ? '' : 'notSpam', protoName: 'notSpam')
    ..aOB(16, _omitFieldNames ? '' : 'archived')
    ..aOM<$2.DisappearingMode>(17, _omitFieldNames ? '' : 'disappearingMode',
        protoName: 'disappearingMode',
        subBuilder: $2.DisappearingMode.$_createMessage)
    ..aI(18, _omitFieldNames ? '' : 'unreadMentionCount',
        protoName: 'unreadMentionCount', fieldType: $pb.PbFieldType.OU3)
    ..aOB(19, _omitFieldNames ? '' : 'markedAsUnread',
        protoName: 'markedAsUnread')
    ..pPM<GroupParticipant>(20, _omitFieldNames ? '' : 'participant',
        subBuilder: GroupParticipant.$_createMessage)
    ..a<$core.List<$core.int>>(
        21, _omitFieldNames ? '' : 'tcToken', $pb.PbFieldType.OY,
        protoName: 'tcToken')
    ..a<$fixnum.Int64>(
        22, _omitFieldNames ? '' : 'tcTokenTimestamp', $pb.PbFieldType.OU6,
        protoName: 'tcTokenTimestamp', defaultOrMaker: $fixnum.Int64.ZERO)
    ..a<$core.List<$core.int>>(23,
        _omitFieldNames ? '' : 'contactPrimaryIdentityKey', $pb.PbFieldType.OY,
        protoName: 'contactPrimaryIdentityKey')
    ..aI(24, _omitFieldNames ? '' : 'pinned', fieldType: $pb.PbFieldType.OU3)
    ..a<$fixnum.Int64>(
        25, _omitFieldNames ? '' : 'muteEndTime', $pb.PbFieldType.OU6,
        protoName: 'muteEndTime', defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOM<WallpaperSettings>(26, _omitFieldNames ? '' : 'wallpaper',
        subBuilder: WallpaperSettings.$_createMessage)
    ..aE<MediaVisibility>(27, _omitFieldNames ? '' : 'mediaVisibility',
        protoName: 'mediaVisibility', enumValues: MediaVisibility.values)
    ..a<$fixnum.Int64>(28, _omitFieldNames ? '' : 'tcTokenSenderTimestamp',
        $pb.PbFieldType.OU6,
        protoName: 'tcTokenSenderTimestamp', defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOB(29, _omitFieldNames ? '' : 'suspended')
    ..aOB(30, _omitFieldNames ? '' : 'terminated')
    ..a<$fixnum.Int64>(
        31, _omitFieldNames ? '' : 'createdAt', $pb.PbFieldType.OU6,
        protoName: 'createdAt', defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOS(32, _omitFieldNames ? '' : 'createdBy', protoName: 'createdBy')
    ..aOS(33, _omitFieldNames ? '' : 'description')
    ..aOB(34, _omitFieldNames ? '' : 'support')
    ..aOB(35, _omitFieldNames ? '' : 'isParentGroup',
        protoName: 'isParentGroup')
    ..aOB(36, _omitFieldNames ? '' : 'isDefaultSubgroup',
        protoName: 'isDefaultSubgroup')
    ..aOS(37, _omitFieldNames ? '' : 'parentGroupID',
        protoName: 'parentGroupID')
    ..aOS(38, _omitFieldNames ? '' : 'displayName', protoName: 'displayName')
    ..aOS(39, _omitFieldNames ? '' : 'pnJID', protoName: 'pnJID')
    ..aOB(40, _omitFieldNames ? '' : 'shareOwnPn', protoName: 'shareOwnPn')
    ..aOB(41, _omitFieldNames ? '' : 'pnhDuplicateLidThread',
        protoName: 'pnhDuplicateLidThread')
    ..aOS(42, _omitFieldNames ? '' : 'lidJID', protoName: 'lidJID')
    ..aOS(43, _omitFieldNames ? '' : 'username')
    ..aOS(44, _omitFieldNames ? '' : 'lidOriginType',
        protoName: 'lidOriginType')
    ..aI(45, _omitFieldNames ? '' : 'commentsCount',
        protoName: 'commentsCount', fieldType: $pb.PbFieldType.OU3)
    ..aOB(46, _omitFieldNames ? '' : 'locked')
    ..aE<PrivacySystemMessage>(
        47, _omitFieldNames ? '' : 'systemMessageToInsert',
        protoName: 'systemMessageToInsert',
        enumValues: PrivacySystemMessage.values)
    ..aOB(48, _omitFieldNames ? '' : 'capiCreatedGroup',
        protoName: 'capiCreatedGroup')
    ..aOS(49, _omitFieldNames ? '' : 'accountLid', protoName: 'accountLid')
    ..aOB(50, _omitFieldNames ? '' : 'limitSharing', protoName: 'limitSharing')
    ..aInt64(51, _omitFieldNames ? '' : 'limitSharingSettingTimestamp',
        protoName: 'limitSharingSettingTimestamp')
    ..aE<$3.LimitSharing_Trigger>(
        52, _omitFieldNames ? '' : 'limitSharingTrigger',
        protoName: 'limitSharingTrigger',
        enumValues: $3.LimitSharing_Trigger.values)
    ..aOB(53, _omitFieldNames ? '' : 'limitSharingInitiatedByMe',
        protoName: 'limitSharingInitiatedByMe')
    ..aOB(54, _omitFieldNames ? '' : 'maibaAiThreadEnabled',
        protoName: 'maibaAiThreadEnabled')
    ..aOB(55, _omitFieldNames ? '' : 'isMarketingMessageThread',
        protoName: 'isMarketingMessageThread')
    ..aOB(56, _omitFieldNames ? '' : 'isSenderNewAccount',
        protoName: 'isSenderNewAccount')
    ..aI(57, _omitFieldNames ? '' : 'afterReadDuration',
        protoName: 'afterReadDuration', fieldType: $pb.PbFieldType.OU3)
    ..aOB(58, _omitFieldNames ? '' : 'isSenderSuspicious',
        protoName: 'isSenderSuspicious')
    ..aE<Conversation_GroupAppealStatus>(
        59, _omitFieldNames ? '' : 'appealStatus',
        protoName: 'appealStatus',
        enumValues: Conversation_GroupAppealStatus.values)
    ..a<$fixnum.Int64>(
        60, _omitFieldNames ? '' : 'appealUpdateTime', $pb.PbFieldType.OU6,
        protoName: 'appealUpdateTime', defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOS(61, _omitFieldNames ? '' : 'authAgentParentCompanyName',
        protoName: 'authAgentParentCompanyName')
    ..aOS(62, _omitFieldNames ? '' : 'authAgentObaPhoneNumber',
        protoName: 'authAgentObaPhoneNumber')
    ..aOM<IdentityVerificationState>(
        63, _omitFieldNames ? '' : 'identityVerification',
        protoName: 'identityVerification',
        subBuilder: IdentityVerificationState.$_createMessage)
    ..aOM<$3.ACP2Setting>(64, _omitFieldNames ? '' : 'acp2Setting',
        protoName: 'acp2Setting', subBuilder: $3.ACP2Setting.$_createMessage)
    ..aOB(65, _omitFieldNames ? '' : 'acp2HistoryWithheld',
        protoName: 'acp2HistoryWithheld')
    ..pPM<GroupRootKey>(66, _omitFieldNames ? '' : 'groupRootKeys',
        protoName: 'groupRootKeys', subBuilder: GroupRootKey.$_createMessage)
    ..aOB(67, _omitFieldNames ? '' : 'isWorkGroup', protoName: 'isWorkGroup')
    ..aI(68, _omitFieldNames ? '' : 'nonE2EeType', protoName: 'nonE2EeType')
    ..aE<$5.NonE2EEAttestation_AccountType>(
        69, _omitFieldNames ? '' : 'contactAccountEncryptionAttestationType',
        protoName: 'contactAccountEncryptionAttestationType',
        enumValues: $5.NonE2EEAttestation_AccountType.values)
    ..aI(70, _omitFieldNames ? '' : 'unreadReplyToMyMessageCount',
        protoName: 'unreadReplyToMyMessageCount',
        fieldType: $pb.PbFieldType.OU3)
    ..aOM<ConversationDraft>(71, _omitFieldNames ? '' : 'draft',
        subBuilder: ConversationDraft.$_createMessage);

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Conversation clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Conversation copyWith(void Function(Conversation) updates) =>
      super.copyWith((message) => updates(message as Conversation))
          as Conversation;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Conversation() / Conversation.new instead')
  static Conversation create() => Conversation._();
  static $pb.GeneratedMessage $_createMessage() => Conversation._();
  @$core.override
  Conversation createEmptyInstance() => Conversation._();
  @$core.pragma('dart2js:noInline')
  static Conversation getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<Conversation>(
          Conversation.$_createMessage);
  static Conversation? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get iD => $_getSZ(0);
  @$pb.TagNumber(1)
  set iD($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasID() => $_has(0);
  @$pb.TagNumber(1)
  void clearID() => $_clearField(1);

  @$pb.TagNumber(2)
  $pb.PbList<HistorySyncMsg> get messages => $_getList(1);

  @$pb.TagNumber(3)
  $core.String get newJID => $_getSZ(2);
  @$pb.TagNumber(3)
  set newJID($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasNewJID() => $_has(2);
  @$pb.TagNumber(3)
  void clearNewJID() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get oldJID => $_getSZ(3);
  @$pb.TagNumber(4)
  set oldJID($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasOldJID() => $_has(3);
  @$pb.TagNumber(4)
  void clearOldJID() => $_clearField(4);

  @$pb.TagNumber(5)
  $fixnum.Int64 get lastMsgTimestamp => $_getI64(4);
  @$pb.TagNumber(5)
  set lastMsgTimestamp($fixnum.Int64 value) => $_setInt64(4, value);
  @$pb.TagNumber(5)
  $core.bool hasLastMsgTimestamp() => $_has(4);
  @$pb.TagNumber(5)
  void clearLastMsgTimestamp() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.int get unreadCount => $_getIZ(5);
  @$pb.TagNumber(6)
  set unreadCount($core.int value) => $_setUnsignedInt32(5, value);
  @$pb.TagNumber(6)
  $core.bool hasUnreadCount() => $_has(5);
  @$pb.TagNumber(6)
  void clearUnreadCount() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.bool get readOnly => $_getBF(6);
  @$pb.TagNumber(7)
  set readOnly($core.bool value) => $_setBool(6, value);
  @$pb.TagNumber(7)
  $core.bool hasReadOnly() => $_has(6);
  @$pb.TagNumber(7)
  void clearReadOnly() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.bool get endOfHistoryTransfer => $_getBF(7);
  @$pb.TagNumber(8)
  set endOfHistoryTransfer($core.bool value) => $_setBool(7, value);
  @$pb.TagNumber(8)
  $core.bool hasEndOfHistoryTransfer() => $_has(7);
  @$pb.TagNumber(8)
  void clearEndOfHistoryTransfer() => $_clearField(8);

  @$pb.TagNumber(9)
  $core.int get ephemeralExpiration => $_getIZ(8);
  @$pb.TagNumber(9)
  set ephemeralExpiration($core.int value) => $_setUnsignedInt32(8, value);
  @$pb.TagNumber(9)
  $core.bool hasEphemeralExpiration() => $_has(8);
  @$pb.TagNumber(9)
  void clearEphemeralExpiration() => $_clearField(9);

  @$pb.TagNumber(10)
  $fixnum.Int64 get ephemeralSettingTimestamp => $_getI64(9);
  @$pb.TagNumber(10)
  set ephemeralSettingTimestamp($fixnum.Int64 value) => $_setInt64(9, value);
  @$pb.TagNumber(10)
  $core.bool hasEphemeralSettingTimestamp() => $_has(9);
  @$pb.TagNumber(10)
  void clearEphemeralSettingTimestamp() => $_clearField(10);

  @$pb.TagNumber(11)
  Conversation_EndOfHistoryTransferType get endOfHistoryTransferType =>
      $_getN(10);
  @$pb.TagNumber(11)
  set endOfHistoryTransferType(Conversation_EndOfHistoryTransferType value) =>
      $_setField(11, value);
  @$pb.TagNumber(11)
  $core.bool hasEndOfHistoryTransferType() => $_has(10);
  @$pb.TagNumber(11)
  void clearEndOfHistoryTransferType() => $_clearField(11);

  @$pb.TagNumber(12)
  $fixnum.Int64 get conversationTimestamp => $_getI64(11);
  @$pb.TagNumber(12)
  set conversationTimestamp($fixnum.Int64 value) => $_setInt64(11, value);
  @$pb.TagNumber(12)
  $core.bool hasConversationTimestamp() => $_has(11);
  @$pb.TagNumber(12)
  void clearConversationTimestamp() => $_clearField(12);

  @$pb.TagNumber(13)
  $core.String get name => $_getSZ(12);
  @$pb.TagNumber(13)
  set name($core.String value) => $_setString(12, value);
  @$pb.TagNumber(13)
  $core.bool hasName() => $_has(12);
  @$pb.TagNumber(13)
  void clearName() => $_clearField(13);

  @$pb.TagNumber(14)
  $core.String get pHash => $_getSZ(13);
  @$pb.TagNumber(14)
  set pHash($core.String value) => $_setString(13, value);
  @$pb.TagNumber(14)
  $core.bool hasPHash() => $_has(13);
  @$pb.TagNumber(14)
  void clearPHash() => $_clearField(14);

  @$pb.TagNumber(15)
  $core.bool get notSpam => $_getBF(14);
  @$pb.TagNumber(15)
  set notSpam($core.bool value) => $_setBool(14, value);
  @$pb.TagNumber(15)
  $core.bool hasNotSpam() => $_has(14);
  @$pb.TagNumber(15)
  void clearNotSpam() => $_clearField(15);

  @$pb.TagNumber(16)
  $core.bool get archived => $_getBF(15);
  @$pb.TagNumber(16)
  set archived($core.bool value) => $_setBool(15, value);
  @$pb.TagNumber(16)
  $core.bool hasArchived() => $_has(15);
  @$pb.TagNumber(16)
  void clearArchived() => $_clearField(16);

  @$pb.TagNumber(17)
  $2.DisappearingMode get disappearingMode => $_getN(16);
  @$pb.TagNumber(17)
  set disappearingMode($2.DisappearingMode value) => $_setField(17, value);
  @$pb.TagNumber(17)
  $core.bool hasDisappearingMode() => $_has(16);
  @$pb.TagNumber(17)
  void clearDisappearingMode() => $_clearField(17);
  @$pb.TagNumber(17)
  $2.DisappearingMode ensureDisappearingMode() => $_ensure(16);

  @$pb.TagNumber(18)
  $core.int get unreadMentionCount => $_getIZ(17);
  @$pb.TagNumber(18)
  set unreadMentionCount($core.int value) => $_setUnsignedInt32(17, value);
  @$pb.TagNumber(18)
  $core.bool hasUnreadMentionCount() => $_has(17);
  @$pb.TagNumber(18)
  void clearUnreadMentionCount() => $_clearField(18);

  @$pb.TagNumber(19)
  $core.bool get markedAsUnread => $_getBF(18);
  @$pb.TagNumber(19)
  set markedAsUnread($core.bool value) => $_setBool(18, value);
  @$pb.TagNumber(19)
  $core.bool hasMarkedAsUnread() => $_has(18);
  @$pb.TagNumber(19)
  void clearMarkedAsUnread() => $_clearField(19);

  @$pb.TagNumber(20)
  $pb.PbList<GroupParticipant> get participant => $_getList(19);

  @$pb.TagNumber(21)
  $core.List<$core.int> get tcToken => $_getN(20);
  @$pb.TagNumber(21)
  set tcToken($core.List<$core.int> value) => $_setBytes(20, value);
  @$pb.TagNumber(21)
  $core.bool hasTcToken() => $_has(20);
  @$pb.TagNumber(21)
  void clearTcToken() => $_clearField(21);

  @$pb.TagNumber(22)
  $fixnum.Int64 get tcTokenTimestamp => $_getI64(21);
  @$pb.TagNumber(22)
  set tcTokenTimestamp($fixnum.Int64 value) => $_setInt64(21, value);
  @$pb.TagNumber(22)
  $core.bool hasTcTokenTimestamp() => $_has(21);
  @$pb.TagNumber(22)
  void clearTcTokenTimestamp() => $_clearField(22);

  @$pb.TagNumber(23)
  $core.List<$core.int> get contactPrimaryIdentityKey => $_getN(22);
  @$pb.TagNumber(23)
  set contactPrimaryIdentityKey($core.List<$core.int> value) =>
      $_setBytes(22, value);
  @$pb.TagNumber(23)
  $core.bool hasContactPrimaryIdentityKey() => $_has(22);
  @$pb.TagNumber(23)
  void clearContactPrimaryIdentityKey() => $_clearField(23);

  @$pb.TagNumber(24)
  $core.int get pinned => $_getIZ(23);
  @$pb.TagNumber(24)
  set pinned($core.int value) => $_setUnsignedInt32(23, value);
  @$pb.TagNumber(24)
  $core.bool hasPinned() => $_has(23);
  @$pb.TagNumber(24)
  void clearPinned() => $_clearField(24);

  @$pb.TagNumber(25)
  $fixnum.Int64 get muteEndTime => $_getI64(24);
  @$pb.TagNumber(25)
  set muteEndTime($fixnum.Int64 value) => $_setInt64(24, value);
  @$pb.TagNumber(25)
  $core.bool hasMuteEndTime() => $_has(24);
  @$pb.TagNumber(25)
  void clearMuteEndTime() => $_clearField(25);

  @$pb.TagNumber(26)
  WallpaperSettings get wallpaper => $_getN(25);
  @$pb.TagNumber(26)
  set wallpaper(WallpaperSettings value) => $_setField(26, value);
  @$pb.TagNumber(26)
  $core.bool hasWallpaper() => $_has(25);
  @$pb.TagNumber(26)
  void clearWallpaper() => $_clearField(26);
  @$pb.TagNumber(26)
  WallpaperSettings ensureWallpaper() => $_ensure(25);

  @$pb.TagNumber(27)
  MediaVisibility get mediaVisibility => $_getN(26);
  @$pb.TagNumber(27)
  set mediaVisibility(MediaVisibility value) => $_setField(27, value);
  @$pb.TagNumber(27)
  $core.bool hasMediaVisibility() => $_has(26);
  @$pb.TagNumber(27)
  void clearMediaVisibility() => $_clearField(27);

  @$pb.TagNumber(28)
  $fixnum.Int64 get tcTokenSenderTimestamp => $_getI64(27);
  @$pb.TagNumber(28)
  set tcTokenSenderTimestamp($fixnum.Int64 value) => $_setInt64(27, value);
  @$pb.TagNumber(28)
  $core.bool hasTcTokenSenderTimestamp() => $_has(27);
  @$pb.TagNumber(28)
  void clearTcTokenSenderTimestamp() => $_clearField(28);

  @$pb.TagNumber(29)
  $core.bool get suspended => $_getBF(28);
  @$pb.TagNumber(29)
  set suspended($core.bool value) => $_setBool(28, value);
  @$pb.TagNumber(29)
  $core.bool hasSuspended() => $_has(28);
  @$pb.TagNumber(29)
  void clearSuspended() => $_clearField(29);

  @$pb.TagNumber(30)
  $core.bool get terminated => $_getBF(29);
  @$pb.TagNumber(30)
  set terminated($core.bool value) => $_setBool(29, value);
  @$pb.TagNumber(30)
  $core.bool hasTerminated() => $_has(29);
  @$pb.TagNumber(30)
  void clearTerminated() => $_clearField(30);

  @$pb.TagNumber(31)
  $fixnum.Int64 get createdAt => $_getI64(30);
  @$pb.TagNumber(31)
  set createdAt($fixnum.Int64 value) => $_setInt64(30, value);
  @$pb.TagNumber(31)
  $core.bool hasCreatedAt() => $_has(30);
  @$pb.TagNumber(31)
  void clearCreatedAt() => $_clearField(31);

  @$pb.TagNumber(32)
  $core.String get createdBy => $_getSZ(31);
  @$pb.TagNumber(32)
  set createdBy($core.String value) => $_setString(31, value);
  @$pb.TagNumber(32)
  $core.bool hasCreatedBy() => $_has(31);
  @$pb.TagNumber(32)
  void clearCreatedBy() => $_clearField(32);

  @$pb.TagNumber(33)
  $core.String get description => $_getSZ(32);
  @$pb.TagNumber(33)
  set description($core.String value) => $_setString(32, value);
  @$pb.TagNumber(33)
  $core.bool hasDescription() => $_has(32);
  @$pb.TagNumber(33)
  void clearDescription() => $_clearField(33);

  @$pb.TagNumber(34)
  $core.bool get support => $_getBF(33);
  @$pb.TagNumber(34)
  set support($core.bool value) => $_setBool(33, value);
  @$pb.TagNumber(34)
  $core.bool hasSupport() => $_has(33);
  @$pb.TagNumber(34)
  void clearSupport() => $_clearField(34);

  @$pb.TagNumber(35)
  $core.bool get isParentGroup => $_getBF(34);
  @$pb.TagNumber(35)
  set isParentGroup($core.bool value) => $_setBool(34, value);
  @$pb.TagNumber(35)
  $core.bool hasIsParentGroup() => $_has(34);
  @$pb.TagNumber(35)
  void clearIsParentGroup() => $_clearField(35);

  @$pb.TagNumber(36)
  $core.bool get isDefaultSubgroup => $_getBF(35);
  @$pb.TagNumber(36)
  set isDefaultSubgroup($core.bool value) => $_setBool(35, value);
  @$pb.TagNumber(36)
  $core.bool hasIsDefaultSubgroup() => $_has(35);
  @$pb.TagNumber(36)
  void clearIsDefaultSubgroup() => $_clearField(36);

  @$pb.TagNumber(37)
  $core.String get parentGroupID => $_getSZ(36);
  @$pb.TagNumber(37)
  set parentGroupID($core.String value) => $_setString(36, value);
  @$pb.TagNumber(37)
  $core.bool hasParentGroupID() => $_has(36);
  @$pb.TagNumber(37)
  void clearParentGroupID() => $_clearField(37);

  @$pb.TagNumber(38)
  $core.String get displayName => $_getSZ(37);
  @$pb.TagNumber(38)
  set displayName($core.String value) => $_setString(37, value);
  @$pb.TagNumber(38)
  $core.bool hasDisplayName() => $_has(37);
  @$pb.TagNumber(38)
  void clearDisplayName() => $_clearField(38);

  @$pb.TagNumber(39)
  $core.String get pnJID => $_getSZ(38);
  @$pb.TagNumber(39)
  set pnJID($core.String value) => $_setString(38, value);
  @$pb.TagNumber(39)
  $core.bool hasPnJID() => $_has(38);
  @$pb.TagNumber(39)
  void clearPnJID() => $_clearField(39);

  @$pb.TagNumber(40)
  $core.bool get shareOwnPn => $_getBF(39);
  @$pb.TagNumber(40)
  set shareOwnPn($core.bool value) => $_setBool(39, value);
  @$pb.TagNumber(40)
  $core.bool hasShareOwnPn() => $_has(39);
  @$pb.TagNumber(40)
  void clearShareOwnPn() => $_clearField(40);

  @$pb.TagNumber(41)
  $core.bool get pnhDuplicateLidThread => $_getBF(40);
  @$pb.TagNumber(41)
  set pnhDuplicateLidThread($core.bool value) => $_setBool(40, value);
  @$pb.TagNumber(41)
  $core.bool hasPnhDuplicateLidThread() => $_has(40);
  @$pb.TagNumber(41)
  void clearPnhDuplicateLidThread() => $_clearField(41);

  @$pb.TagNumber(42)
  $core.String get lidJID => $_getSZ(41);
  @$pb.TagNumber(42)
  set lidJID($core.String value) => $_setString(41, value);
  @$pb.TagNumber(42)
  $core.bool hasLidJID() => $_has(41);
  @$pb.TagNumber(42)
  void clearLidJID() => $_clearField(42);

  @$pb.TagNumber(43)
  $core.String get username => $_getSZ(42);
  @$pb.TagNumber(43)
  set username($core.String value) => $_setString(42, value);
  @$pb.TagNumber(43)
  $core.bool hasUsername() => $_has(42);
  @$pb.TagNumber(43)
  void clearUsername() => $_clearField(43);

  @$pb.TagNumber(44)
  $core.String get lidOriginType => $_getSZ(43);
  @$pb.TagNumber(44)
  set lidOriginType($core.String value) => $_setString(43, value);
  @$pb.TagNumber(44)
  $core.bool hasLidOriginType() => $_has(43);
  @$pb.TagNumber(44)
  void clearLidOriginType() => $_clearField(44);

  @$pb.TagNumber(45)
  $core.int get commentsCount => $_getIZ(44);
  @$pb.TagNumber(45)
  set commentsCount($core.int value) => $_setUnsignedInt32(44, value);
  @$pb.TagNumber(45)
  $core.bool hasCommentsCount() => $_has(44);
  @$pb.TagNumber(45)
  void clearCommentsCount() => $_clearField(45);

  @$pb.TagNumber(46)
  $core.bool get locked => $_getBF(45);
  @$pb.TagNumber(46)
  set locked($core.bool value) => $_setBool(45, value);
  @$pb.TagNumber(46)
  $core.bool hasLocked() => $_has(45);
  @$pb.TagNumber(46)
  void clearLocked() => $_clearField(46);

  @$pb.TagNumber(47)
  PrivacySystemMessage get systemMessageToInsert => $_getN(46);
  @$pb.TagNumber(47)
  set systemMessageToInsert(PrivacySystemMessage value) =>
      $_setField(47, value);
  @$pb.TagNumber(47)
  $core.bool hasSystemMessageToInsert() => $_has(46);
  @$pb.TagNumber(47)
  void clearSystemMessageToInsert() => $_clearField(47);

  @$pb.TagNumber(48)
  $core.bool get capiCreatedGroup => $_getBF(47);
  @$pb.TagNumber(48)
  set capiCreatedGroup($core.bool value) => $_setBool(47, value);
  @$pb.TagNumber(48)
  $core.bool hasCapiCreatedGroup() => $_has(47);
  @$pb.TagNumber(48)
  void clearCapiCreatedGroup() => $_clearField(48);

  @$pb.TagNumber(49)
  $core.String get accountLid => $_getSZ(48);
  @$pb.TagNumber(49)
  set accountLid($core.String value) => $_setString(48, value);
  @$pb.TagNumber(49)
  $core.bool hasAccountLid() => $_has(48);
  @$pb.TagNumber(49)
  void clearAccountLid() => $_clearField(49);

  @$pb.TagNumber(50)
  $core.bool get limitSharing => $_getBF(49);
  @$pb.TagNumber(50)
  set limitSharing($core.bool value) => $_setBool(49, value);
  @$pb.TagNumber(50)
  $core.bool hasLimitSharing() => $_has(49);
  @$pb.TagNumber(50)
  void clearLimitSharing() => $_clearField(50);

  @$pb.TagNumber(51)
  $fixnum.Int64 get limitSharingSettingTimestamp => $_getI64(50);
  @$pb.TagNumber(51)
  set limitSharingSettingTimestamp($fixnum.Int64 value) =>
      $_setInt64(50, value);
  @$pb.TagNumber(51)
  $core.bool hasLimitSharingSettingTimestamp() => $_has(50);
  @$pb.TagNumber(51)
  void clearLimitSharingSettingTimestamp() => $_clearField(51);

  @$pb.TagNumber(52)
  $3.LimitSharing_Trigger get limitSharingTrigger => $_getN(51);
  @$pb.TagNumber(52)
  set limitSharingTrigger($3.LimitSharing_Trigger value) =>
      $_setField(52, value);
  @$pb.TagNumber(52)
  $core.bool hasLimitSharingTrigger() => $_has(51);
  @$pb.TagNumber(52)
  void clearLimitSharingTrigger() => $_clearField(52);

  @$pb.TagNumber(53)
  $core.bool get limitSharingInitiatedByMe => $_getBF(52);
  @$pb.TagNumber(53)
  set limitSharingInitiatedByMe($core.bool value) => $_setBool(52, value);
  @$pb.TagNumber(53)
  $core.bool hasLimitSharingInitiatedByMe() => $_has(52);
  @$pb.TagNumber(53)
  void clearLimitSharingInitiatedByMe() => $_clearField(53);

  @$pb.TagNumber(54)
  $core.bool get maibaAiThreadEnabled => $_getBF(53);
  @$pb.TagNumber(54)
  set maibaAiThreadEnabled($core.bool value) => $_setBool(53, value);
  @$pb.TagNumber(54)
  $core.bool hasMaibaAiThreadEnabled() => $_has(53);
  @$pb.TagNumber(54)
  void clearMaibaAiThreadEnabled() => $_clearField(54);

  @$pb.TagNumber(55)
  $core.bool get isMarketingMessageThread => $_getBF(54);
  @$pb.TagNumber(55)
  set isMarketingMessageThread($core.bool value) => $_setBool(54, value);
  @$pb.TagNumber(55)
  $core.bool hasIsMarketingMessageThread() => $_has(54);
  @$pb.TagNumber(55)
  void clearIsMarketingMessageThread() => $_clearField(55);

  @$pb.TagNumber(56)
  $core.bool get isSenderNewAccount => $_getBF(55);
  @$pb.TagNumber(56)
  set isSenderNewAccount($core.bool value) => $_setBool(55, value);
  @$pb.TagNumber(56)
  $core.bool hasIsSenderNewAccount() => $_has(55);
  @$pb.TagNumber(56)
  void clearIsSenderNewAccount() => $_clearField(56);

  @$pb.TagNumber(57)
  $core.int get afterReadDuration => $_getIZ(56);
  @$pb.TagNumber(57)
  set afterReadDuration($core.int value) => $_setUnsignedInt32(56, value);
  @$pb.TagNumber(57)
  $core.bool hasAfterReadDuration() => $_has(56);
  @$pb.TagNumber(57)
  void clearAfterReadDuration() => $_clearField(57);

  @$pb.TagNumber(58)
  $core.bool get isSenderSuspicious => $_getBF(57);
  @$pb.TagNumber(58)
  set isSenderSuspicious($core.bool value) => $_setBool(57, value);
  @$pb.TagNumber(58)
  $core.bool hasIsSenderSuspicious() => $_has(57);
  @$pb.TagNumber(58)
  void clearIsSenderSuspicious() => $_clearField(58);

  @$pb.TagNumber(59)
  Conversation_GroupAppealStatus get appealStatus => $_getN(58);
  @$pb.TagNumber(59)
  set appealStatus(Conversation_GroupAppealStatus value) =>
      $_setField(59, value);
  @$pb.TagNumber(59)
  $core.bool hasAppealStatus() => $_has(58);
  @$pb.TagNumber(59)
  void clearAppealStatus() => $_clearField(59);

  @$pb.TagNumber(60)
  $fixnum.Int64 get appealUpdateTime => $_getI64(59);
  @$pb.TagNumber(60)
  set appealUpdateTime($fixnum.Int64 value) => $_setInt64(59, value);
  @$pb.TagNumber(60)
  $core.bool hasAppealUpdateTime() => $_has(59);
  @$pb.TagNumber(60)
  void clearAppealUpdateTime() => $_clearField(60);

  @$pb.TagNumber(61)
  $core.String get authAgentParentCompanyName => $_getSZ(60);
  @$pb.TagNumber(61)
  set authAgentParentCompanyName($core.String value) => $_setString(60, value);
  @$pb.TagNumber(61)
  $core.bool hasAuthAgentParentCompanyName() => $_has(60);
  @$pb.TagNumber(61)
  void clearAuthAgentParentCompanyName() => $_clearField(61);

  @$pb.TagNumber(62)
  $core.String get authAgentObaPhoneNumber => $_getSZ(61);
  @$pb.TagNumber(62)
  set authAgentObaPhoneNumber($core.String value) => $_setString(61, value);
  @$pb.TagNumber(62)
  $core.bool hasAuthAgentObaPhoneNumber() => $_has(61);
  @$pb.TagNumber(62)
  void clearAuthAgentObaPhoneNumber() => $_clearField(62);

  @$pb.TagNumber(63)
  IdentityVerificationState get identityVerification => $_getN(62);
  @$pb.TagNumber(63)
  set identityVerification(IdentityVerificationState value) =>
      $_setField(63, value);
  @$pb.TagNumber(63)
  $core.bool hasIdentityVerification() => $_has(62);
  @$pb.TagNumber(63)
  void clearIdentityVerification() => $_clearField(63);
  @$pb.TagNumber(63)
  IdentityVerificationState ensureIdentityVerification() => $_ensure(62);

  @$pb.TagNumber(64)
  $3.ACP2Setting get acp2Setting => $_getN(63);
  @$pb.TagNumber(64)
  set acp2Setting($3.ACP2Setting value) => $_setField(64, value);
  @$pb.TagNumber(64)
  $core.bool hasAcp2Setting() => $_has(63);
  @$pb.TagNumber(64)
  void clearAcp2Setting() => $_clearField(64);
  @$pb.TagNumber(64)
  $3.ACP2Setting ensureAcp2Setting() => $_ensure(63);

  @$pb.TagNumber(65)
  $core.bool get acp2HistoryWithheld => $_getBF(64);
  @$pb.TagNumber(65)
  set acp2HistoryWithheld($core.bool value) => $_setBool(64, value);
  @$pb.TagNumber(65)
  $core.bool hasAcp2HistoryWithheld() => $_has(64);
  @$pb.TagNumber(65)
  void clearAcp2HistoryWithheld() => $_clearField(65);

  @$pb.TagNumber(66)
  $pb.PbList<GroupRootKey> get groupRootKeys => $_getList(65);

  @$pb.TagNumber(67)
  $core.bool get isWorkGroup => $_getBF(66);
  @$pb.TagNumber(67)
  set isWorkGroup($core.bool value) => $_setBool(66, value);
  @$pb.TagNumber(67)
  $core.bool hasIsWorkGroup() => $_has(66);
  @$pb.TagNumber(67)
  void clearIsWorkGroup() => $_clearField(67);

  @$pb.TagNumber(68)
  $core.int get nonE2EeType => $_getIZ(67);
  @$pb.TagNumber(68)
  set nonE2EeType($core.int value) => $_setSignedInt32(67, value);
  @$pb.TagNumber(68)
  $core.bool hasNonE2EeType() => $_has(67);
  @$pb.TagNumber(68)
  void clearNonE2EeType() => $_clearField(68);

  @$pb.TagNumber(69)
  $5.NonE2EEAttestation_AccountType
      get contactAccountEncryptionAttestationType => $_getN(68);
  @$pb.TagNumber(69)
  set contactAccountEncryptionAttestationType(
          $5.NonE2EEAttestation_AccountType value) =>
      $_setField(69, value);
  @$pb.TagNumber(69)
  $core.bool hasContactAccountEncryptionAttestationType() => $_has(68);
  @$pb.TagNumber(69)
  void clearContactAccountEncryptionAttestationType() => $_clearField(69);

  @$pb.TagNumber(70)
  $core.int get unreadReplyToMyMessageCount => $_getIZ(69);
  @$pb.TagNumber(70)
  set unreadReplyToMyMessageCount($core.int value) =>
      $_setUnsignedInt32(69, value);
  @$pb.TagNumber(70)
  $core.bool hasUnreadReplyToMyMessageCount() => $_has(69);
  @$pb.TagNumber(70)
  void clearUnreadReplyToMyMessageCount() => $_clearField(70);

  @$pb.TagNumber(71)
  ConversationDraft get draft => $_getN(70);
  @$pb.TagNumber(71)
  set draft(ConversationDraft value) => $_setField(71, value);
  @$pb.TagNumber(71)
  $core.bool hasDraft() => $_has(70);
  @$pb.TagNumber(71)
  void clearDraft() => $_clearField(71);
  @$pb.TagNumber(71)
  ConversationDraft ensureDraft() => $_ensure(70);
}

class GroupRootKey extends $pb.GeneratedMessage {
  factory GroupRootKey({
    $core.String? keyID,
    $core.List<$core.int>? rootKey,
    $core.bool? isCurrent,
    $fixnum.Int64? createdTimestampMS,
    GroupRootKey_KeySource? keySource,
  }) {
    final result = GroupRootKey._();
    if (keyID != null) result.keyID = keyID;
    if (rootKey != null) result.rootKey = rootKey;
    if (isCurrent != null) result.isCurrent = isCurrent;
    if (createdTimestampMS != null)
      result.createdTimestampMS = createdTimestampMS;
    if (keySource != null) result.keySource = keySource;
    return result;
  }

  GroupRootKey._();

  factory GroupRootKey.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GroupRootKey()..mergeFromBuffer(data, registry);
  factory GroupRootKey.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GroupRootKey()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GroupRootKey',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufsHistorySync'),
      createEmptyInstance: GroupRootKey.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'keyID', protoName: 'keyID')
    ..a<$core.List<$core.int>>(
        2, _omitFieldNames ? '' : 'rootKey', $pb.PbFieldType.OY,
        protoName: 'rootKey')
    ..aOB(3, _omitFieldNames ? '' : 'isCurrent', protoName: 'isCurrent')
    ..aInt64(4, _omitFieldNames ? '' : 'createdTimestampMS',
        protoName: 'createdTimestampMS')
    ..aE<GroupRootKey_KeySource>(5, _omitFieldNames ? '' : 'keySource',
        protoName: 'keySource', enumValues: GroupRootKey_KeySource.values)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GroupRootKey clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GroupRootKey copyWith(void Function(GroupRootKey) updates) =>
      super.copyWith((message) => updates(message as GroupRootKey))
          as GroupRootKey;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use GroupRootKey() / GroupRootKey.new instead')
  static GroupRootKey create() => GroupRootKey._();
  static $pb.GeneratedMessage $_createMessage() => GroupRootKey._();
  @$core.override
  GroupRootKey createEmptyInstance() => GroupRootKey._();
  @$core.pragma('dart2js:noInline')
  static GroupRootKey getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<GroupRootKey>(
          GroupRootKey.$_createMessage);
  static GroupRootKey? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get keyID => $_getSZ(0);
  @$pb.TagNumber(1)
  set keyID($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasKeyID() => $_has(0);
  @$pb.TagNumber(1)
  void clearKeyID() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.List<$core.int> get rootKey => $_getN(1);
  @$pb.TagNumber(2)
  set rootKey($core.List<$core.int> value) => $_setBytes(1, value);
  @$pb.TagNumber(2)
  $core.bool hasRootKey() => $_has(1);
  @$pb.TagNumber(2)
  void clearRootKey() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.bool get isCurrent => $_getBF(2);
  @$pb.TagNumber(3)
  set isCurrent($core.bool value) => $_setBool(2, value);
  @$pb.TagNumber(3)
  $core.bool hasIsCurrent() => $_has(2);
  @$pb.TagNumber(3)
  void clearIsCurrent() => $_clearField(3);

  @$pb.TagNumber(4)
  $fixnum.Int64 get createdTimestampMS => $_getI64(3);
  @$pb.TagNumber(4)
  set createdTimestampMS($fixnum.Int64 value) => $_setInt64(3, value);
  @$pb.TagNumber(4)
  $core.bool hasCreatedTimestampMS() => $_has(3);
  @$pb.TagNumber(4)
  void clearCreatedTimestampMS() => $_clearField(4);

  @$pb.TagNumber(5)
  GroupRootKey_KeySource get keySource => $_getN(4);
  @$pb.TagNumber(5)
  set keySource(GroupRootKey_KeySource value) => $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasKeySource() => $_has(4);
  @$pb.TagNumber(5)
  void clearKeySource() => $_clearField(5);
}

class Account extends $pb.GeneratedMessage {
  factory Account({
    $core.String? lid,
    $core.String? username,
    $core.String? countryCode,
    $core.bool? isUsernameDeleted,
    Account_PnLearnState? pnLearnState,
  }) {
    final result = Account._();
    if (lid != null) result.lid = lid;
    if (username != null) result.username = username;
    if (countryCode != null) result.countryCode = countryCode;
    if (isUsernameDeleted != null) result.isUsernameDeleted = isUsernameDeleted;
    if (pnLearnState != null) result.pnLearnState = pnLearnState;
    return result;
  }

  Account._();

  factory Account.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Account()..mergeFromBuffer(data, registry);
  factory Account.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Account()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'Account',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufsHistorySync'),
      createEmptyInstance: Account.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'lid')
    ..aOS(2, _omitFieldNames ? '' : 'username')
    ..aOS(3, _omitFieldNames ? '' : 'countryCode', protoName: 'countryCode')
    ..aOB(4, _omitFieldNames ? '' : 'isUsernameDeleted',
        protoName: 'isUsernameDeleted')
    ..aE<Account_PnLearnState>(6, _omitFieldNames ? '' : 'pnLearnState',
        protoName: 'pnLearnState', enumValues: Account_PnLearnState.values)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Account clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Account copyWith(void Function(Account) updates) =>
      super.copyWith((message) => updates(message as Account)) as Account;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Account() / Account.new instead')
  static Account create() => Account._();
  static $pb.GeneratedMessage $_createMessage() => Account._();
  @$core.override
  Account createEmptyInstance() => Account._();
  @$core.pragma('dart2js:noInline')
  static Account getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<Account>(Account.$_createMessage);
  static Account? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get lid => $_getSZ(0);
  @$pb.TagNumber(1)
  set lid($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasLid() => $_has(0);
  @$pb.TagNumber(1)
  void clearLid() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get username => $_getSZ(1);
  @$pb.TagNumber(2)
  set username($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasUsername() => $_has(1);
  @$pb.TagNumber(2)
  void clearUsername() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get countryCode => $_getSZ(2);
  @$pb.TagNumber(3)
  set countryCode($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasCountryCode() => $_has(2);
  @$pb.TagNumber(3)
  void clearCountryCode() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.bool get isUsernameDeleted => $_getBF(3);
  @$pb.TagNumber(4)
  set isUsernameDeleted($core.bool value) => $_setBool(3, value);
  @$pb.TagNumber(4)
  $core.bool hasIsUsernameDeleted() => $_has(3);
  @$pb.TagNumber(4)
  void clearIsUsernameDeleted() => $_clearField(4);

  @$pb.TagNumber(6)
  Account_PnLearnState get pnLearnState => $_getN(4);
  @$pb.TagNumber(6)
  set pnLearnState(Account_PnLearnState value) => $_setField(6, value);
  @$pb.TagNumber(6)
  $core.bool hasPnLearnState() => $_has(4);
  @$pb.TagNumber(6)
  void clearPnLearnState() => $_clearField(6);
}

class GroupParticipant extends $pb.GeneratedMessage {
  factory GroupParticipant({
    $core.String? userJID,
    GroupParticipant_Rank? rank,
    $2.MemberLabel? memberLabel,
  }) {
    final result = GroupParticipant._();
    if (userJID != null) result.userJID = userJID;
    if (rank != null) result.rank = rank;
    if (memberLabel != null) result.memberLabel = memberLabel;
    return result;
  }

  GroupParticipant._();

  factory GroupParticipant.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GroupParticipant()..mergeFromBuffer(data, registry);
  factory GroupParticipant.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GroupParticipant()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GroupParticipant',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufsHistorySync'),
      createEmptyInstance: GroupParticipant.$_createMessage)
    ..aQS(1, _omitFieldNames ? '' : 'userJID', protoName: 'userJID')
    ..aE<GroupParticipant_Rank>(2, _omitFieldNames ? '' : 'rank',
        enumValues: GroupParticipant_Rank.values)
    ..aOM<$2.MemberLabel>(3, _omitFieldNames ? '' : 'memberLabel',
        protoName: 'memberLabel', subBuilder: $2.MemberLabel.$_createMessage);

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GroupParticipant clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GroupParticipant copyWith(void Function(GroupParticipant) updates) =>
      super.copyWith((message) => updates(message as GroupParticipant))
          as GroupParticipant;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use GroupParticipant() / GroupParticipant.new instead')
  static GroupParticipant create() => GroupParticipant._();
  static $pb.GeneratedMessage $_createMessage() => GroupParticipant._();
  @$core.override
  GroupParticipant createEmptyInstance() => GroupParticipant._();
  @$core.pragma('dart2js:noInline')
  static GroupParticipant getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<GroupParticipant>(
          GroupParticipant.$_createMessage);
  static GroupParticipant? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get userJID => $_getSZ(0);
  @$pb.TagNumber(1)
  set userJID($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasUserJID() => $_has(0);
  @$pb.TagNumber(1)
  void clearUserJID() => $_clearField(1);

  @$pb.TagNumber(2)
  GroupParticipant_Rank get rank => $_getN(1);
  @$pb.TagNumber(2)
  set rank(GroupParticipant_Rank value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasRank() => $_has(1);
  @$pb.TagNumber(2)
  void clearRank() => $_clearField(2);

  @$pb.TagNumber(3)
  $2.MemberLabel get memberLabel => $_getN(2);
  @$pb.TagNumber(3)
  set memberLabel($2.MemberLabel value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasMemberLabel() => $_has(2);
  @$pb.TagNumber(3)
  void clearMemberLabel() => $_clearField(3);
  @$pb.TagNumber(3)
  $2.MemberLabel ensureMemberLabel() => $_ensure(2);
}

class PastParticipant extends $pb.GeneratedMessage {
  factory PastParticipant({
    $core.String? userJID,
    PastParticipant_LeaveReason? leaveReason,
    $fixnum.Int64? leaveTS,
  }) {
    final result = PastParticipant._();
    if (userJID != null) result.userJID = userJID;
    if (leaveReason != null) result.leaveReason = leaveReason;
    if (leaveTS != null) result.leaveTS = leaveTS;
    return result;
  }

  PastParticipant._();

  factory PastParticipant.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PastParticipant()..mergeFromBuffer(data, registry);
  factory PastParticipant.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PastParticipant()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PastParticipant',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufsHistorySync'),
      createEmptyInstance: PastParticipant.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'userJID', protoName: 'userJID')
    ..aE<PastParticipant_LeaveReason>(2, _omitFieldNames ? '' : 'leaveReason',
        protoName: 'leaveReason',
        enumValues: PastParticipant_LeaveReason.values)
    ..a<$fixnum.Int64>(3, _omitFieldNames ? '' : 'leaveTS', $pb.PbFieldType.OU6,
        protoName: 'leaveTS', defaultOrMaker: $fixnum.Int64.ZERO)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PastParticipant clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PastParticipant copyWith(void Function(PastParticipant) updates) =>
      super.copyWith((message) => updates(message as PastParticipant))
          as PastParticipant;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use PastParticipant() / PastParticipant.new instead')
  static PastParticipant create() => PastParticipant._();
  static $pb.GeneratedMessage $_createMessage() => PastParticipant._();
  @$core.override
  PastParticipant createEmptyInstance() => PastParticipant._();
  @$core.pragma('dart2js:noInline')
  static PastParticipant getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<PastParticipant>(
          PastParticipant.$_createMessage);
  static PastParticipant? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get userJID => $_getSZ(0);
  @$pb.TagNumber(1)
  set userJID($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasUserJID() => $_has(0);
  @$pb.TagNumber(1)
  void clearUserJID() => $_clearField(1);

  @$pb.TagNumber(2)
  PastParticipant_LeaveReason get leaveReason => $_getN(1);
  @$pb.TagNumber(2)
  set leaveReason(PastParticipant_LeaveReason value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasLeaveReason() => $_has(1);
  @$pb.TagNumber(2)
  void clearLeaveReason() => $_clearField(2);

  @$pb.TagNumber(3)
  $fixnum.Int64 get leaveTS => $_getI64(2);
  @$pb.TagNumber(3)
  set leaveTS($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(3)
  $core.bool hasLeaveTS() => $_has(2);
  @$pb.TagNumber(3)
  void clearLeaveTS() => $_clearField(3);
}

class OmittedConversationMetadata extends $pb.GeneratedMessage {
  factory OmittedConversationMetadata({
    $core.String? snapshotID,
    $fixnum.Int64? snapshotTimestampMS,
    $core.int? batchIndex,
    $core.int? batchCount,
    $core.bool? complete,
    $core.Iterable<Conversation>? conversations,
  }) {
    final result = OmittedConversationMetadata._();
    if (snapshotID != null) result.snapshotID = snapshotID;
    if (snapshotTimestampMS != null)
      result.snapshotTimestampMS = snapshotTimestampMS;
    if (batchIndex != null) result.batchIndex = batchIndex;
    if (batchCount != null) result.batchCount = batchCount;
    if (complete != null) result.complete = complete;
    if (conversations != null) result.conversations.addAll(conversations);
    return result;
  }

  OmittedConversationMetadata._();

  factory OmittedConversationMetadata.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      OmittedConversationMetadata()..mergeFromBuffer(data, registry);
  factory OmittedConversationMetadata.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      OmittedConversationMetadata()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'OmittedConversationMetadata',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufsHistorySync'),
      createEmptyInstance: OmittedConversationMetadata.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'snapshotID', protoName: 'snapshotID')
    ..a<$fixnum.Int64>(
        2, _omitFieldNames ? '' : 'snapshotTimestampMS', $pb.PbFieldType.OU6,
        protoName: 'snapshotTimestampMS', defaultOrMaker: $fixnum.Int64.ZERO)
    ..aI(3, _omitFieldNames ? '' : 'batchIndex',
        protoName: 'batchIndex', fieldType: $pb.PbFieldType.OU3)
    ..aI(4, _omitFieldNames ? '' : 'batchCount',
        protoName: 'batchCount', fieldType: $pb.PbFieldType.OU3)
    ..aOB(5, _omitFieldNames ? '' : 'complete')
    ..pPM<Conversation>(6, _omitFieldNames ? '' : 'conversations',
        subBuilder: Conversation.$_createMessage);

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  OmittedConversationMetadata clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  OmittedConversationMetadata copyWith(
          void Function(OmittedConversationMetadata) updates) =>
      super.copyWith(
              (message) => updates(message as OmittedConversationMetadata))
          as OmittedConversationMetadata;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use OmittedConversationMetadata() / OmittedConversationMetadata.new instead')
  static OmittedConversationMetadata create() =>
      OmittedConversationMetadata._();
  static $pb.GeneratedMessage $_createMessage() =>
      OmittedConversationMetadata._();
  @$core.override
  OmittedConversationMetadata createEmptyInstance() =>
      OmittedConversationMetadata._();
  @$core.pragma('dart2js:noInline')
  static OmittedConversationMetadata getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<OmittedConversationMetadata>(
          OmittedConversationMetadata.$_createMessage);
  static OmittedConversationMetadata? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get snapshotID => $_getSZ(0);
  @$pb.TagNumber(1)
  set snapshotID($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSnapshotID() => $_has(0);
  @$pb.TagNumber(1)
  void clearSnapshotID() => $_clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get snapshotTimestampMS => $_getI64(1);
  @$pb.TagNumber(2)
  set snapshotTimestampMS($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasSnapshotTimestampMS() => $_has(1);
  @$pb.TagNumber(2)
  void clearSnapshotTimestampMS() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.int get batchIndex => $_getIZ(2);
  @$pb.TagNumber(3)
  set batchIndex($core.int value) => $_setUnsignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasBatchIndex() => $_has(2);
  @$pb.TagNumber(3)
  void clearBatchIndex() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.int get batchCount => $_getIZ(3);
  @$pb.TagNumber(4)
  set batchCount($core.int value) => $_setUnsignedInt32(3, value);
  @$pb.TagNumber(4)
  $core.bool hasBatchCount() => $_has(3);
  @$pb.TagNumber(4)
  void clearBatchCount() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.bool get complete => $_getBF(4);
  @$pb.TagNumber(5)
  set complete($core.bool value) => $_setBool(4, value);
  @$pb.TagNumber(5)
  $core.bool hasComplete() => $_has(4);
  @$pb.TagNumber(5)
  void clearComplete() => $_clearField(5);

  @$pb.TagNumber(6)
  $pb.PbList<Conversation> get conversations => $_getList(5);
}

class IdentityVerificationState extends $pb.GeneratedMessage {
  factory IdentityVerificationState({
    $core.bool? verified,
    $fixnum.Int64? actionSeq,
  }) {
    final result = IdentityVerificationState._();
    if (verified != null) result.verified = verified;
    if (actionSeq != null) result.actionSeq = actionSeq;
    return result;
  }

  IdentityVerificationState._();

  factory IdentityVerificationState.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      IdentityVerificationState()..mergeFromBuffer(data, registry);
  factory IdentityVerificationState.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      IdentityVerificationState()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'IdentityVerificationState',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufsHistorySync'),
      createEmptyInstance: IdentityVerificationState.$_createMessage)
    ..aOB(1, _omitFieldNames ? '' : 'verified')
    ..a<$fixnum.Int64>(
        2, _omitFieldNames ? '' : 'actionSeq', $pb.PbFieldType.OU6,
        protoName: 'actionSeq', defaultOrMaker: $fixnum.Int64.ZERO)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  IdentityVerificationState clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  IdentityVerificationState copyWith(
          void Function(IdentityVerificationState) updates) =>
      super.copyWith((message) => updates(message as IdentityVerificationState))
          as IdentityVerificationState;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use IdentityVerificationState() / IdentityVerificationState.new instead')
  static IdentityVerificationState create() => IdentityVerificationState._();
  static $pb.GeneratedMessage $_createMessage() =>
      IdentityVerificationState._();
  @$core.override
  IdentityVerificationState createEmptyInstance() =>
      IdentityVerificationState._();
  @$core.pragma('dart2js:noInline')
  static IdentityVerificationState getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<IdentityVerificationState>(
          IdentityVerificationState.$_createMessage);
  static IdentityVerificationState? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get verified => $_getBF(0);
  @$pb.TagNumber(1)
  set verified($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasVerified() => $_has(0);
  @$pb.TagNumber(1)
  void clearVerified() => $_clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get actionSeq => $_getI64(1);
  @$pb.TagNumber(2)
  set actionSeq($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasActionSeq() => $_has(1);
  @$pb.TagNumber(2)
  void clearActionSeq() => $_clearField(2);
}

class ConversationDraft extends $pb.GeneratedMessage {
  factory ConversationDraft({
    $2.Message? content,
    $fixnum.Int64? editTimestampMS,
    $core.int? editorDeviceID,
  }) {
    final result = ConversationDraft._();
    if (content != null) result.content = content;
    if (editTimestampMS != null) result.editTimestampMS = editTimestampMS;
    if (editorDeviceID != null) result.editorDeviceID = editorDeviceID;
    return result;
  }

  ConversationDraft._();

  factory ConversationDraft.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ConversationDraft()..mergeFromBuffer(data, registry);
  factory ConversationDraft.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ConversationDraft()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ConversationDraft',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufsHistorySync'),
      createEmptyInstance: ConversationDraft.$_createMessage)
    ..aOM<$2.Message>(1, _omitFieldNames ? '' : 'content',
        subBuilder: $2.Message.$_createMessage)
    ..aInt64(2, _omitFieldNames ? '' : 'editTimestampMS',
        protoName: 'editTimestampMS')
    ..aI(3, _omitFieldNames ? '' : 'editorDeviceID',
        protoName: 'editorDeviceID', fieldType: $pb.PbFieldType.OU3);

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ConversationDraft clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ConversationDraft copyWith(void Function(ConversationDraft) updates) =>
      super.copyWith((message) => updates(message as ConversationDraft))
          as ConversationDraft;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ConversationDraft() / ConversationDraft.new instead')
  static ConversationDraft create() => ConversationDraft._();
  static $pb.GeneratedMessage $_createMessage() => ConversationDraft._();
  @$core.override
  ConversationDraft createEmptyInstance() => ConversationDraft._();
  @$core.pragma('dart2js:noInline')
  static ConversationDraft getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ConversationDraft>(
          ConversationDraft.$_createMessage);
  static ConversationDraft? _defaultInstance;

  @$pb.TagNumber(1)
  $2.Message get content => $_getN(0);
  @$pb.TagNumber(1)
  set content($2.Message value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasContent() => $_has(0);
  @$pb.TagNumber(1)
  void clearContent() => $_clearField(1);
  @$pb.TagNumber(1)
  $2.Message ensureContent() => $_ensure(0);

  @$pb.TagNumber(2)
  $fixnum.Int64 get editTimestampMS => $_getI64(1);
  @$pb.TagNumber(2)
  set editTimestampMS($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasEditTimestampMS() => $_has(1);
  @$pb.TagNumber(2)
  void clearEditTimestampMS() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.int get editorDeviceID => $_getIZ(2);
  @$pb.TagNumber(3)
  set editorDeviceID($core.int value) => $_setUnsignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasEditorDeviceID() => $_has(2);
  @$pb.TagNumber(3)
  void clearEditorDeviceID() => $_clearField(3);
}

class PhoneNumberToLIDMapping extends $pb.GeneratedMessage {
  factory PhoneNumberToLIDMapping({
    $core.String? pnJID,
    $core.String? lidJID,
  }) {
    final result = PhoneNumberToLIDMapping._();
    if (pnJID != null) result.pnJID = pnJID;
    if (lidJID != null) result.lidJID = lidJID;
    return result;
  }

  PhoneNumberToLIDMapping._();

  factory PhoneNumberToLIDMapping.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PhoneNumberToLIDMapping()..mergeFromBuffer(data, registry);
  factory PhoneNumberToLIDMapping.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PhoneNumberToLIDMapping()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PhoneNumberToLIDMapping',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufsHistorySync'),
      createEmptyInstance: PhoneNumberToLIDMapping.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'pnJID', protoName: 'pnJID')
    ..aOS(2, _omitFieldNames ? '' : 'lidJID', protoName: 'lidJID')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PhoneNumberToLIDMapping clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PhoneNumberToLIDMapping copyWith(
          void Function(PhoneNumberToLIDMapping) updates) =>
      super.copyWith((message) => updates(message as PhoneNumberToLIDMapping))
          as PhoneNumberToLIDMapping;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use PhoneNumberToLIDMapping() / PhoneNumberToLIDMapping.new instead')
  static PhoneNumberToLIDMapping create() => PhoneNumberToLIDMapping._();
  static $pb.GeneratedMessage $_createMessage() => PhoneNumberToLIDMapping._();
  @$core.override
  PhoneNumberToLIDMapping createEmptyInstance() => PhoneNumberToLIDMapping._();
  @$core.pragma('dart2js:noInline')
  static PhoneNumberToLIDMapping getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<PhoneNumberToLIDMapping>(
          PhoneNumberToLIDMapping.$_createMessage);
  static PhoneNumberToLIDMapping? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get pnJID => $_getSZ(0);
  @$pb.TagNumber(1)
  set pnJID($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasPnJID() => $_has(0);
  @$pb.TagNumber(1)
  void clearPnJID() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get lidJID => $_getSZ(1);
  @$pb.TagNumber(2)
  set lidJID($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasLidJID() => $_has(1);
  @$pb.TagNumber(2)
  void clearLidJID() => $_clearField(2);
}

class InlineContact extends $pb.GeneratedMessage {
  factory InlineContact({
    $core.String? pnJID,
    $core.String? lidJID,
    $core.String? fullName,
    $core.String? firstName,
    $core.String? username,
  }) {
    final result = InlineContact._();
    if (pnJID != null) result.pnJID = pnJID;
    if (lidJID != null) result.lidJID = lidJID;
    if (fullName != null) result.fullName = fullName;
    if (firstName != null) result.firstName = firstName;
    if (username != null) result.username = username;
    return result;
  }

  InlineContact._();

  factory InlineContact.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      InlineContact()..mergeFromBuffer(data, registry);
  factory InlineContact.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      InlineContact()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'InlineContact',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufsHistorySync'),
      createEmptyInstance: InlineContact.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'pnJID', protoName: 'pnJID')
    ..aOS(2, _omitFieldNames ? '' : 'lidJID', protoName: 'lidJID')
    ..aOS(3, _omitFieldNames ? '' : 'fullName', protoName: 'fullName')
    ..aOS(4, _omitFieldNames ? '' : 'firstName', protoName: 'firstName')
    ..aOS(5, _omitFieldNames ? '' : 'username')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  InlineContact clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  InlineContact copyWith(void Function(InlineContact) updates) =>
      super.copyWith((message) => updates(message as InlineContact))
          as InlineContact;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use InlineContact() / InlineContact.new instead')
  static InlineContact create() => InlineContact._();
  static $pb.GeneratedMessage $_createMessage() => InlineContact._();
  @$core.override
  InlineContact createEmptyInstance() => InlineContact._();
  @$core.pragma('dart2js:noInline')
  static InlineContact getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<InlineContact>(
          InlineContact.$_createMessage);
  static InlineContact? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get pnJID => $_getSZ(0);
  @$pb.TagNumber(1)
  set pnJID($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasPnJID() => $_has(0);
  @$pb.TagNumber(1)
  void clearPnJID() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get lidJID => $_getSZ(1);
  @$pb.TagNumber(2)
  set lidJID($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasLidJID() => $_has(1);
  @$pb.TagNumber(2)
  void clearLidJID() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get fullName => $_getSZ(2);
  @$pb.TagNumber(3)
  set fullName($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasFullName() => $_has(2);
  @$pb.TagNumber(3)
  void clearFullName() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get firstName => $_getSZ(3);
  @$pb.TagNumber(4)
  set firstName($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasFirstName() => $_has(3);
  @$pb.TagNumber(4)
  void clearFirstName() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get username => $_getSZ(4);
  @$pb.TagNumber(5)
  set username($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasUsername() => $_has(4);
  @$pb.TagNumber(5)
  void clearUsername() => $_clearField(5);
}

class HistorySyncMsg extends $pb.GeneratedMessage {
  factory HistorySyncMsg({
    $0.WebMessageInfo? message,
    $fixnum.Int64? msgOrderID,
  }) {
    final result = HistorySyncMsg._();
    if (message != null) result.message = message;
    if (msgOrderID != null) result.msgOrderID = msgOrderID;
    return result;
  }

  HistorySyncMsg._();

  factory HistorySyncMsg.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      HistorySyncMsg()..mergeFromBuffer(data, registry);
  factory HistorySyncMsg.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      HistorySyncMsg()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'HistorySyncMsg',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufsHistorySync'),
      createEmptyInstance: HistorySyncMsg.$_createMessage)
    ..aOM<$0.WebMessageInfo>(1, _omitFieldNames ? '' : 'message',
        subBuilder: $0.WebMessageInfo.$_createMessage)
    ..a<$fixnum.Int64>(
        2, _omitFieldNames ? '' : 'msgOrderID', $pb.PbFieldType.OU6,
        protoName: 'msgOrderID', defaultOrMaker: $fixnum.Int64.ZERO);

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  HistorySyncMsg clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  HistorySyncMsg copyWith(void Function(HistorySyncMsg) updates) =>
      super.copyWith((message) => updates(message as HistorySyncMsg))
          as HistorySyncMsg;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use HistorySyncMsg() / HistorySyncMsg.new instead')
  static HistorySyncMsg create() => HistorySyncMsg._();
  static $pb.GeneratedMessage $_createMessage() => HistorySyncMsg._();
  @$core.override
  HistorySyncMsg createEmptyInstance() => HistorySyncMsg._();
  @$core.pragma('dart2js:noInline')
  static HistorySyncMsg getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<HistorySyncMsg>(
          HistorySyncMsg.$_createMessage);
  static HistorySyncMsg? _defaultInstance;

  @$pb.TagNumber(1)
  $0.WebMessageInfo get message => $_getN(0);
  @$pb.TagNumber(1)
  set message($0.WebMessageInfo value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasMessage() => $_has(0);
  @$pb.TagNumber(1)
  void clearMessage() => $_clearField(1);
  @$pb.TagNumber(1)
  $0.WebMessageInfo ensureMessage() => $_ensure(0);

  @$pb.TagNumber(2)
  $fixnum.Int64 get msgOrderID => $_getI64(1);
  @$pb.TagNumber(2)
  set msgOrderID($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasMsgOrderID() => $_has(1);
  @$pb.TagNumber(2)
  void clearMsgOrderID() => $_clearField(2);
}

class Pushname extends $pb.GeneratedMessage {
  factory Pushname({
    $core.String? iD,
    $core.String? pushname,
  }) {
    final result = Pushname._();
    if (iD != null) result.iD = iD;
    if (pushname != null) result.pushname = pushname;
    return result;
  }

  Pushname._();

  factory Pushname.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Pushname()..mergeFromBuffer(data, registry);
  factory Pushname.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Pushname()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'Pushname',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufsHistorySync'),
      createEmptyInstance: Pushname.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'ID', protoName: 'ID')
    ..aOS(2, _omitFieldNames ? '' : 'pushname')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Pushname clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Pushname copyWith(void Function(Pushname) updates) =>
      super.copyWith((message) => updates(message as Pushname)) as Pushname;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Pushname() / Pushname.new instead')
  static Pushname create() => Pushname._();
  static $pb.GeneratedMessage $_createMessage() => Pushname._();
  @$core.override
  Pushname createEmptyInstance() => Pushname._();
  @$core.pragma('dart2js:noInline')
  static Pushname getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<Pushname>(Pushname.$_createMessage);
  static Pushname? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get iD => $_getSZ(0);
  @$pb.TagNumber(1)
  set iD($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasID() => $_has(0);
  @$pb.TagNumber(1)
  void clearID() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get pushname => $_getSZ(1);
  @$pb.TagNumber(2)
  set pushname($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasPushname() => $_has(1);
  @$pb.TagNumber(2)
  void clearPushname() => $_clearField(2);
}

class WallpaperSettings extends $pb.GeneratedMessage {
  factory WallpaperSettings({
    $core.String? filename,
    $core.int? opacity,
    $core.bool? isGenAi,
  }) {
    final result = WallpaperSettings._();
    if (filename != null) result.filename = filename;
    if (opacity != null) result.opacity = opacity;
    if (isGenAi != null) result.isGenAi = isGenAi;
    return result;
  }

  WallpaperSettings._();

  factory WallpaperSettings.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      WallpaperSettings()..mergeFromBuffer(data, registry);
  factory WallpaperSettings.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      WallpaperSettings()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'WallpaperSettings',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufsHistorySync'),
      createEmptyInstance: WallpaperSettings.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'filename')
    ..aI(2, _omitFieldNames ? '' : 'opacity', fieldType: $pb.PbFieldType.OU3)
    ..aOB(3, _omitFieldNames ? '' : 'isGenAi', protoName: 'isGenAi')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  WallpaperSettings clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  WallpaperSettings copyWith(void Function(WallpaperSettings) updates) =>
      super.copyWith((message) => updates(message as WallpaperSettings))
          as WallpaperSettings;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use WallpaperSettings() / WallpaperSettings.new instead')
  static WallpaperSettings create() => WallpaperSettings._();
  static $pb.GeneratedMessage $_createMessage() => WallpaperSettings._();
  @$core.override
  WallpaperSettings createEmptyInstance() => WallpaperSettings._();
  @$core.pragma('dart2js:noInline')
  static WallpaperSettings getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<WallpaperSettings>(
          WallpaperSettings.$_createMessage);
  static WallpaperSettings? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get filename => $_getSZ(0);
  @$pb.TagNumber(1)
  set filename($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasFilename() => $_has(0);
  @$pb.TagNumber(1)
  void clearFilename() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get opacity => $_getIZ(1);
  @$pb.TagNumber(2)
  set opacity($core.int value) => $_setUnsignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasOpacity() => $_has(1);
  @$pb.TagNumber(2)
  void clearOpacity() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.bool get isGenAi => $_getBF(2);
  @$pb.TagNumber(3)
  set isGenAi($core.bool value) => $_setBool(2, value);
  @$pb.TagNumber(3)
  $core.bool hasIsGenAi() => $_has(2);
  @$pb.TagNumber(3)
  void clearIsGenAi() => $_clearField(3);
}

class GlobalSettings extends $pb.GeneratedMessage {
  factory GlobalSettings({
    WallpaperSettings? lightThemeWallpaper,
    MediaVisibility? mediaVisibility,
    WallpaperSettings? darkThemeWallpaper,
    AutoDownloadSettings? autoDownloadWiFi,
    AutoDownloadSettings? autoDownloadCellular,
    AutoDownloadSettings? autoDownloadRoaming,
    $core.bool? showIndividualNotificationsPreview,
    $core.bool? showGroupNotificationsPreview,
    $core.int? disappearingModeDuration,
    $fixnum.Int64? disappearingModeTimestamp,
    AvatarUserSettings? avatarUserSettings,
    $core.int? fontSize,
    $core.bool? securityNotifications,
    $core.bool? autoUnarchiveChats,
    $core.int? videoQualityMode,
    $core.int? photoQualityMode,
    NotificationSettings? individualNotificationSettings,
    NotificationSettings? groupNotificationSettings,
    $4.ChatLockSettings? chatLockSettings,
    $fixnum.Int64? chatDbLidMigrationTimestamp,
  }) {
    final result = GlobalSettings._();
    if (lightThemeWallpaper != null)
      result.lightThemeWallpaper = lightThemeWallpaper;
    if (mediaVisibility != null) result.mediaVisibility = mediaVisibility;
    if (darkThemeWallpaper != null)
      result.darkThemeWallpaper = darkThemeWallpaper;
    if (autoDownloadWiFi != null) result.autoDownloadWiFi = autoDownloadWiFi;
    if (autoDownloadCellular != null)
      result.autoDownloadCellular = autoDownloadCellular;
    if (autoDownloadRoaming != null)
      result.autoDownloadRoaming = autoDownloadRoaming;
    if (showIndividualNotificationsPreview != null)
      result.showIndividualNotificationsPreview =
          showIndividualNotificationsPreview;
    if (showGroupNotificationsPreview != null)
      result.showGroupNotificationsPreview = showGroupNotificationsPreview;
    if (disappearingModeDuration != null)
      result.disappearingModeDuration = disappearingModeDuration;
    if (disappearingModeTimestamp != null)
      result.disappearingModeTimestamp = disappearingModeTimestamp;
    if (avatarUserSettings != null)
      result.avatarUserSettings = avatarUserSettings;
    if (fontSize != null) result.fontSize = fontSize;
    if (securityNotifications != null)
      result.securityNotifications = securityNotifications;
    if (autoUnarchiveChats != null)
      result.autoUnarchiveChats = autoUnarchiveChats;
    if (videoQualityMode != null) result.videoQualityMode = videoQualityMode;
    if (photoQualityMode != null) result.photoQualityMode = photoQualityMode;
    if (individualNotificationSettings != null)
      result.individualNotificationSettings = individualNotificationSettings;
    if (groupNotificationSettings != null)
      result.groupNotificationSettings = groupNotificationSettings;
    if (chatLockSettings != null) result.chatLockSettings = chatLockSettings;
    if (chatDbLidMigrationTimestamp != null)
      result.chatDbLidMigrationTimestamp = chatDbLidMigrationTimestamp;
    return result;
  }

  GlobalSettings._();

  factory GlobalSettings.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GlobalSettings()..mergeFromBuffer(data, registry);
  factory GlobalSettings.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GlobalSettings()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GlobalSettings',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufsHistorySync'),
      createEmptyInstance: GlobalSettings.$_createMessage)
    ..aOM<WallpaperSettings>(1, _omitFieldNames ? '' : 'lightThemeWallpaper',
        protoName: 'lightThemeWallpaper',
        subBuilder: WallpaperSettings.$_createMessage)
    ..aE<MediaVisibility>(2, _omitFieldNames ? '' : 'mediaVisibility',
        protoName: 'mediaVisibility', enumValues: MediaVisibility.values)
    ..aOM<WallpaperSettings>(3, _omitFieldNames ? '' : 'darkThemeWallpaper',
        protoName: 'darkThemeWallpaper',
        subBuilder: WallpaperSettings.$_createMessage)
    ..aOM<AutoDownloadSettings>(4, _omitFieldNames ? '' : 'autoDownloadWiFi',
        protoName: 'autoDownloadWiFi',
        subBuilder: AutoDownloadSettings.$_createMessage)
    ..aOM<AutoDownloadSettings>(
        5, _omitFieldNames ? '' : 'autoDownloadCellular',
        protoName: 'autoDownloadCellular',
        subBuilder: AutoDownloadSettings.$_createMessage)
    ..aOM<AutoDownloadSettings>(6, _omitFieldNames ? '' : 'autoDownloadRoaming',
        protoName: 'autoDownloadRoaming',
        subBuilder: AutoDownloadSettings.$_createMessage)
    ..aOB(7, _omitFieldNames ? '' : 'showIndividualNotificationsPreview',
        protoName: 'showIndividualNotificationsPreview')
    ..aOB(8, _omitFieldNames ? '' : 'showGroupNotificationsPreview',
        protoName: 'showGroupNotificationsPreview')
    ..aI(9, _omitFieldNames ? '' : 'disappearingModeDuration',
        protoName: 'disappearingModeDuration')
    ..aInt64(10, _omitFieldNames ? '' : 'disappearingModeTimestamp',
        protoName: 'disappearingModeTimestamp')
    ..aOM<AvatarUserSettings>(11, _omitFieldNames ? '' : 'avatarUserSettings',
        protoName: 'avatarUserSettings',
        subBuilder: AvatarUserSettings.$_createMessage)
    ..aI(12, _omitFieldNames ? '' : 'fontSize', protoName: 'fontSize')
    ..aOB(13, _omitFieldNames ? '' : 'securityNotifications',
        protoName: 'securityNotifications')
    ..aOB(14, _omitFieldNames ? '' : 'autoUnarchiveChats',
        protoName: 'autoUnarchiveChats')
    ..aI(15, _omitFieldNames ? '' : 'videoQualityMode',
        protoName: 'videoQualityMode')
    ..aI(16, _omitFieldNames ? '' : 'photoQualityMode',
        protoName: 'photoQualityMode')
    ..aOM<NotificationSettings>(
        17, _omitFieldNames ? '' : 'individualNotificationSettings',
        protoName: 'individualNotificationSettings',
        subBuilder: NotificationSettings.$_createMessage)
    ..aOM<NotificationSettings>(
        18, _omitFieldNames ? '' : 'groupNotificationSettings',
        protoName: 'groupNotificationSettings',
        subBuilder: NotificationSettings.$_createMessage)
    ..aOM<$4.ChatLockSettings>(19, _omitFieldNames ? '' : 'chatLockSettings',
        protoName: 'chatLockSettings',
        subBuilder: $4.ChatLockSettings.$_createMessage)
    ..aInt64(20, _omitFieldNames ? '' : 'chatDbLidMigrationTimestamp',
        protoName: 'chatDbLidMigrationTimestamp')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GlobalSettings clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GlobalSettings copyWith(void Function(GlobalSettings) updates) =>
      super.copyWith((message) => updates(message as GlobalSettings))
          as GlobalSettings;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use GlobalSettings() / GlobalSettings.new instead')
  static GlobalSettings create() => GlobalSettings._();
  static $pb.GeneratedMessage $_createMessage() => GlobalSettings._();
  @$core.override
  GlobalSettings createEmptyInstance() => GlobalSettings._();
  @$core.pragma('dart2js:noInline')
  static GlobalSettings getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<GlobalSettings>(
          GlobalSettings.$_createMessage);
  static GlobalSettings? _defaultInstance;

  @$pb.TagNumber(1)
  WallpaperSettings get lightThemeWallpaper => $_getN(0);
  @$pb.TagNumber(1)
  set lightThemeWallpaper(WallpaperSettings value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasLightThemeWallpaper() => $_has(0);
  @$pb.TagNumber(1)
  void clearLightThemeWallpaper() => $_clearField(1);
  @$pb.TagNumber(1)
  WallpaperSettings ensureLightThemeWallpaper() => $_ensure(0);

  @$pb.TagNumber(2)
  MediaVisibility get mediaVisibility => $_getN(1);
  @$pb.TagNumber(2)
  set mediaVisibility(MediaVisibility value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasMediaVisibility() => $_has(1);
  @$pb.TagNumber(2)
  void clearMediaVisibility() => $_clearField(2);

  @$pb.TagNumber(3)
  WallpaperSettings get darkThemeWallpaper => $_getN(2);
  @$pb.TagNumber(3)
  set darkThemeWallpaper(WallpaperSettings value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasDarkThemeWallpaper() => $_has(2);
  @$pb.TagNumber(3)
  void clearDarkThemeWallpaper() => $_clearField(3);
  @$pb.TagNumber(3)
  WallpaperSettings ensureDarkThemeWallpaper() => $_ensure(2);

  @$pb.TagNumber(4)
  AutoDownloadSettings get autoDownloadWiFi => $_getN(3);
  @$pb.TagNumber(4)
  set autoDownloadWiFi(AutoDownloadSettings value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasAutoDownloadWiFi() => $_has(3);
  @$pb.TagNumber(4)
  void clearAutoDownloadWiFi() => $_clearField(4);
  @$pb.TagNumber(4)
  AutoDownloadSettings ensureAutoDownloadWiFi() => $_ensure(3);

  @$pb.TagNumber(5)
  AutoDownloadSettings get autoDownloadCellular => $_getN(4);
  @$pb.TagNumber(5)
  set autoDownloadCellular(AutoDownloadSettings value) => $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasAutoDownloadCellular() => $_has(4);
  @$pb.TagNumber(5)
  void clearAutoDownloadCellular() => $_clearField(5);
  @$pb.TagNumber(5)
  AutoDownloadSettings ensureAutoDownloadCellular() => $_ensure(4);

  @$pb.TagNumber(6)
  AutoDownloadSettings get autoDownloadRoaming => $_getN(5);
  @$pb.TagNumber(6)
  set autoDownloadRoaming(AutoDownloadSettings value) => $_setField(6, value);
  @$pb.TagNumber(6)
  $core.bool hasAutoDownloadRoaming() => $_has(5);
  @$pb.TagNumber(6)
  void clearAutoDownloadRoaming() => $_clearField(6);
  @$pb.TagNumber(6)
  AutoDownloadSettings ensureAutoDownloadRoaming() => $_ensure(5);

  @$pb.TagNumber(7)
  $core.bool get showIndividualNotificationsPreview => $_getBF(6);
  @$pb.TagNumber(7)
  set showIndividualNotificationsPreview($core.bool value) =>
      $_setBool(6, value);
  @$pb.TagNumber(7)
  $core.bool hasShowIndividualNotificationsPreview() => $_has(6);
  @$pb.TagNumber(7)
  void clearShowIndividualNotificationsPreview() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.bool get showGroupNotificationsPreview => $_getBF(7);
  @$pb.TagNumber(8)
  set showGroupNotificationsPreview($core.bool value) => $_setBool(7, value);
  @$pb.TagNumber(8)
  $core.bool hasShowGroupNotificationsPreview() => $_has(7);
  @$pb.TagNumber(8)
  void clearShowGroupNotificationsPreview() => $_clearField(8);

  @$pb.TagNumber(9)
  $core.int get disappearingModeDuration => $_getIZ(8);
  @$pb.TagNumber(9)
  set disappearingModeDuration($core.int value) => $_setSignedInt32(8, value);
  @$pb.TagNumber(9)
  $core.bool hasDisappearingModeDuration() => $_has(8);
  @$pb.TagNumber(9)
  void clearDisappearingModeDuration() => $_clearField(9);

  @$pb.TagNumber(10)
  $fixnum.Int64 get disappearingModeTimestamp => $_getI64(9);
  @$pb.TagNumber(10)
  set disappearingModeTimestamp($fixnum.Int64 value) => $_setInt64(9, value);
  @$pb.TagNumber(10)
  $core.bool hasDisappearingModeTimestamp() => $_has(9);
  @$pb.TagNumber(10)
  void clearDisappearingModeTimestamp() => $_clearField(10);

  @$pb.TagNumber(11)
  AvatarUserSettings get avatarUserSettings => $_getN(10);
  @$pb.TagNumber(11)
  set avatarUserSettings(AvatarUserSettings value) => $_setField(11, value);
  @$pb.TagNumber(11)
  $core.bool hasAvatarUserSettings() => $_has(10);
  @$pb.TagNumber(11)
  void clearAvatarUserSettings() => $_clearField(11);
  @$pb.TagNumber(11)
  AvatarUserSettings ensureAvatarUserSettings() => $_ensure(10);

  @$pb.TagNumber(12)
  $core.int get fontSize => $_getIZ(11);
  @$pb.TagNumber(12)
  set fontSize($core.int value) => $_setSignedInt32(11, value);
  @$pb.TagNumber(12)
  $core.bool hasFontSize() => $_has(11);
  @$pb.TagNumber(12)
  void clearFontSize() => $_clearField(12);

  @$pb.TagNumber(13)
  $core.bool get securityNotifications => $_getBF(12);
  @$pb.TagNumber(13)
  set securityNotifications($core.bool value) => $_setBool(12, value);
  @$pb.TagNumber(13)
  $core.bool hasSecurityNotifications() => $_has(12);
  @$pb.TagNumber(13)
  void clearSecurityNotifications() => $_clearField(13);

  @$pb.TagNumber(14)
  $core.bool get autoUnarchiveChats => $_getBF(13);
  @$pb.TagNumber(14)
  set autoUnarchiveChats($core.bool value) => $_setBool(13, value);
  @$pb.TagNumber(14)
  $core.bool hasAutoUnarchiveChats() => $_has(13);
  @$pb.TagNumber(14)
  void clearAutoUnarchiveChats() => $_clearField(14);

  @$pb.TagNumber(15)
  $core.int get videoQualityMode => $_getIZ(14);
  @$pb.TagNumber(15)
  set videoQualityMode($core.int value) => $_setSignedInt32(14, value);
  @$pb.TagNumber(15)
  $core.bool hasVideoQualityMode() => $_has(14);
  @$pb.TagNumber(15)
  void clearVideoQualityMode() => $_clearField(15);

  @$pb.TagNumber(16)
  $core.int get photoQualityMode => $_getIZ(15);
  @$pb.TagNumber(16)
  set photoQualityMode($core.int value) => $_setSignedInt32(15, value);
  @$pb.TagNumber(16)
  $core.bool hasPhotoQualityMode() => $_has(15);
  @$pb.TagNumber(16)
  void clearPhotoQualityMode() => $_clearField(16);

  @$pb.TagNumber(17)
  NotificationSettings get individualNotificationSettings => $_getN(16);
  @$pb.TagNumber(17)
  set individualNotificationSettings(NotificationSettings value) =>
      $_setField(17, value);
  @$pb.TagNumber(17)
  $core.bool hasIndividualNotificationSettings() => $_has(16);
  @$pb.TagNumber(17)
  void clearIndividualNotificationSettings() => $_clearField(17);
  @$pb.TagNumber(17)
  NotificationSettings ensureIndividualNotificationSettings() => $_ensure(16);

  @$pb.TagNumber(18)
  NotificationSettings get groupNotificationSettings => $_getN(17);
  @$pb.TagNumber(18)
  set groupNotificationSettings(NotificationSettings value) =>
      $_setField(18, value);
  @$pb.TagNumber(18)
  $core.bool hasGroupNotificationSettings() => $_has(17);
  @$pb.TagNumber(18)
  void clearGroupNotificationSettings() => $_clearField(18);
  @$pb.TagNumber(18)
  NotificationSettings ensureGroupNotificationSettings() => $_ensure(17);

  @$pb.TagNumber(19)
  $4.ChatLockSettings get chatLockSettings => $_getN(18);
  @$pb.TagNumber(19)
  set chatLockSettings($4.ChatLockSettings value) => $_setField(19, value);
  @$pb.TagNumber(19)
  $core.bool hasChatLockSettings() => $_has(18);
  @$pb.TagNumber(19)
  void clearChatLockSettings() => $_clearField(19);
  @$pb.TagNumber(19)
  $4.ChatLockSettings ensureChatLockSettings() => $_ensure(18);

  @$pb.TagNumber(20)
  $fixnum.Int64 get chatDbLidMigrationTimestamp => $_getI64(19);
  @$pb.TagNumber(20)
  set chatDbLidMigrationTimestamp($fixnum.Int64 value) => $_setInt64(19, value);
  @$pb.TagNumber(20)
  $core.bool hasChatDbLidMigrationTimestamp() => $_has(19);
  @$pb.TagNumber(20)
  void clearChatDbLidMigrationTimestamp() => $_clearField(20);
}

class AutoDownloadSettings extends $pb.GeneratedMessage {
  factory AutoDownloadSettings({
    $core.bool? downloadImages,
    $core.bool? downloadAudio,
    $core.bool? downloadVideo,
    $core.bool? downloadDocuments,
  }) {
    final result = AutoDownloadSettings._();
    if (downloadImages != null) result.downloadImages = downloadImages;
    if (downloadAudio != null) result.downloadAudio = downloadAudio;
    if (downloadVideo != null) result.downloadVideo = downloadVideo;
    if (downloadDocuments != null) result.downloadDocuments = downloadDocuments;
    return result;
  }

  AutoDownloadSettings._();

  factory AutoDownloadSettings.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AutoDownloadSettings()..mergeFromBuffer(data, registry);
  factory AutoDownloadSettings.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AutoDownloadSettings()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'AutoDownloadSettings',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufsHistorySync'),
      createEmptyInstance: AutoDownloadSettings.$_createMessage)
    ..aOB(1, _omitFieldNames ? '' : 'downloadImages',
        protoName: 'downloadImages')
    ..aOB(2, _omitFieldNames ? '' : 'downloadAudio', protoName: 'downloadAudio')
    ..aOB(3, _omitFieldNames ? '' : 'downloadVideo', protoName: 'downloadVideo')
    ..aOB(4, _omitFieldNames ? '' : 'downloadDocuments',
        protoName: 'downloadDocuments')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AutoDownloadSettings clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AutoDownloadSettings copyWith(void Function(AutoDownloadSettings) updates) =>
      super.copyWith((message) => updates(message as AutoDownloadSettings))
          as AutoDownloadSettings;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use AutoDownloadSettings() / AutoDownloadSettings.new instead')
  static AutoDownloadSettings create() => AutoDownloadSettings._();
  static $pb.GeneratedMessage $_createMessage() => AutoDownloadSettings._();
  @$core.override
  AutoDownloadSettings createEmptyInstance() => AutoDownloadSettings._();
  @$core.pragma('dart2js:noInline')
  static AutoDownloadSettings getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<AutoDownloadSettings>(
          AutoDownloadSettings.$_createMessage);
  static AutoDownloadSettings? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get downloadImages => $_getBF(0);
  @$pb.TagNumber(1)
  set downloadImages($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasDownloadImages() => $_has(0);
  @$pb.TagNumber(1)
  void clearDownloadImages() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.bool get downloadAudio => $_getBF(1);
  @$pb.TagNumber(2)
  set downloadAudio($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasDownloadAudio() => $_has(1);
  @$pb.TagNumber(2)
  void clearDownloadAudio() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.bool get downloadVideo => $_getBF(2);
  @$pb.TagNumber(3)
  set downloadVideo($core.bool value) => $_setBool(2, value);
  @$pb.TagNumber(3)
  $core.bool hasDownloadVideo() => $_has(2);
  @$pb.TagNumber(3)
  void clearDownloadVideo() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.bool get downloadDocuments => $_getBF(3);
  @$pb.TagNumber(4)
  set downloadDocuments($core.bool value) => $_setBool(3, value);
  @$pb.TagNumber(4)
  $core.bool hasDownloadDocuments() => $_has(3);
  @$pb.TagNumber(4)
  void clearDownloadDocuments() => $_clearField(4);
}

class StickerMetadata extends $pb.GeneratedMessage {
  factory StickerMetadata({
    $core.String? uRL,
    $core.List<$core.int>? fileSHA256,
    $core.List<$core.int>? fileEncSHA256,
    $core.List<$core.int>? mediaKey,
    $core.String? mimetype,
    $core.int? height,
    $core.int? width,
    $core.String? directPath,
    $fixnum.Int64? fileLength,
    $core.double? weight,
    $fixnum.Int64? lastStickerSentTS,
    $core.bool? isLottie,
    $core.String? imageHash,
    $core.bool? isAvatarSticker,
    $1.StickerAudio? audio,
  }) {
    final result = StickerMetadata._();
    if (uRL != null) result.uRL = uRL;
    if (fileSHA256 != null) result.fileSHA256 = fileSHA256;
    if (fileEncSHA256 != null) result.fileEncSHA256 = fileEncSHA256;
    if (mediaKey != null) result.mediaKey = mediaKey;
    if (mimetype != null) result.mimetype = mimetype;
    if (height != null) result.height = height;
    if (width != null) result.width = width;
    if (directPath != null) result.directPath = directPath;
    if (fileLength != null) result.fileLength = fileLength;
    if (weight != null) result.weight = weight;
    if (lastStickerSentTS != null) result.lastStickerSentTS = lastStickerSentTS;
    if (isLottie != null) result.isLottie = isLottie;
    if (imageHash != null) result.imageHash = imageHash;
    if (isAvatarSticker != null) result.isAvatarSticker = isAvatarSticker;
    if (audio != null) result.audio = audio;
    return result;
  }

  StickerMetadata._();

  factory StickerMetadata.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      StickerMetadata()..mergeFromBuffer(data, registry);
  factory StickerMetadata.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      StickerMetadata()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'StickerMetadata',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufsHistorySync'),
      createEmptyInstance: StickerMetadata.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'URL', protoName: 'URL')
    ..a<$core.List<$core.int>>(
        2, _omitFieldNames ? '' : 'fileSHA256', $pb.PbFieldType.OY,
        protoName: 'fileSHA256')
    ..a<$core.List<$core.int>>(
        3, _omitFieldNames ? '' : 'fileEncSHA256', $pb.PbFieldType.OY,
        protoName: 'fileEncSHA256')
    ..a<$core.List<$core.int>>(
        4, _omitFieldNames ? '' : 'mediaKey', $pb.PbFieldType.OY,
        protoName: 'mediaKey')
    ..aOS(5, _omitFieldNames ? '' : 'mimetype')
    ..aI(6, _omitFieldNames ? '' : 'height', fieldType: $pb.PbFieldType.OU3)
    ..aI(7, _omitFieldNames ? '' : 'width', fieldType: $pb.PbFieldType.OU3)
    ..aOS(8, _omitFieldNames ? '' : 'directPath', protoName: 'directPath')
    ..a<$fixnum.Int64>(
        9, _omitFieldNames ? '' : 'fileLength', $pb.PbFieldType.OU6,
        protoName: 'fileLength', defaultOrMaker: $fixnum.Int64.ZERO)
    ..aD(10, _omitFieldNames ? '' : 'weight', fieldType: $pb.PbFieldType.OF)
    ..aInt64(11, _omitFieldNames ? '' : 'lastStickerSentTS',
        protoName: 'lastStickerSentTS')
    ..aOB(12, _omitFieldNames ? '' : 'isLottie', protoName: 'isLottie')
    ..aOS(13, _omitFieldNames ? '' : 'imageHash', protoName: 'imageHash')
    ..aOB(14, _omitFieldNames ? '' : 'isAvatarSticker',
        protoName: 'isAvatarSticker')
    ..aOM<$1.StickerAudio>(15, _omitFieldNames ? '' : 'audio',
        subBuilder: $1.StickerAudio.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  StickerMetadata clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  StickerMetadata copyWith(void Function(StickerMetadata) updates) =>
      super.copyWith((message) => updates(message as StickerMetadata))
          as StickerMetadata;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use StickerMetadata() / StickerMetadata.new instead')
  static StickerMetadata create() => StickerMetadata._();
  static $pb.GeneratedMessage $_createMessage() => StickerMetadata._();
  @$core.override
  StickerMetadata createEmptyInstance() => StickerMetadata._();
  @$core.pragma('dart2js:noInline')
  static StickerMetadata getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<StickerMetadata>(
          StickerMetadata.$_createMessage);
  static StickerMetadata? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get uRL => $_getSZ(0);
  @$pb.TagNumber(1)
  set uRL($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasURL() => $_has(0);
  @$pb.TagNumber(1)
  void clearURL() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.List<$core.int> get fileSHA256 => $_getN(1);
  @$pb.TagNumber(2)
  set fileSHA256($core.List<$core.int> value) => $_setBytes(1, value);
  @$pb.TagNumber(2)
  $core.bool hasFileSHA256() => $_has(1);
  @$pb.TagNumber(2)
  void clearFileSHA256() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.List<$core.int> get fileEncSHA256 => $_getN(2);
  @$pb.TagNumber(3)
  set fileEncSHA256($core.List<$core.int> value) => $_setBytes(2, value);
  @$pb.TagNumber(3)
  $core.bool hasFileEncSHA256() => $_has(2);
  @$pb.TagNumber(3)
  void clearFileEncSHA256() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.List<$core.int> get mediaKey => $_getN(3);
  @$pb.TagNumber(4)
  set mediaKey($core.List<$core.int> value) => $_setBytes(3, value);
  @$pb.TagNumber(4)
  $core.bool hasMediaKey() => $_has(3);
  @$pb.TagNumber(4)
  void clearMediaKey() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get mimetype => $_getSZ(4);
  @$pb.TagNumber(5)
  set mimetype($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasMimetype() => $_has(4);
  @$pb.TagNumber(5)
  void clearMimetype() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.int get height => $_getIZ(5);
  @$pb.TagNumber(6)
  set height($core.int value) => $_setUnsignedInt32(5, value);
  @$pb.TagNumber(6)
  $core.bool hasHeight() => $_has(5);
  @$pb.TagNumber(6)
  void clearHeight() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.int get width => $_getIZ(6);
  @$pb.TagNumber(7)
  set width($core.int value) => $_setUnsignedInt32(6, value);
  @$pb.TagNumber(7)
  $core.bool hasWidth() => $_has(6);
  @$pb.TagNumber(7)
  void clearWidth() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.String get directPath => $_getSZ(7);
  @$pb.TagNumber(8)
  set directPath($core.String value) => $_setString(7, value);
  @$pb.TagNumber(8)
  $core.bool hasDirectPath() => $_has(7);
  @$pb.TagNumber(8)
  void clearDirectPath() => $_clearField(8);

  @$pb.TagNumber(9)
  $fixnum.Int64 get fileLength => $_getI64(8);
  @$pb.TagNumber(9)
  set fileLength($fixnum.Int64 value) => $_setInt64(8, value);
  @$pb.TagNumber(9)
  $core.bool hasFileLength() => $_has(8);
  @$pb.TagNumber(9)
  void clearFileLength() => $_clearField(9);

  @$pb.TagNumber(10)
  $core.double get weight => $_getN(9);
  @$pb.TagNumber(10)
  set weight($core.double value) => $_setFloat(9, value);
  @$pb.TagNumber(10)
  $core.bool hasWeight() => $_has(9);
  @$pb.TagNumber(10)
  void clearWeight() => $_clearField(10);

  @$pb.TagNumber(11)
  $fixnum.Int64 get lastStickerSentTS => $_getI64(10);
  @$pb.TagNumber(11)
  set lastStickerSentTS($fixnum.Int64 value) => $_setInt64(10, value);
  @$pb.TagNumber(11)
  $core.bool hasLastStickerSentTS() => $_has(10);
  @$pb.TagNumber(11)
  void clearLastStickerSentTS() => $_clearField(11);

  @$pb.TagNumber(12)
  $core.bool get isLottie => $_getBF(11);
  @$pb.TagNumber(12)
  set isLottie($core.bool value) => $_setBool(11, value);
  @$pb.TagNumber(12)
  $core.bool hasIsLottie() => $_has(11);
  @$pb.TagNumber(12)
  void clearIsLottie() => $_clearField(12);

  @$pb.TagNumber(13)
  $core.String get imageHash => $_getSZ(12);
  @$pb.TagNumber(13)
  set imageHash($core.String value) => $_setString(12, value);
  @$pb.TagNumber(13)
  $core.bool hasImageHash() => $_has(12);
  @$pb.TagNumber(13)
  void clearImageHash() => $_clearField(13);

  @$pb.TagNumber(14)
  $core.bool get isAvatarSticker => $_getBF(13);
  @$pb.TagNumber(14)
  set isAvatarSticker($core.bool value) => $_setBool(13, value);
  @$pb.TagNumber(14)
  $core.bool hasIsAvatarSticker() => $_has(13);
  @$pb.TagNumber(14)
  void clearIsAvatarSticker() => $_clearField(14);

  @$pb.TagNumber(15)
  $1.StickerAudio get audio => $_getN(14);
  @$pb.TagNumber(15)
  set audio($1.StickerAudio value) => $_setField(15, value);
  @$pb.TagNumber(15)
  $core.bool hasAudio() => $_has(14);
  @$pb.TagNumber(15)
  void clearAudio() => $_clearField(15);
  @$pb.TagNumber(15)
  $1.StickerAudio ensureAudio() => $_ensure(14);
}

class PastParticipants extends $pb.GeneratedMessage {
  factory PastParticipants({
    $core.String? groupJID,
    $core.Iterable<PastParticipant>? pastParticipants,
  }) {
    final result = PastParticipants._();
    if (groupJID != null) result.groupJID = groupJID;
    if (pastParticipants != null)
      result.pastParticipants.addAll(pastParticipants);
    return result;
  }

  PastParticipants._();

  factory PastParticipants.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PastParticipants()..mergeFromBuffer(data, registry);
  factory PastParticipants.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PastParticipants()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PastParticipants',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufsHistorySync'),
      createEmptyInstance: PastParticipants.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'groupJID', protoName: 'groupJID')
    ..pPM<PastParticipant>(2, _omitFieldNames ? '' : 'pastParticipants',
        protoName: 'pastParticipants',
        subBuilder: PastParticipant.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PastParticipants clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PastParticipants copyWith(void Function(PastParticipants) updates) =>
      super.copyWith((message) => updates(message as PastParticipants))
          as PastParticipants;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use PastParticipants() / PastParticipants.new instead')
  static PastParticipants create() => PastParticipants._();
  static $pb.GeneratedMessage $_createMessage() => PastParticipants._();
  @$core.override
  PastParticipants createEmptyInstance() => PastParticipants._();
  @$core.pragma('dart2js:noInline')
  static PastParticipants getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<PastParticipants>(
          PastParticipants.$_createMessage);
  static PastParticipants? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get groupJID => $_getSZ(0);
  @$pb.TagNumber(1)
  set groupJID($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasGroupJID() => $_has(0);
  @$pb.TagNumber(1)
  void clearGroupJID() => $_clearField(1);

  @$pb.TagNumber(2)
  $pb.PbList<PastParticipant> get pastParticipants => $_getList(1);
}

class AvatarUserSettings extends $pb.GeneratedMessage {
  factory AvatarUserSettings({
    $core.String? fBID,
    $core.String? password,
  }) {
    final result = AvatarUserSettings._();
    if (fBID != null) result.fBID = fBID;
    if (password != null) result.password = password;
    return result;
  }

  AvatarUserSettings._();

  factory AvatarUserSettings.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AvatarUserSettings()..mergeFromBuffer(data, registry);
  factory AvatarUserSettings.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AvatarUserSettings()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'AvatarUserSettings',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufsHistorySync'),
      createEmptyInstance: AvatarUserSettings.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'FBID', protoName: 'FBID')
    ..aOS(2, _omitFieldNames ? '' : 'password')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AvatarUserSettings clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AvatarUserSettings copyWith(void Function(AvatarUserSettings) updates) =>
      super.copyWith((message) => updates(message as AvatarUserSettings))
          as AvatarUserSettings;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use AvatarUserSettings() / AvatarUserSettings.new instead')
  static AvatarUserSettings create() => AvatarUserSettings._();
  static $pb.GeneratedMessage $_createMessage() => AvatarUserSettings._();
  @$core.override
  AvatarUserSettings createEmptyInstance() => AvatarUserSettings._();
  @$core.pragma('dart2js:noInline')
  static AvatarUserSettings getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<AvatarUserSettings>(
          AvatarUserSettings.$_createMessage);
  static AvatarUserSettings? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get fBID => $_getSZ(0);
  @$pb.TagNumber(1)
  set fBID($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasFBID() => $_has(0);
  @$pb.TagNumber(1)
  void clearFBID() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get password => $_getSZ(1);
  @$pb.TagNumber(2)
  set password($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasPassword() => $_has(1);
  @$pb.TagNumber(2)
  void clearPassword() => $_clearField(2);
}

class NotificationSettings extends $pb.GeneratedMessage {
  factory NotificationSettings({
    $core.String? messageVibrate,
    $core.String? messagePopup,
    $core.String? messageLight,
    $core.bool? lowPriorityNotifications,
    $core.bool? reactionsMuted,
    $core.String? callVibrate,
  }) {
    final result = NotificationSettings._();
    if (messageVibrate != null) result.messageVibrate = messageVibrate;
    if (messagePopup != null) result.messagePopup = messagePopup;
    if (messageLight != null) result.messageLight = messageLight;
    if (lowPriorityNotifications != null)
      result.lowPriorityNotifications = lowPriorityNotifications;
    if (reactionsMuted != null) result.reactionsMuted = reactionsMuted;
    if (callVibrate != null) result.callVibrate = callVibrate;
    return result;
  }

  NotificationSettings._();

  factory NotificationSettings.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      NotificationSettings()..mergeFromBuffer(data, registry);
  factory NotificationSettings.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      NotificationSettings()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'NotificationSettings',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufsHistorySync'),
      createEmptyInstance: NotificationSettings.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'messageVibrate',
        protoName: 'messageVibrate')
    ..aOS(2, _omitFieldNames ? '' : 'messagePopup', protoName: 'messagePopup')
    ..aOS(3, _omitFieldNames ? '' : 'messageLight', protoName: 'messageLight')
    ..aOB(4, _omitFieldNames ? '' : 'lowPriorityNotifications',
        protoName: 'lowPriorityNotifications')
    ..aOB(5, _omitFieldNames ? '' : 'reactionsMuted',
        protoName: 'reactionsMuted')
    ..aOS(6, _omitFieldNames ? '' : 'callVibrate', protoName: 'callVibrate')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  NotificationSettings clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  NotificationSettings copyWith(void Function(NotificationSettings) updates) =>
      super.copyWith((message) => updates(message as NotificationSettings))
          as NotificationSettings;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use NotificationSettings() / NotificationSettings.new instead')
  static NotificationSettings create() => NotificationSettings._();
  static $pb.GeneratedMessage $_createMessage() => NotificationSettings._();
  @$core.override
  NotificationSettings createEmptyInstance() => NotificationSettings._();
  @$core.pragma('dart2js:noInline')
  static NotificationSettings getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<NotificationSettings>(
          NotificationSettings.$_createMessage);
  static NotificationSettings? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get messageVibrate => $_getSZ(0);
  @$pb.TagNumber(1)
  set messageVibrate($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasMessageVibrate() => $_has(0);
  @$pb.TagNumber(1)
  void clearMessageVibrate() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get messagePopup => $_getSZ(1);
  @$pb.TagNumber(2)
  set messagePopup($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasMessagePopup() => $_has(1);
  @$pb.TagNumber(2)
  void clearMessagePopup() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get messageLight => $_getSZ(2);
  @$pb.TagNumber(3)
  set messageLight($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasMessageLight() => $_has(2);
  @$pb.TagNumber(3)
  void clearMessageLight() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.bool get lowPriorityNotifications => $_getBF(3);
  @$pb.TagNumber(4)
  set lowPriorityNotifications($core.bool value) => $_setBool(3, value);
  @$pb.TagNumber(4)
  $core.bool hasLowPriorityNotifications() => $_has(3);
  @$pb.TagNumber(4)
  void clearLowPriorityNotifications() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.bool get reactionsMuted => $_getBF(4);
  @$pb.TagNumber(5)
  set reactionsMuted($core.bool value) => $_setBool(4, value);
  @$pb.TagNumber(5)
  $core.bool hasReactionsMuted() => $_has(4);
  @$pb.TagNumber(5)
  void clearReactionsMuted() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get callVibrate => $_getSZ(5);
  @$pb.TagNumber(6)
  set callVibrate($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasCallVibrate() => $_has(5);
  @$pb.TagNumber(6)
  void clearCallVibrate() => $_clearField(6);
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
