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

import 'package:protobuf/protobuf.dart' as $pb;

class CollectionName extends $pb.ProtobufEnum {
  static const CollectionName COLLECTION_NAME_UNKNOWN =
      CollectionName._(0, _omitEnumNames ? '' : 'COLLECTION_NAME_UNKNOWN');
  static const CollectionName REGULAR =
      CollectionName._(1, _omitEnumNames ? '' : 'REGULAR');
  static const CollectionName REGULAR_LOW =
      CollectionName._(2, _omitEnumNames ? '' : 'REGULAR_LOW');
  static const CollectionName REGULAR_HIGH =
      CollectionName._(3, _omitEnumNames ? '' : 'REGULAR_HIGH');
  static const CollectionName CRITICAL_BLOCK =
      CollectionName._(4, _omitEnumNames ? '' : 'CRITICAL_BLOCK');
  static const CollectionName CRITICAL_UNBLOCK_LOW =
      CollectionName._(5, _omitEnumNames ? '' : 'CRITICAL_UNBLOCK_LOW');

  static const $core.List<CollectionName> values = <CollectionName>[
    COLLECTION_NAME_UNKNOWN,
    REGULAR,
    REGULAR_LOW,
    REGULAR_HIGH,
    CRITICAL_BLOCK,
    CRITICAL_UNBLOCK_LOW,
  ];

  static final $core.List<CollectionName?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 5);
  static CollectionName? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const CollectionName._(super.value, super.name);
}

class MutationProps extends $pb.ProtobufEnum {
  static const MutationProps STAR_ACTION =
      MutationProps._(2, _omitEnumNames ? '' : 'STAR_ACTION');
  static const MutationProps CONTACT_ACTION =
      MutationProps._(3, _omitEnumNames ? '' : 'CONTACT_ACTION');
  static const MutationProps MUTE_ACTION =
      MutationProps._(4, _omitEnumNames ? '' : 'MUTE_ACTION');
  static const MutationProps PIN_ACTION =
      MutationProps._(5, _omitEnumNames ? '' : 'PIN_ACTION');
  static const MutationProps SECURITY_NOTIFICATION_SETTING =
      MutationProps._(6, _omitEnumNames ? '' : 'SECURITY_NOTIFICATION_SETTING');
  static const MutationProps PUSH_NAME_SETTING =
      MutationProps._(7, _omitEnumNames ? '' : 'PUSH_NAME_SETTING');
  static const MutationProps QUICK_REPLY_ACTION =
      MutationProps._(8, _omitEnumNames ? '' : 'QUICK_REPLY_ACTION');
  static const MutationProps RECENT_EMOJI_WEIGHTS_ACTION =
      MutationProps._(11, _omitEnumNames ? '' : 'RECENT_EMOJI_WEIGHTS_ACTION');
  static const MutationProps LABEL_MESSAGE_ACTION =
      MutationProps._(13, _omitEnumNames ? '' : 'LABEL_MESSAGE_ACTION');
  static const MutationProps LABEL_EDIT_ACTION =
      MutationProps._(14, _omitEnumNames ? '' : 'LABEL_EDIT_ACTION');
  static const MutationProps LABEL_ASSOCIATION_ACTION =
      MutationProps._(15, _omitEnumNames ? '' : 'LABEL_ASSOCIATION_ACTION');
  static const MutationProps LOCALE_SETTING =
      MutationProps._(16, _omitEnumNames ? '' : 'LOCALE_SETTING');
  static const MutationProps ARCHIVE_CHAT_ACTION =
      MutationProps._(17, _omitEnumNames ? '' : 'ARCHIVE_CHAT_ACTION');
  static const MutationProps DELETE_MESSAGE_FOR_ME_ACTION =
      MutationProps._(18, _omitEnumNames ? '' : 'DELETE_MESSAGE_FOR_ME_ACTION');
  static const MutationProps KEY_EXPIRATION =
      MutationProps._(19, _omitEnumNames ? '' : 'KEY_EXPIRATION');
  static const MutationProps MARK_CHAT_AS_READ_ACTION =
      MutationProps._(20, _omitEnumNames ? '' : 'MARK_CHAT_AS_READ_ACTION');
  static const MutationProps CLEAR_CHAT_ACTION =
      MutationProps._(21, _omitEnumNames ? '' : 'CLEAR_CHAT_ACTION');
  static const MutationProps DELETE_CHAT_ACTION =
      MutationProps._(22, _omitEnumNames ? '' : 'DELETE_CHAT_ACTION');
  static const MutationProps UNARCHIVE_CHATS_SETTING =
      MutationProps._(23, _omitEnumNames ? '' : 'UNARCHIVE_CHATS_SETTING');
  static const MutationProps PRIMARY_FEATURE =
      MutationProps._(24, _omitEnumNames ? '' : 'PRIMARY_FEATURE');
  static const MutationProps ANDROID_UNSUPPORTED_ACTIONS =
      MutationProps._(26, _omitEnumNames ? '' : 'ANDROID_UNSUPPORTED_ACTIONS');
  static const MutationProps AGENT_ACTION =
      MutationProps._(27, _omitEnumNames ? '' : 'AGENT_ACTION');
  static const MutationProps SUBSCRIPTION_ACTION =
      MutationProps._(28, _omitEnumNames ? '' : 'SUBSCRIPTION_ACTION');
  static const MutationProps USER_STATUS_MUTE_ACTION =
      MutationProps._(29, _omitEnumNames ? '' : 'USER_STATUS_MUTE_ACTION');
  static const MutationProps TIME_FORMAT_ACTION =
      MutationProps._(30, _omitEnumNames ? '' : 'TIME_FORMAT_ACTION');
  static const MutationProps NUX_ACTION =
      MutationProps._(31, _omitEnumNames ? '' : 'NUX_ACTION');
  static const MutationProps PRIMARY_VERSION_ACTION =
      MutationProps._(32, _omitEnumNames ? '' : 'PRIMARY_VERSION_ACTION');
  static const MutationProps STICKER_ACTION =
      MutationProps._(33, _omitEnumNames ? '' : 'STICKER_ACTION');
  static const MutationProps REMOVE_RECENT_STICKER_ACTION =
      MutationProps._(34, _omitEnumNames ? '' : 'REMOVE_RECENT_STICKER_ACTION');
  static const MutationProps CHAT_ASSIGNMENT =
      MutationProps._(35, _omitEnumNames ? '' : 'CHAT_ASSIGNMENT');
  static const MutationProps CHAT_ASSIGNMENT_OPENED_STATUS = MutationProps._(
      36, _omitEnumNames ? '' : 'CHAT_ASSIGNMENT_OPENED_STATUS');
  static const MutationProps PN_FOR_LID_CHAT_ACTION =
      MutationProps._(37, _omitEnumNames ? '' : 'PN_FOR_LID_CHAT_ACTION');
  static const MutationProps MARKETING_MESSAGE_ACTION =
      MutationProps._(38, _omitEnumNames ? '' : 'MARKETING_MESSAGE_ACTION');
  static const MutationProps MARKETING_MESSAGE_BROADCAST_ACTION =
      MutationProps._(
          39, _omitEnumNames ? '' : 'MARKETING_MESSAGE_BROADCAST_ACTION');
  static const MutationProps EXTERNAL_WEB_BETA_ACTION =
      MutationProps._(40, _omitEnumNames ? '' : 'EXTERNAL_WEB_BETA_ACTION');
  static const MutationProps PRIVACY_SETTING_RELAY_ALL_CALLS = MutationProps._(
      41, _omitEnumNames ? '' : 'PRIVACY_SETTING_RELAY_ALL_CALLS');
  static const MutationProps CALL_LOG_ACTION =
      MutationProps._(42, _omitEnumNames ? '' : 'CALL_LOG_ACTION');
  static const MutationProps UGC_BOT =
      MutationProps._(43, _omitEnumNames ? '' : 'UGC_BOT');
  static const MutationProps STATUS_PRIVACY =
      MutationProps._(44, _omitEnumNames ? '' : 'STATUS_PRIVACY');
  static const MutationProps BOT_WELCOME_REQUEST_ACTION =
      MutationProps._(45, _omitEnumNames ? '' : 'BOT_WELCOME_REQUEST_ACTION');
  static const MutationProps DELETE_INDIVIDUAL_CALL_LOG =
      MutationProps._(46, _omitEnumNames ? '' : 'DELETE_INDIVIDUAL_CALL_LOG');
  static const MutationProps LABEL_REORDERING_ACTION =
      MutationProps._(47, _omitEnumNames ? '' : 'LABEL_REORDERING_ACTION');
  static const MutationProps PAYMENT_INFO_ACTION =
      MutationProps._(48, _omitEnumNames ? '' : 'PAYMENT_INFO_ACTION');
  static const MutationProps CUSTOM_PAYMENT_METHODS_ACTION = MutationProps._(
      49, _omitEnumNames ? '' : 'CUSTOM_PAYMENT_METHODS_ACTION');
  static const MutationProps LOCK_CHAT_ACTION =
      MutationProps._(50, _omitEnumNames ? '' : 'LOCK_CHAT_ACTION');
  static const MutationProps CHAT_LOCK_SETTINGS =
      MutationProps._(51, _omitEnumNames ? '' : 'CHAT_LOCK_SETTINGS');
  static const MutationProps WAMO_USER_IDENTIFIER_ACTION =
      MutationProps._(52, _omitEnumNames ? '' : 'WAMO_USER_IDENTIFIER_ACTION');
  static const MutationProps PRIVACY_SETTING_DISABLE_LINK_PREVIEWS_ACTION =
      MutationProps._(53,
          _omitEnumNames ? '' : 'PRIVACY_SETTING_DISABLE_LINK_PREVIEWS_ACTION');
  static const MutationProps DEVICE_CAPABILITIES =
      MutationProps._(54, _omitEnumNames ? '' : 'DEVICE_CAPABILITIES');
  static const MutationProps NOTE_EDIT_ACTION =
      MutationProps._(55, _omitEnumNames ? '' : 'NOTE_EDIT_ACTION');
  static const MutationProps FAVORITES_ACTION =
      MutationProps._(56, _omitEnumNames ? '' : 'FAVORITES_ACTION');
  static const MutationProps MERCHANT_PAYMENT_PARTNER_ACTION = MutationProps._(
      57, _omitEnumNames ? '' : 'MERCHANT_PAYMENT_PARTNER_ACTION');
  static const MutationProps WAFFLE_ACCOUNT_LINK_STATE_ACTION = MutationProps._(
      58, _omitEnumNames ? '' : 'WAFFLE_ACCOUNT_LINK_STATE_ACTION');
  static const MutationProps USERNAME_CHAT_START_MODE =
      MutationProps._(59, _omitEnumNames ? '' : 'USERNAME_CHAT_START_MODE');
  static const MutationProps NOTIFICATION_ACTIVITY_SETTING_ACTION =
      MutationProps._(
          60, _omitEnumNames ? '' : 'NOTIFICATION_ACTIVITY_SETTING_ACTION');
  static const MutationProps LID_CONTACT_ACTION =
      MutationProps._(61, _omitEnumNames ? '' : 'LID_CONTACT_ACTION');
  static const MutationProps CTWA_PER_CUSTOMER_DATA_SHARING_ACTION =
      MutationProps._(
          62, _omitEnumNames ? '' : 'CTWA_PER_CUSTOMER_DATA_SHARING_ACTION');
  static const MutationProps PAYMENT_TOS_ACTION =
      MutationProps._(63, _omitEnumNames ? '' : 'PAYMENT_TOS_ACTION');
  static const MutationProps
      PRIVACY_SETTING_CHANNELS_PERSONALISED_RECOMMENDATION_ACTION =
      MutationProps._(
          64,
          _omitEnumNames
              ? ''
              : 'PRIVACY_SETTING_CHANNELS_PERSONALISED_RECOMMENDATION_ACTION');
  static const MutationProps BUSINESS_BROADCAST_ASSOCIATION_ACTION =
      MutationProps._(
          65, _omitEnumNames ? '' : 'BUSINESS_BROADCAST_ASSOCIATION_ACTION');
  static const MutationProps DETECTED_OUTCOMES_STATUS_ACTION = MutationProps._(
      66, _omitEnumNames ? '' : 'DETECTED_OUTCOMES_STATUS_ACTION');
  static const MutationProps MAIBA_AI_FEATURES_CONTROL_ACTION = MutationProps._(
      68, _omitEnumNames ? '' : 'MAIBA_AI_FEATURES_CONTROL_ACTION');
  static const MutationProps BUSINESS_BROADCAST_LIST_ACTION = MutationProps._(
      69, _omitEnumNames ? '' : 'BUSINESS_BROADCAST_LIST_ACTION');
  static const MutationProps MUSIC_USER_ID_ACTION =
      MutationProps._(70, _omitEnumNames ? '' : 'MUSIC_USER_ID_ACTION');
  static const MutationProps
      STATUS_POST_OPT_IN_NOTIFICATION_PREFERENCES_ACTION = MutationProps._(
          71,
          _omitEnumNames
              ? ''
              : 'STATUS_POST_OPT_IN_NOTIFICATION_PREFERENCES_ACTION');
  static const MutationProps AVATAR_UPDATED_ACTION =
      MutationProps._(72, _omitEnumNames ? '' : 'AVATAR_UPDATED_ACTION');
  static const MutationProps GALAXY_FLOW_ACTION =
      MutationProps._(73, _omitEnumNames ? '' : 'GALAXY_FLOW_ACTION');
  static const MutationProps PRIVATE_PROCESSING_SETTING_ACTION =
      MutationProps._(
          74, _omitEnumNames ? '' : 'PRIVATE_PROCESSING_SETTING_ACTION');
  static const MutationProps NEWSLETTER_SAVED_INTERESTS_ACTION =
      MutationProps._(
          75, _omitEnumNames ? '' : 'NEWSLETTER_SAVED_INTERESTS_ACTION');
  static const MutationProps AI_THREAD_RENAME_ACTION =
      MutationProps._(76, _omitEnumNames ? '' : 'AI_THREAD_RENAME_ACTION');
  static const MutationProps INTERACTIVE_MESSAGE_ACTION =
      MutationProps._(77, _omitEnumNames ? '' : 'INTERACTIVE_MESSAGE_ACTION');
  static const MutationProps SETTINGS_SYNC_ACTION =
      MutationProps._(78, _omitEnumNames ? '' : 'SETTINGS_SYNC_ACTION');
  static const MutationProps OUT_CONTACT_ACTION =
      MutationProps._(79, _omitEnumNames ? '' : 'OUT_CONTACT_ACTION');
  static const MutationProps NCT_SALT_SYNC_ACTION =
      MutationProps._(80, _omitEnumNames ? '' : 'NCT_SALT_SYNC_ACTION');
  static const MutationProps BUSINESS_BROADCAST_CAMPAIGN_ACTION =
      MutationProps._(
          81, _omitEnumNames ? '' : 'BUSINESS_BROADCAST_CAMPAIGN_ACTION');
  static const MutationProps BUSINESS_BROADCAST_INSIGHTS_ACTION =
      MutationProps._(
          82, _omitEnumNames ? '' : 'BUSINESS_BROADCAST_INSIGHTS_ACTION');
  static const MutationProps CUSTOMER_DATA_ACTION =
      MutationProps._(83, _omitEnumNames ? '' : 'CUSTOMER_DATA_ACTION');
  static const MutationProps SUBSCRIPTIONS_SYNC_V2_ACTION =
      MutationProps._(84, _omitEnumNames ? '' : 'SUBSCRIPTIONS_SYNC_V2_ACTION');
  static const MutationProps THREAD_PIN_ACTION =
      MutationProps._(85, _omitEnumNames ? '' : 'THREAD_PIN_ACTION');
  static const MutationProps AUTO_ORGANIZE_BUSINESS_CHAT_SETTING =
      MutationProps._(
          86, _omitEnumNames ? '' : 'AUTO_ORGANIZE_BUSINESS_CHAT_SETTING');
  static const MutationProps BIZ_AI_SETTINGS_NUDGE_ACTION =
      MutationProps._(87, _omitEnumNames ? '' : 'BIZ_AI_SETTINGS_NUDGE_ACTION');
  static const MutationProps COEX_V2_VERSION_ACTION =
      MutationProps._(88, _omitEnumNames ? '' : 'COEX_V2_VERSION_ACTION');
  static const MutationProps WASA_ROOT_SECRET_ACTION =
      MutationProps._(89, _omitEnumNames ? '' : 'WASA_ROOT_SECRET_ACTION');
  static const MutationProps BUBBLE_LOCK_MESSAGE_ACTION =
      MutationProps._(90, _omitEnumNames ? '' : 'BUBBLE_LOCK_MESSAGE_ACTION');
  static const MutationProps LABEL_SUBLIST_ACTION =
      MutationProps._(91, _omitEnumNames ? '' : 'LABEL_SUBLIST_ACTION');
  static const MutationProps DEVICE_CAPABILITIES_V2 =
      MutationProps._(92, _omitEnumNames ? '' : 'DEVICE_CAPABILITIES_V2');
  static const MutationProps CTWA_MESSAGE_RECEIVED_ACTION =
      MutationProps._(93, _omitEnumNames ? '' : 'CTWA_MESSAGE_RECEIVED_ACTION');
  static const MutationProps SHARED_DEVICE_ALLOWLIST_ACTION = MutationProps._(
      94, _omitEnumNames ? '' : 'SHARED_DEVICE_ALLOWLIST_ACTION');
  static const MutationProps CONTACT_MANAGER_METADATA_ACTION = MutationProps._(
      95, _omitEnumNames ? '' : 'CONTACT_MANAGER_METADATA_ACTION');
  static const MutationProps BUSINESS_FOLDER_ACTIVATION_ACTION =
      MutationProps._(
          96, _omitEnumNames ? '' : 'BUSINESS_FOLDER_ACTIVATION_ACTION');
  static const MutationProps GROUP_HISTORY_TOGGLE_ACTION =
      MutationProps._(97, _omitEnumNames ? '' : 'GROUP_HISTORY_TOGGLE_ACTION');
  static const MutationProps BB_PRO_PENDING_CUSTOMER_BASE_ACTION =
      MutationProps._(
          98, _omitEnumNames ? '' : 'BB_PRO_PENDING_CUSTOMER_BASE_ACTION');
  static const MutationProps COMMUNITY_NESTING_STATE_ACTION = MutationProps._(
      99, _omitEnumNames ? '' : 'COMMUNITY_NESTING_STATE_ACTION');
  static const MutationProps SHARED_DEVICE_SECRET_ACTION =
      MutationProps._(100, _omitEnumNames ? '' : 'SHARED_DEVICE_SECRET_ACTION');
  static const MutationProps HATCH_CVM_SECRET_ACTION =
      MutationProps._(101, _omitEnumNames ? '' : 'HATCH_CVM_SECRET_ACTION');
  static const MutationProps BUSINESS_FOLDER_CHAT_PREFERENCE_ACTION =
      MutationProps._(
          102, _omitEnumNames ? '' : 'BUSINESS_FOLDER_CHAT_PREFERENCE_ACTION');
  static const MutationProps TEE_CLUSTER_ASSIGNMENT_ACTION = MutationProps._(
      103, _omitEnumNames ? '' : 'TEE_CLUSTER_ASSIGNMENT_ACTION');
  static const MutationProps CHANNELS_FOLDER_CHAT_PREFERENCE_ACTION =
      MutationProps._(
          104, _omitEnumNames ? '' : 'CHANNELS_FOLDER_CHAT_PREFERENCE_ACTION');
  static const MutationProps LABEL_SCHEDULE_ACTION =
      MutationProps._(105, _omitEnumNames ? '' : 'LABEL_SCHEDULE_ACTION');
  static const MutationProps SHARE_OWN_PN =
      MutationProps._(10001, _omitEnumNames ? '' : 'SHARE_OWN_PN');
  static const MutationProps BUSINESS_BROADCAST_ACTION =
      MutationProps._(10002, _omitEnumNames ? '' : 'BUSINESS_BROADCAST_ACTION');
  static const MutationProps AI_THREAD_DELETE_ACTION =
      MutationProps._(10003, _omitEnumNames ? '' : 'AI_THREAD_DELETE_ACTION');

  static const $core.List<MutationProps> values = <MutationProps>[
    STAR_ACTION,
    CONTACT_ACTION,
    MUTE_ACTION,
    PIN_ACTION,
    SECURITY_NOTIFICATION_SETTING,
    PUSH_NAME_SETTING,
    QUICK_REPLY_ACTION,
    RECENT_EMOJI_WEIGHTS_ACTION,
    LABEL_MESSAGE_ACTION,
    LABEL_EDIT_ACTION,
    LABEL_ASSOCIATION_ACTION,
    LOCALE_SETTING,
    ARCHIVE_CHAT_ACTION,
    DELETE_MESSAGE_FOR_ME_ACTION,
    KEY_EXPIRATION,
    MARK_CHAT_AS_READ_ACTION,
    CLEAR_CHAT_ACTION,
    DELETE_CHAT_ACTION,
    UNARCHIVE_CHATS_SETTING,
    PRIMARY_FEATURE,
    ANDROID_UNSUPPORTED_ACTIONS,
    AGENT_ACTION,
    SUBSCRIPTION_ACTION,
    USER_STATUS_MUTE_ACTION,
    TIME_FORMAT_ACTION,
    NUX_ACTION,
    PRIMARY_VERSION_ACTION,
    STICKER_ACTION,
    REMOVE_RECENT_STICKER_ACTION,
    CHAT_ASSIGNMENT,
    CHAT_ASSIGNMENT_OPENED_STATUS,
    PN_FOR_LID_CHAT_ACTION,
    MARKETING_MESSAGE_ACTION,
    MARKETING_MESSAGE_BROADCAST_ACTION,
    EXTERNAL_WEB_BETA_ACTION,
    PRIVACY_SETTING_RELAY_ALL_CALLS,
    CALL_LOG_ACTION,
    UGC_BOT,
    STATUS_PRIVACY,
    BOT_WELCOME_REQUEST_ACTION,
    DELETE_INDIVIDUAL_CALL_LOG,
    LABEL_REORDERING_ACTION,
    PAYMENT_INFO_ACTION,
    CUSTOM_PAYMENT_METHODS_ACTION,
    LOCK_CHAT_ACTION,
    CHAT_LOCK_SETTINGS,
    WAMO_USER_IDENTIFIER_ACTION,
    PRIVACY_SETTING_DISABLE_LINK_PREVIEWS_ACTION,
    DEVICE_CAPABILITIES,
    NOTE_EDIT_ACTION,
    FAVORITES_ACTION,
    MERCHANT_PAYMENT_PARTNER_ACTION,
    WAFFLE_ACCOUNT_LINK_STATE_ACTION,
    USERNAME_CHAT_START_MODE,
    NOTIFICATION_ACTIVITY_SETTING_ACTION,
    LID_CONTACT_ACTION,
    CTWA_PER_CUSTOMER_DATA_SHARING_ACTION,
    PAYMENT_TOS_ACTION,
    PRIVACY_SETTING_CHANNELS_PERSONALISED_RECOMMENDATION_ACTION,
    BUSINESS_BROADCAST_ASSOCIATION_ACTION,
    DETECTED_OUTCOMES_STATUS_ACTION,
    MAIBA_AI_FEATURES_CONTROL_ACTION,
    BUSINESS_BROADCAST_LIST_ACTION,
    MUSIC_USER_ID_ACTION,
    STATUS_POST_OPT_IN_NOTIFICATION_PREFERENCES_ACTION,
    AVATAR_UPDATED_ACTION,
    GALAXY_FLOW_ACTION,
    PRIVATE_PROCESSING_SETTING_ACTION,
    NEWSLETTER_SAVED_INTERESTS_ACTION,
    AI_THREAD_RENAME_ACTION,
    INTERACTIVE_MESSAGE_ACTION,
    SETTINGS_SYNC_ACTION,
    OUT_CONTACT_ACTION,
    NCT_SALT_SYNC_ACTION,
    BUSINESS_BROADCAST_CAMPAIGN_ACTION,
    BUSINESS_BROADCAST_INSIGHTS_ACTION,
    CUSTOMER_DATA_ACTION,
    SUBSCRIPTIONS_SYNC_V2_ACTION,
    THREAD_PIN_ACTION,
    AUTO_ORGANIZE_BUSINESS_CHAT_SETTING,
    BIZ_AI_SETTINGS_NUDGE_ACTION,
    COEX_V2_VERSION_ACTION,
    WASA_ROOT_SECRET_ACTION,
    BUBBLE_LOCK_MESSAGE_ACTION,
    LABEL_SUBLIST_ACTION,
    DEVICE_CAPABILITIES_V2,
    CTWA_MESSAGE_RECEIVED_ACTION,
    SHARED_DEVICE_ALLOWLIST_ACTION,
    CONTACT_MANAGER_METADATA_ACTION,
    BUSINESS_FOLDER_ACTIVATION_ACTION,
    GROUP_HISTORY_TOGGLE_ACTION,
    BB_PRO_PENDING_CUSTOMER_BASE_ACTION,
    COMMUNITY_NESTING_STATE_ACTION,
    SHARED_DEVICE_SECRET_ACTION,
    HATCH_CVM_SECRET_ACTION,
    BUSINESS_FOLDER_CHAT_PREFERENCE_ACTION,
    TEE_CLUSTER_ASSIGNMENT_ACTION,
    CHANNELS_FOLDER_CHAT_PREFERENCE_ACTION,
    LABEL_SCHEDULE_ACTION,
    SHARE_OWN_PN,
    BUSINESS_BROADCAST_ACTION,
    AI_THREAD_DELETE_ACTION,
  ];

  static final $core.Map<$core.int, MutationProps> _byValue =
      $pb.ProtobufEnum.initByValue(values);
  static MutationProps? valueOf($core.int value) => _byValue[value];

  const MutationProps._(super.value, super.name);
}

class BusinessBroadcastCampaignBBProStatus extends $pb.ProtobufEnum {
  static const BusinessBroadcastCampaignBBProStatus BB_PRO_ACTIVE =
      BusinessBroadcastCampaignBBProStatus._(
          1, _omitEnumNames ? '' : 'BB_PRO_ACTIVE');
  static const BusinessBroadcastCampaignBBProStatus BB_PRO_COMPLETED =
      BusinessBroadcastCampaignBBProStatus._(
          2, _omitEnumNames ? '' : 'BB_PRO_COMPLETED');
  static const BusinessBroadcastCampaignBBProStatus BB_PRO_IN_DRAFT =
      BusinessBroadcastCampaignBBProStatus._(
          3, _omitEnumNames ? '' : 'BB_PRO_IN_DRAFT');
  static const BusinessBroadcastCampaignBBProStatus BB_PRO_IN_REVIEW =
      BusinessBroadcastCampaignBBProStatus._(
          4, _omitEnumNames ? '' : 'BB_PRO_IN_REVIEW');
  static const BusinessBroadcastCampaignBBProStatus BB_PRO_NOT_SENDING =
      BusinessBroadcastCampaignBBProStatus._(
          5, _omitEnumNames ? '' : 'BB_PRO_NOT_SENDING');
  static const BusinessBroadcastCampaignBBProStatus BB_PRO_OFF =
      BusinessBroadcastCampaignBBProStatus._(
          6, _omitEnumNames ? '' : 'BB_PRO_OFF');
  static const BusinessBroadcastCampaignBBProStatus BB_PRO_REJECTED =
      BusinessBroadcastCampaignBBProStatus._(
          7, _omitEnumNames ? '' : 'BB_PRO_REJECTED');
  static const BusinessBroadcastCampaignBBProStatus BB_PRO_SCHEDULED =
      BusinessBroadcastCampaignBBProStatus._(
          8, _omitEnumNames ? '' : 'BB_PRO_SCHEDULED');
  static const BusinessBroadcastCampaignBBProStatus BB_PRO_SENDING_LIMITED =
      BusinessBroadcastCampaignBBProStatus._(
          9, _omitEnumNames ? '' : 'BB_PRO_SENDING_LIMITED');
  static const BusinessBroadcastCampaignBBProStatus BB_PRO_PROCESSING =
      BusinessBroadcastCampaignBBProStatus._(
          10, _omitEnumNames ? '' : 'BB_PRO_PROCESSING');

  static const $core.List<BusinessBroadcastCampaignBBProStatus> values =
      <BusinessBroadcastCampaignBBProStatus>[
    BB_PRO_ACTIVE,
    BB_PRO_COMPLETED,
    BB_PRO_IN_DRAFT,
    BB_PRO_IN_REVIEW,
    BB_PRO_NOT_SENDING,
    BB_PRO_OFF,
    BB_PRO_REJECTED,
    BB_PRO_SCHEDULED,
    BB_PRO_SENDING_LIMITED,
    BB_PRO_PROCESSING,
  ];

  static final $core.List<BusinessBroadcastCampaignBBProStatus?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 10);
  static BusinessBroadcastCampaignBBProStatus? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const BusinessBroadcastCampaignBBProStatus._(super.value, super.name);
}

class BusinessBroadcastCampaignStatus extends $pb.ProtobufEnum {
  static const BusinessBroadcastCampaignStatus DRAFT =
      BusinessBroadcastCampaignStatus._(1, _omitEnumNames ? '' : 'DRAFT');
  static const BusinessBroadcastCampaignStatus SCHEDULED =
      BusinessBroadcastCampaignStatus._(2, _omitEnumNames ? '' : 'SCHEDULED');
  static const BusinessBroadcastCampaignStatus PROCESSING =
      BusinessBroadcastCampaignStatus._(3, _omitEnumNames ? '' : 'PROCESSING');
  static const BusinessBroadcastCampaignStatus FAILED =
      BusinessBroadcastCampaignStatus._(4, _omitEnumNames ? '' : 'FAILED');
  static const BusinessBroadcastCampaignStatus SENT =
      BusinessBroadcastCampaignStatus._(5, _omitEnumNames ? '' : 'SENT');

  static const $core.List<BusinessBroadcastCampaignStatus> values =
      <BusinessBroadcastCampaignStatus>[
    DRAFT,
    SCHEDULED,
    PROCESSING,
    FAILED,
    SENT,
  ];

  static final $core.List<BusinessBroadcastCampaignStatus?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 5);
  static BusinessBroadcastCampaignStatus? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const BusinessBroadcastCampaignStatus._(super.value, super.name);
}

class CallLogRecord_CallType extends $pb.ProtobufEnum {
  static const CallLogRecord_CallType REGULAR =
      CallLogRecord_CallType._(0, _omitEnumNames ? '' : 'REGULAR');
  static const CallLogRecord_CallType SCHEDULED_CALL =
      CallLogRecord_CallType._(1, _omitEnumNames ? '' : 'SCHEDULED_CALL');
  static const CallLogRecord_CallType VOICE_CHAT =
      CallLogRecord_CallType._(2, _omitEnumNames ? '' : 'VOICE_CHAT');

  static const $core.List<CallLogRecord_CallType> values =
      <CallLogRecord_CallType>[
    REGULAR,
    SCHEDULED_CALL,
    VOICE_CHAT,
  ];

  static final $core.List<CallLogRecord_CallType?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 2);
  static CallLogRecord_CallType? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const CallLogRecord_CallType._(super.value, super.name);
}

class CallLogRecord_SilenceReason extends $pb.ProtobufEnum {
  static const CallLogRecord_SilenceReason NONE =
      CallLogRecord_SilenceReason._(0, _omitEnumNames ? '' : 'NONE');
  static const CallLogRecord_SilenceReason SCHEDULED =
      CallLogRecord_SilenceReason._(1, _omitEnumNames ? '' : 'SCHEDULED');
  static const CallLogRecord_SilenceReason PRIVACY =
      CallLogRecord_SilenceReason._(2, _omitEnumNames ? '' : 'PRIVACY');
  static const CallLogRecord_SilenceReason LIGHTWEIGHT =
      CallLogRecord_SilenceReason._(3, _omitEnumNames ? '' : 'LIGHTWEIGHT');

  static const $core.List<CallLogRecord_SilenceReason> values =
      <CallLogRecord_SilenceReason>[
    NONE,
    SCHEDULED,
    PRIVACY,
    LIGHTWEIGHT,
  ];

  static final $core.List<CallLogRecord_SilenceReason?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 3);
  static CallLogRecord_SilenceReason? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const CallLogRecord_SilenceReason._(super.value, super.name);
}

class CallLogRecord_CallResult extends $pb.ProtobufEnum {
  static const CallLogRecord_CallResult CONNECTED =
      CallLogRecord_CallResult._(0, _omitEnumNames ? '' : 'CONNECTED');
  static const CallLogRecord_CallResult REJECTED =
      CallLogRecord_CallResult._(1, _omitEnumNames ? '' : 'REJECTED');
  static const CallLogRecord_CallResult CANCELLED =
      CallLogRecord_CallResult._(2, _omitEnumNames ? '' : 'CANCELLED');
  static const CallLogRecord_CallResult ACCEPTEDELSEWHERE =
      CallLogRecord_CallResult._(3, _omitEnumNames ? '' : 'ACCEPTEDELSEWHERE');
  static const CallLogRecord_CallResult MISSED =
      CallLogRecord_CallResult._(4, _omitEnumNames ? '' : 'MISSED');
  static const CallLogRecord_CallResult INVALID =
      CallLogRecord_CallResult._(5, _omitEnumNames ? '' : 'INVALID');
  static const CallLogRecord_CallResult UNAVAILABLE =
      CallLogRecord_CallResult._(6, _omitEnumNames ? '' : 'UNAVAILABLE');
  static const CallLogRecord_CallResult UPCOMING =
      CallLogRecord_CallResult._(7, _omitEnumNames ? '' : 'UPCOMING');
  static const CallLogRecord_CallResult FAILED =
      CallLogRecord_CallResult._(8, _omitEnumNames ? '' : 'FAILED');
  static const CallLogRecord_CallResult ABANDONED =
      CallLogRecord_CallResult._(9, _omitEnumNames ? '' : 'ABANDONED');
  static const CallLogRecord_CallResult ONGOING =
      CallLogRecord_CallResult._(10, _omitEnumNames ? '' : 'ONGOING');

  static const $core.List<CallLogRecord_CallResult> values =
      <CallLogRecord_CallResult>[
    CONNECTED,
    REJECTED,
    CANCELLED,
    ACCEPTEDELSEWHERE,
    MISSED,
    INVALID,
    UNAVAILABLE,
    UPCOMING,
    FAILED,
    ABANDONED,
    ONGOING,
  ];

  static final $core.List<CallLogRecord_CallResult?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 10);
  static CallLogRecord_CallResult? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const CallLogRecord_CallResult._(super.value, super.name);
}

class CommunityNestingStateAction_NestingState extends $pb.ProtobufEnum {
  static const CommunityNestingStateAction_NestingState PLATFORM_DEFAULT =
      CommunityNestingStateAction_NestingState._(
          0, _omitEnumNames ? '' : 'PLATFORM_DEFAULT');
  static const CommunityNestingStateAction_NestingState NESTED =
      CommunityNestingStateAction_NestingState._(
          1, _omitEnumNames ? '' : 'NESTED');
  static const CommunityNestingStateAction_NestingState UNNESTED =
      CommunityNestingStateAction_NestingState._(
          2, _omitEnumNames ? '' : 'UNNESTED');

  static const $core.List<CommunityNestingStateAction_NestingState> values =
      <CommunityNestingStateAction_NestingState>[
    PLATFORM_DEFAULT,
    NESTED,
    UNNESTED,
  ];

  static final $core.List<CommunityNestingStateAction_NestingState?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 2);
  static CommunityNestingStateAction_NestingState? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const CommunityNestingStateAction_NestingState._(super.value, super.name);
}

class ChannelsFolderChatPreferenceAction_ChannelsFolderChatPreference
    extends $pb.ProtobufEnum {
  static const ChannelsFolderChatPreferenceAction_ChannelsFolderChatPreference
      CHANNELS_FOLDER_CHAT_PREFERENCE_UNKNOWN =
      ChannelsFolderChatPreferenceAction_ChannelsFolderChatPreference._(
          0, _omitEnumNames ? '' : 'CHANNELS_FOLDER_CHAT_PREFERENCE_UNKNOWN');
  static const ChannelsFolderChatPreferenceAction_ChannelsFolderChatPreference
      CHANNELS_FOLDER_CHAT_PREFERENCE_FOLDER_ONLY =
      ChannelsFolderChatPreferenceAction_ChannelsFolderChatPreference._(1,
          _omitEnumNames ? '' : 'CHANNELS_FOLDER_CHAT_PREFERENCE_FOLDER_ONLY');
  static const ChannelsFolderChatPreferenceAction_ChannelsFolderChatPreference
      CHANNELS_FOLDER_CHAT_PREFERENCE_ALL_CHATS =
      ChannelsFolderChatPreferenceAction_ChannelsFolderChatPreference._(
          2, _omitEnumNames ? '' : 'CHANNELS_FOLDER_CHAT_PREFERENCE_ALL_CHATS');

  static const $core
      .List<ChannelsFolderChatPreferenceAction_ChannelsFolderChatPreference>
      values =
      <ChannelsFolderChatPreferenceAction_ChannelsFolderChatPreference>[
    CHANNELS_FOLDER_CHAT_PREFERENCE_UNKNOWN,
    CHANNELS_FOLDER_CHAT_PREFERENCE_FOLDER_ONLY,
    CHANNELS_FOLDER_CHAT_PREFERENCE_ALL_CHATS,
  ];

  static final $core
      .List<ChannelsFolderChatPreferenceAction_ChannelsFolderChatPreference?>
      _byValue = $pb.ProtobufEnum.$_initByValueList(values, 2);
  static ChannelsFolderChatPreferenceAction_ChannelsFolderChatPreference?
      valueOf($core.int value) =>
          value < 0 || value >= _byValue.length ? null : _byValue[value];

  const ChannelsFolderChatPreferenceAction_ChannelsFolderChatPreference._(
      super.value, super.name);
}

class BusinessFolderChatPreferenceAction_BusinessFolderChatPreference
    extends $pb.ProtobufEnum {
  static const BusinessFolderChatPreferenceAction_BusinessFolderChatPreference
      BUSINESS_FOLDER_CHAT_PREFERENCE_UNKNOWN =
      BusinessFolderChatPreferenceAction_BusinessFolderChatPreference._(
          0, _omitEnumNames ? '' : 'BUSINESS_FOLDER_CHAT_PREFERENCE_UNKNOWN');
  static const BusinessFolderChatPreferenceAction_BusinessFolderChatPreference
      BUSINESS_FOLDER_CHAT_PREFERENCE_NONE =
      BusinessFolderChatPreferenceAction_BusinessFolderChatPreference._(
          1, _omitEnumNames ? '' : 'BUSINESS_FOLDER_CHAT_PREFERENCE_NONE');
  static const BusinessFolderChatPreferenceAction_BusinessFolderChatPreference
      BUSINESS_FOLDER_CHAT_PREFERENCE_INBOX =
      BusinessFolderChatPreferenceAction_BusinessFolderChatPreference._(
          2, _omitEnumNames ? '' : 'BUSINESS_FOLDER_CHAT_PREFERENCE_INBOX');
  static const BusinessFolderChatPreferenceAction_BusinessFolderChatPreference
      BUSINESS_FOLDER_CHAT_PREFERENCE_BUSINESS =
      BusinessFolderChatPreferenceAction_BusinessFolderChatPreference._(
          3, _omitEnumNames ? '' : 'BUSINESS_FOLDER_CHAT_PREFERENCE_BUSINESS');

  static const $core
      .List<BusinessFolderChatPreferenceAction_BusinessFolderChatPreference>
      values =
      <BusinessFolderChatPreferenceAction_BusinessFolderChatPreference>[
    BUSINESS_FOLDER_CHAT_PREFERENCE_UNKNOWN,
    BUSINESS_FOLDER_CHAT_PREFERENCE_NONE,
    BUSINESS_FOLDER_CHAT_PREFERENCE_INBOX,
    BUSINESS_FOLDER_CHAT_PREFERENCE_BUSINESS,
  ];

  static final $core
      .List<BusinessFolderChatPreferenceAction_BusinessFolderChatPreference?>
      _byValue = $pb.ProtobufEnum.$_initByValueList(values, 3);
  static BusinessFolderChatPreferenceAction_BusinessFolderChatPreference?
      valueOf($core.int value) =>
          value < 0 || value >= _byValue.length ? null : _byValue[value];

  const BusinessFolderChatPreferenceAction_BusinessFolderChatPreference._(
      super.value, super.name);
}

class GroupHistoryToggleAction_GroupHistoryToggleMode extends $pb.ProtobufEnum {
  static const GroupHistoryToggleAction_GroupHistoryToggleMode
      GROUP_HISTORY_TOGGLE_MODE_UNKNOWN =
      GroupHistoryToggleAction_GroupHistoryToggleMode._(
          0, _omitEnumNames ? '' : 'GROUP_HISTORY_TOGGLE_MODE_UNKNOWN');
  static const GroupHistoryToggleAction_GroupHistoryToggleMode
      GROUP_HISTORY_TOGGLE_MODE_ON =
      GroupHistoryToggleAction_GroupHistoryToggleMode._(
          1, _omitEnumNames ? '' : 'GROUP_HISTORY_TOGGLE_MODE_ON');
  static const GroupHistoryToggleAction_GroupHistoryToggleMode
      GROUP_HISTORY_TOGGLE_MODE_OFF =
      GroupHistoryToggleAction_GroupHistoryToggleMode._(
          2, _omitEnumNames ? '' : 'GROUP_HISTORY_TOGGLE_MODE_OFF');

  static const $core.List<GroupHistoryToggleAction_GroupHistoryToggleMode>
      values = <GroupHistoryToggleAction_GroupHistoryToggleMode>[
    GROUP_HISTORY_TOGGLE_MODE_UNKNOWN,
    GROUP_HISTORY_TOGGLE_MODE_ON,
    GROUP_HISTORY_TOGGLE_MODE_OFF,
  ];

  static final $core.List<GroupHistoryToggleAction_GroupHistoryToggleMode?>
      _byValue = $pb.ProtobufEnum.$_initByValueList(values, 2);
  static GroupHistoryToggleAction_GroupHistoryToggleMode? valueOf(
          $core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const GroupHistoryToggleAction_GroupHistoryToggleMode._(
      super.value, super.name);
}

class WASARootSecretAction_RootSecretEntry_Status extends $pb.ProtobufEnum {
  static const WASARootSecretAction_RootSecretEntry_Status INACTIVE =
      WASARootSecretAction_RootSecretEntry_Status._(
          0, _omitEnumNames ? '' : 'INACTIVE');
  static const WASARootSecretAction_RootSecretEntry_Status ACTIVE =
      WASARootSecretAction_RootSecretEntry_Status._(
          1, _omitEnumNames ? '' : 'ACTIVE');

  static const $core.List<WASARootSecretAction_RootSecretEntry_Status> values =
      <WASARootSecretAction_RootSecretEntry_Status>[
    INACTIVE,
    ACTIVE,
  ];

  static final $core.List<WASARootSecretAction_RootSecretEntry_Status?>
      _byValue = $pb.ProtobufEnum.$_initByValueList(values, 1);
  static WASARootSecretAction_RootSecretEntry_Status? valueOf(
          $core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const WASARootSecretAction_RootSecretEntry_Status._(super.value, super.name);
}

class SettingsSyncAction_MediaAutoDownloadQualitySetting
    extends $pb.ProtobufEnum {
  static const SettingsSyncAction_MediaAutoDownloadQualitySetting
      MEDIA_AUTO_DOWNLOAD_QUALITY_UNKNOWN =
      SettingsSyncAction_MediaAutoDownloadQualitySetting._(
          0, _omitEnumNames ? '' : 'MEDIA_AUTO_DOWNLOAD_QUALITY_UNKNOWN');
  static const SettingsSyncAction_MediaAutoDownloadQualitySetting
      MEDIA_AUTO_DOWNLOAD_QUALITY_STANDARD =
      SettingsSyncAction_MediaAutoDownloadQualitySetting._(
          1, _omitEnumNames ? '' : 'MEDIA_AUTO_DOWNLOAD_QUALITY_STANDARD');
  static const SettingsSyncAction_MediaAutoDownloadQualitySetting
      MEDIA_AUTO_DOWNLOAD_QUALITY_HD =
      SettingsSyncAction_MediaAutoDownloadQualitySetting._(
          2, _omitEnumNames ? '' : 'MEDIA_AUTO_DOWNLOAD_QUALITY_HD');
  static const SettingsSyncAction_MediaAutoDownloadQualitySetting
      MEDIA_AUTO_DOWNLOAD_QUALITY_AUTO =
      SettingsSyncAction_MediaAutoDownloadQualitySetting._(
          3, _omitEnumNames ? '' : 'MEDIA_AUTO_DOWNLOAD_QUALITY_AUTO');

  static const $core.List<SettingsSyncAction_MediaAutoDownloadQualitySetting>
      values = <SettingsSyncAction_MediaAutoDownloadQualitySetting>[
    MEDIA_AUTO_DOWNLOAD_QUALITY_UNKNOWN,
    MEDIA_AUTO_DOWNLOAD_QUALITY_STANDARD,
    MEDIA_AUTO_DOWNLOAD_QUALITY_HD,
    MEDIA_AUTO_DOWNLOAD_QUALITY_AUTO,
  ];

  static final $core.List<SettingsSyncAction_MediaAutoDownloadQualitySetting?>
      _byValue = $pb.ProtobufEnum.$_initByValueList(values, 3);
  static SettingsSyncAction_MediaAutoDownloadQualitySetting? valueOf(
          $core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const SettingsSyncAction_MediaAutoDownloadQualitySetting._(
      super.value, super.name);
}

class SettingsSyncAction_MediaQualitySetting extends $pb.ProtobufEnum {
  static const SettingsSyncAction_MediaQualitySetting MEDIA_QUALITY_UNKNOWN =
      SettingsSyncAction_MediaQualitySetting._(
          0, _omitEnumNames ? '' : 'MEDIA_QUALITY_UNKNOWN');
  static const SettingsSyncAction_MediaQualitySetting STANDARD =
      SettingsSyncAction_MediaQualitySetting._(
          1, _omitEnumNames ? '' : 'STANDARD');
  static const SettingsSyncAction_MediaQualitySetting HD =
      SettingsSyncAction_MediaQualitySetting._(2, _omitEnumNames ? '' : 'HD');

  static const $core.List<SettingsSyncAction_MediaQualitySetting> values =
      <SettingsSyncAction_MediaQualitySetting>[
    MEDIA_QUALITY_UNKNOWN,
    STANDARD,
    HD,
  ];

  static final $core.List<SettingsSyncAction_MediaQualitySetting?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 2);
  static SettingsSyncAction_MediaQualitySetting? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const SettingsSyncAction_MediaQualitySetting._(super.value, super.name);
}

class SettingsSyncAction_DisplayMode extends $pb.ProtobufEnum {
  static const SettingsSyncAction_DisplayMode DISPLAY_MODE_UNKNOWN =
      SettingsSyncAction_DisplayMode._(
          0, _omitEnumNames ? '' : 'DISPLAY_MODE_UNKNOWN');
  static const SettingsSyncAction_DisplayMode ALWAYS =
      SettingsSyncAction_DisplayMode._(1, _omitEnumNames ? '' : 'ALWAYS');
  static const SettingsSyncAction_DisplayMode NEVER =
      SettingsSyncAction_DisplayMode._(2, _omitEnumNames ? '' : 'NEVER');
  static const SettingsSyncAction_DisplayMode ONLY_WHEN_APP_IS_OPEN =
      SettingsSyncAction_DisplayMode._(
          3, _omitEnumNames ? '' : 'ONLY_WHEN_APP_IS_OPEN');

  static const $core.List<SettingsSyncAction_DisplayMode> values =
      <SettingsSyncAction_DisplayMode>[
    DISPLAY_MODE_UNKNOWN,
    ALWAYS,
    NEVER,
    ONLY_WHEN_APP_IS_OPEN,
  ];

  static final $core.List<SettingsSyncAction_DisplayMode?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 3);
  static SettingsSyncAction_DisplayMode? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const SettingsSyncAction_DisplayMode._(super.value, super.name);
}

class SettingsSyncAction_SettingKey extends $pb.ProtobufEnum {
  static const SettingsSyncAction_SettingKey SETTING_KEY_UNKNOWN =
      SettingsSyncAction_SettingKey._(
          0, _omitEnumNames ? '' : 'SETTING_KEY_UNKNOWN');
  static const SettingsSyncAction_SettingKey START_AT_LOGIN =
      SettingsSyncAction_SettingKey._(
          1, _omitEnumNames ? '' : 'START_AT_LOGIN');
  static const SettingsSyncAction_SettingKey MINIMIZE_TO_TRAY =
      SettingsSyncAction_SettingKey._(
          2, _omitEnumNames ? '' : 'MINIMIZE_TO_TRAY');
  static const SettingsSyncAction_SettingKey LANGUAGE =
      SettingsSyncAction_SettingKey._(3, _omitEnumNames ? '' : 'LANGUAGE');
  static const SettingsSyncAction_SettingKey REPLACE_TEXT_WITH_EMOJI =
      SettingsSyncAction_SettingKey._(
          4, _omitEnumNames ? '' : 'REPLACE_TEXT_WITH_EMOJI');
  static const SettingsSyncAction_SettingKey BANNER_NOTIFICATION_DISPLAY_MODE =
      SettingsSyncAction_SettingKey._(
          5, _omitEnumNames ? '' : 'BANNER_NOTIFICATION_DISPLAY_MODE');
  static const SettingsSyncAction_SettingKey UNREAD_COUNTER_BADGE_DISPLAY_MODE =
      SettingsSyncAction_SettingKey._(
          6, _omitEnumNames ? '' : 'UNREAD_COUNTER_BADGE_DISPLAY_MODE');
  static const SettingsSyncAction_SettingKey IS_MESSAGES_NOTIFICATION_ENABLED =
      SettingsSyncAction_SettingKey._(
          7, _omitEnumNames ? '' : 'IS_MESSAGES_NOTIFICATION_ENABLED');
  static const SettingsSyncAction_SettingKey IS_CALLS_NOTIFICATION_ENABLED =
      SettingsSyncAction_SettingKey._(
          8, _omitEnumNames ? '' : 'IS_CALLS_NOTIFICATION_ENABLED');
  static const SettingsSyncAction_SettingKey IS_REACTIONS_NOTIFICATION_ENABLED =
      SettingsSyncAction_SettingKey._(
          9, _omitEnumNames ? '' : 'IS_REACTIONS_NOTIFICATION_ENABLED');
  static const SettingsSyncAction_SettingKey
      IS_STATUS_REACTIONS_NOTIFICATION_ENABLED =
      SettingsSyncAction_SettingKey._(
          10, _omitEnumNames ? '' : 'IS_STATUS_REACTIONS_NOTIFICATION_ENABLED');
  static const SettingsSyncAction_SettingKey
      IS_TEXT_PREVIEW_FOR_NOTIFICATION_ENABLED =
      SettingsSyncAction_SettingKey._(
          11, _omitEnumNames ? '' : 'IS_TEXT_PREVIEW_FOR_NOTIFICATION_ENABLED');
  static const SettingsSyncAction_SettingKey DEFAULT_NOTIFICATION_TONE_ID =
      SettingsSyncAction_SettingKey._(
          12, _omitEnumNames ? '' : 'DEFAULT_NOTIFICATION_TONE_ID');
  static const SettingsSyncAction_SettingKey
      GROUP_DEFAULT_NOTIFICATION_TONE_ID = SettingsSyncAction_SettingKey._(
          13, _omitEnumNames ? '' : 'GROUP_DEFAULT_NOTIFICATION_TONE_ID');
  static const SettingsSyncAction_SettingKey APP_THEME =
      SettingsSyncAction_SettingKey._(14, _omitEnumNames ? '' : 'APP_THEME');
  static const SettingsSyncAction_SettingKey WALLPAPER_ID =
      SettingsSyncAction_SettingKey._(15, _omitEnumNames ? '' : 'WALLPAPER_ID');
  static const SettingsSyncAction_SettingKey IS_DOODLE_WALLPAPER_ENABLED =
      SettingsSyncAction_SettingKey._(
          16, _omitEnumNames ? '' : 'IS_DOODLE_WALLPAPER_ENABLED');
  static const SettingsSyncAction_SettingKey FONT_SIZE =
      SettingsSyncAction_SettingKey._(17, _omitEnumNames ? '' : 'FONT_SIZE');
  static const SettingsSyncAction_SettingKey IS_PHOTOS_AUTODOWNLOAD_ENABLED =
      SettingsSyncAction_SettingKey._(
          18, _omitEnumNames ? '' : 'IS_PHOTOS_AUTODOWNLOAD_ENABLED');
  static const SettingsSyncAction_SettingKey IS_AUDIOS_AUTODOWNLOAD_ENABLED =
      SettingsSyncAction_SettingKey._(
          19, _omitEnumNames ? '' : 'IS_AUDIOS_AUTODOWNLOAD_ENABLED');
  static const SettingsSyncAction_SettingKey IS_VIDEOS_AUTODOWNLOAD_ENABLED =
      SettingsSyncAction_SettingKey._(
          20, _omitEnumNames ? '' : 'IS_VIDEOS_AUTODOWNLOAD_ENABLED');
  static const SettingsSyncAction_SettingKey IS_DOCUMENTS_AUTODOWNLOAD_ENABLED =
      SettingsSyncAction_SettingKey._(
          21, _omitEnumNames ? '' : 'IS_DOCUMENTS_AUTODOWNLOAD_ENABLED');
  static const SettingsSyncAction_SettingKey DISABLE_LINK_PREVIEWS =
      SettingsSyncAction_SettingKey._(
          22, _omitEnumNames ? '' : 'DISABLE_LINK_PREVIEWS');
  static const SettingsSyncAction_SettingKey NOTIFICATION_TONE_ID =
      SettingsSyncAction_SettingKey._(
          23, _omitEnumNames ? '' : 'NOTIFICATION_TONE_ID');
  static const SettingsSyncAction_SettingKey MEDIA_UPLOAD_QUALITY =
      SettingsSyncAction_SettingKey._(
          24, _omitEnumNames ? '' : 'MEDIA_UPLOAD_QUALITY');
  static const SettingsSyncAction_SettingKey IS_SPELL_CHECK_ENABLED =
      SettingsSyncAction_SettingKey._(
          25, _omitEnumNames ? '' : 'IS_SPELL_CHECK_ENABLED');
  static const SettingsSyncAction_SettingKey IS_ENTER_TO_SEND_ENABLED =
      SettingsSyncAction_SettingKey._(
          26, _omitEnumNames ? '' : 'IS_ENTER_TO_SEND_ENABLED');
  static const SettingsSyncAction_SettingKey
      IS_GROUP_MESSAGE_NOTIFICATION_ENABLED = SettingsSyncAction_SettingKey._(
          27, _omitEnumNames ? '' : 'IS_GROUP_MESSAGE_NOTIFICATION_ENABLED');
  static const SettingsSyncAction_SettingKey
      IS_GROUP_REACTIONS_NOTIFICATION_ENABLED = SettingsSyncAction_SettingKey._(
          28, _omitEnumNames ? '' : 'IS_GROUP_REACTIONS_NOTIFICATION_ENABLED');
  static const SettingsSyncAction_SettingKey IS_STATUS_NOTIFICATION_ENABLED =
      SettingsSyncAction_SettingKey._(
          29, _omitEnumNames ? '' : 'IS_STATUS_NOTIFICATION_ENABLED');
  static const SettingsSyncAction_SettingKey STATUS_NOTIFICATION_TONE_ID =
      SettingsSyncAction_SettingKey._(
          30, _omitEnumNames ? '' : 'STATUS_NOTIFICATION_TONE_ID');
  static const SettingsSyncAction_SettingKey
      SHOULD_PLAY_SOUND_FOR_CALL_NOTIFICATION = SettingsSyncAction_SettingKey._(
          31, _omitEnumNames ? '' : 'SHOULD_PLAY_SOUND_FOR_CALL_NOTIFICATION');
  static const SettingsSyncAction_SettingKey CHAT_THEME_ID =
      SettingsSyncAction_SettingKey._(
          32, _omitEnumNames ? '' : 'CHAT_THEME_ID');
  static const SettingsSyncAction_SettingKey COLOR_SCHEME_ID =
      SettingsSyncAction_SettingKey._(
          33, _omitEnumNames ? '' : 'COLOR_SCHEME_ID');
  static const SettingsSyncAction_SettingKey STOCK_WALLPAPER_IMAGE_ID =
      SettingsSyncAction_SettingKey._(
          34, _omitEnumNames ? '' : 'STOCK_WALLPAPER_IMAGE_ID');
  static const SettingsSyncAction_SettingKey MEDIA_AUTO_DOWNLOAD_QUALITY =
      SettingsSyncAction_SettingKey._(
          35, _omitEnumNames ? '' : 'MEDIA_AUTO_DOWNLOAD_QUALITY');

  static const $core.List<SettingsSyncAction_SettingKey> values =
      <SettingsSyncAction_SettingKey>[
    SETTING_KEY_UNKNOWN,
    START_AT_LOGIN,
    MINIMIZE_TO_TRAY,
    LANGUAGE,
    REPLACE_TEXT_WITH_EMOJI,
    BANNER_NOTIFICATION_DISPLAY_MODE,
    UNREAD_COUNTER_BADGE_DISPLAY_MODE,
    IS_MESSAGES_NOTIFICATION_ENABLED,
    IS_CALLS_NOTIFICATION_ENABLED,
    IS_REACTIONS_NOTIFICATION_ENABLED,
    IS_STATUS_REACTIONS_NOTIFICATION_ENABLED,
    IS_TEXT_PREVIEW_FOR_NOTIFICATION_ENABLED,
    DEFAULT_NOTIFICATION_TONE_ID,
    GROUP_DEFAULT_NOTIFICATION_TONE_ID,
    APP_THEME,
    WALLPAPER_ID,
    IS_DOODLE_WALLPAPER_ENABLED,
    FONT_SIZE,
    IS_PHOTOS_AUTODOWNLOAD_ENABLED,
    IS_AUDIOS_AUTODOWNLOAD_ENABLED,
    IS_VIDEOS_AUTODOWNLOAD_ENABLED,
    IS_DOCUMENTS_AUTODOWNLOAD_ENABLED,
    DISABLE_LINK_PREVIEWS,
    NOTIFICATION_TONE_ID,
    MEDIA_UPLOAD_QUALITY,
    IS_SPELL_CHECK_ENABLED,
    IS_ENTER_TO_SEND_ENABLED,
    IS_GROUP_MESSAGE_NOTIFICATION_ENABLED,
    IS_GROUP_REACTIONS_NOTIFICATION_ENABLED,
    IS_STATUS_NOTIFICATION_ENABLED,
    STATUS_NOTIFICATION_TONE_ID,
    SHOULD_PLAY_SOUND_FOR_CALL_NOTIFICATION,
    CHAT_THEME_ID,
    COLOR_SCHEME_ID,
    STOCK_WALLPAPER_IMAGE_ID,
    MEDIA_AUTO_DOWNLOAD_QUALITY,
  ];

  static final $core.List<SettingsSyncAction_SettingKey?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 35);
  static SettingsSyncAction_SettingKey? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const SettingsSyncAction_SettingKey._(super.value, super.name);
}

class SettingsSyncAction_SettingPlatform extends $pb.ProtobufEnum {
  static const SettingsSyncAction_SettingPlatform PLATFORM_UNKNOWN =
      SettingsSyncAction_SettingPlatform._(
          0, _omitEnumNames ? '' : 'PLATFORM_UNKNOWN');
  static const SettingsSyncAction_SettingPlatform WEB =
      SettingsSyncAction_SettingPlatform._(1, _omitEnumNames ? '' : 'WEB');
  static const SettingsSyncAction_SettingPlatform HYBRID =
      SettingsSyncAction_SettingPlatform._(2, _omitEnumNames ? '' : 'HYBRID');
  static const SettingsSyncAction_SettingPlatform WINDOWS =
      SettingsSyncAction_SettingPlatform._(3, _omitEnumNames ? '' : 'WINDOWS');
  static const SettingsSyncAction_SettingPlatform MAC =
      SettingsSyncAction_SettingPlatform._(4, _omitEnumNames ? '' : 'MAC');

  static const $core.List<SettingsSyncAction_SettingPlatform> values =
      <SettingsSyncAction_SettingPlatform>[
    PLATFORM_UNKNOWN,
    WEB,
    HYBRID,
    WINDOWS,
    MAC,
  ];

  static final $core.List<SettingsSyncAction_SettingPlatform?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 4);
  static SettingsSyncAction_SettingPlatform? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const SettingsSyncAction_SettingPlatform._(super.value, super.name);
}

class InteractiveMessageAction_InteractiveMessageActionMode
    extends $pb.ProtobufEnum {
  static const InteractiveMessageAction_InteractiveMessageActionMode
      DISABLE_CTA = InteractiveMessageAction_InteractiveMessageActionMode._(
          1, _omitEnumNames ? '' : 'DISABLE_CTA');

  static const $core.List<InteractiveMessageAction_InteractiveMessageActionMode>
      values = <InteractiveMessageAction_InteractiveMessageActionMode>[
    DISABLE_CTA,
  ];

  static final $core
      .Map<$core.int, InteractiveMessageAction_InteractiveMessageActionMode>
      _byValue = $pb.ProtobufEnum.initByValue(values);
  static InteractiveMessageAction_InteractiveMessageActionMode? valueOf(
          $core.int value) =>
      _byValue[value];

  const InteractiveMessageAction_InteractiveMessageActionMode._(
      super.value, super.name);
}

class PrivateProcessingSettingAction_PrivateProcessingStatus
    extends $pb.ProtobufEnum {
  static const PrivateProcessingSettingAction_PrivateProcessingStatus
      UNDEFINED = PrivateProcessingSettingAction_PrivateProcessingStatus._(
          0, _omitEnumNames ? '' : 'UNDEFINED');
  static const PrivateProcessingSettingAction_PrivateProcessingStatus ENABLED =
      PrivateProcessingSettingAction_PrivateProcessingStatus._(
          1, _omitEnumNames ? '' : 'ENABLED');
  static const PrivateProcessingSettingAction_PrivateProcessingStatus DISABLED =
      PrivateProcessingSettingAction_PrivateProcessingStatus._(
          2, _omitEnumNames ? '' : 'DISABLED');

  static const $core
      .List<PrivateProcessingSettingAction_PrivateProcessingStatus>
      values = <PrivateProcessingSettingAction_PrivateProcessingStatus>[
    UNDEFINED,
    ENABLED,
    DISABLED,
  ];

  static final $core
      .List<PrivateProcessingSettingAction_PrivateProcessingStatus?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 2);
  static PrivateProcessingSettingAction_PrivateProcessingStatus? valueOf(
          $core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const PrivateProcessingSettingAction_PrivateProcessingStatus._(
      super.value, super.name);
}

class AvatarUpdatedAction_AvatarEventType extends $pb.ProtobufEnum {
  static const AvatarUpdatedAction_AvatarEventType UPDATED =
      AvatarUpdatedAction_AvatarEventType._(0, _omitEnumNames ? '' : 'UPDATED');
  static const AvatarUpdatedAction_AvatarEventType CREATED =
      AvatarUpdatedAction_AvatarEventType._(1, _omitEnumNames ? '' : 'CREATED');
  static const AvatarUpdatedAction_AvatarEventType DELETED =
      AvatarUpdatedAction_AvatarEventType._(2, _omitEnumNames ? '' : 'DELETED');

  static const $core.List<AvatarUpdatedAction_AvatarEventType> values =
      <AvatarUpdatedAction_AvatarEventType>[
    UPDATED,
    CREATED,
    DELETED,
  ];

  static final $core.List<AvatarUpdatedAction_AvatarEventType?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 2);
  static AvatarUpdatedAction_AvatarEventType? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const AvatarUpdatedAction_AvatarEventType._(super.value, super.name);
}

class BizAISettingsNudgeAction_BizAISettingsCategory extends $pb.ProtobufEnum {
  static const BizAISettingsNudgeAction_BizAISettingsCategory UNKNOWN =
      BizAISettingsNudgeAction_BizAISettingsCategory._(
          0, _omitEnumNames ? '' : 'UNKNOWN');
  static const BizAISettingsNudgeAction_BizAISettingsCategory INSTRUCTIONS =
      BizAISettingsNudgeAction_BizAISettingsCategory._(
          1, _omitEnumNames ? '' : 'INSTRUCTIONS');
  static const BizAISettingsNudgeAction_BizAISettingsCategory
      RESPONSE_SETTINGS = BizAISettingsNudgeAction_BizAISettingsCategory._(
          2, _omitEnumNames ? '' : 'RESPONSE_SETTINGS');
  static const BizAISettingsNudgeAction_BizAISettingsCategory
      EXAMPLE_RESPONSES = BizAISettingsNudgeAction_BizAISettingsCategory._(
          3, _omitEnumNames ? '' : 'EXAMPLE_RESPONSES');
  static const BizAISettingsNudgeAction_BizAISettingsCategory KNOWLEDGE =
      BizAISettingsNudgeAction_BizAISettingsCategory._(
          4, _omitEnumNames ? '' : 'KNOWLEDGE');
  static const BizAISettingsNudgeAction_BizAISettingsCategory LEAD_GEN =
      BizAISettingsNudgeAction_BizAISettingsCategory._(
          5, _omitEnumNames ? '' : 'LEAD_GEN');
  static const BizAISettingsNudgeAction_BizAISettingsCategory
      HANDOFF_REMOVAL_TIMING = BizAISettingsNudgeAction_BizAISettingsCategory._(
          6, _omitEnumNames ? '' : 'HANDOFF_REMOVAL_TIMING');

  static const $core.List<BizAISettingsNudgeAction_BizAISettingsCategory>
      values = <BizAISettingsNudgeAction_BizAISettingsCategory>[
    UNKNOWN,
    INSTRUCTIONS,
    RESPONSE_SETTINGS,
    EXAMPLE_RESPONSES,
    KNOWLEDGE,
    LEAD_GEN,
    HANDOFF_REMOVAL_TIMING,
  ];

  static final $core.List<BizAISettingsNudgeAction_BizAISettingsCategory?>
      _byValue = $pb.ProtobufEnum.$_initByValueList(values, 6);
  static BizAISettingsNudgeAction_BizAISettingsCategory? valueOf(
          $core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const BizAISettingsNudgeAction_BizAISettingsCategory._(
      super.value, super.name);
}

class MaibaAIFeaturesControlAction_MaibaAIReplyMode extends $pb.ProtobufEnum {
  static const MaibaAIFeaturesControlAction_MaibaAIReplyMode MUTED =
      MaibaAIFeaturesControlAction_MaibaAIReplyMode._(
          0, _omitEnumNames ? '' : 'MUTED');
  static const MaibaAIFeaturesControlAction_MaibaAIReplyMode AI_AGENT =
      MaibaAIFeaturesControlAction_MaibaAIReplyMode._(
          1, _omitEnumNames ? '' : 'AI_AGENT');
  static const MaibaAIFeaturesControlAction_MaibaAIReplyMode SUGGESTIONS =
      MaibaAIFeaturesControlAction_MaibaAIReplyMode._(
          2, _omitEnumNames ? '' : 'SUGGESTIONS');

  static const $core.List<MaibaAIFeaturesControlAction_MaibaAIReplyMode>
      values = <MaibaAIFeaturesControlAction_MaibaAIReplyMode>[
    MUTED,
    AI_AGENT,
    SUGGESTIONS,
  ];

  static final $core.List<MaibaAIFeaturesControlAction_MaibaAIReplyMode?>
      _byValue = $pb.ProtobufEnum.$_initByValueList(values, 2);
  static MaibaAIFeaturesControlAction_MaibaAIReplyMode? valueOf(
          $core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const MaibaAIFeaturesControlAction_MaibaAIReplyMode._(
      super.value, super.name);
}

class MaibaAIFeaturesControlAction_MaibaAIFeatureStatus
    extends $pb.ProtobufEnum {
  static const MaibaAIFeaturesControlAction_MaibaAIFeatureStatus ENABLED =
      MaibaAIFeaturesControlAction_MaibaAIFeatureStatus._(
          0, _omitEnumNames ? '' : 'ENABLED');
  static const MaibaAIFeaturesControlAction_MaibaAIFeatureStatus
      ENABLED_HAS_LEARNING =
      MaibaAIFeaturesControlAction_MaibaAIFeatureStatus._(
          1, _omitEnumNames ? '' : 'ENABLED_HAS_LEARNING');
  static const MaibaAIFeaturesControlAction_MaibaAIFeatureStatus DISABLED =
      MaibaAIFeaturesControlAction_MaibaAIFeatureStatus._(
          2, _omitEnumNames ? '' : 'DISABLED');

  static const $core.List<MaibaAIFeaturesControlAction_MaibaAIFeatureStatus>
      values = <MaibaAIFeaturesControlAction_MaibaAIFeatureStatus>[
    ENABLED,
    ENABLED_HAS_LEARNING,
    DISABLED,
  ];

  static final $core.List<MaibaAIFeaturesControlAction_MaibaAIFeatureStatus?>
      _byValue = $pb.ProtobufEnum.$_initByValueList(values, 2);
  static MaibaAIFeaturesControlAction_MaibaAIFeatureStatus? valueOf(
          $core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const MaibaAIFeaturesControlAction_MaibaAIFeatureStatus._(
      super.value, super.name);
}

class PaymentTosAction_PaymentNotice extends $pb.ProtobufEnum {
  static const PaymentTosAction_PaymentNotice BR_PAY_PRIVACY_POLICY =
      PaymentTosAction_PaymentNotice._(
          0, _omitEnumNames ? '' : 'BR_PAY_PRIVACY_POLICY');

  static const $core.List<PaymentTosAction_PaymentNotice> values =
      <PaymentTosAction_PaymentNotice>[
    BR_PAY_PRIVACY_POLICY,
  ];

  static final $core.List<PaymentTosAction_PaymentNotice?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 0);
  static PaymentTosAction_PaymentNotice? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const PaymentTosAction_PaymentNotice._(super.value, super.name);
}

class NotificationActivitySettingAction_NotificationActivitySetting
    extends $pb.ProtobufEnum {
  static const NotificationActivitySettingAction_NotificationActivitySetting
      DEFAULT_ALL_MESSAGES =
      NotificationActivitySettingAction_NotificationActivitySetting._(
          0, _omitEnumNames ? '' : 'DEFAULT_ALL_MESSAGES');
  static const NotificationActivitySettingAction_NotificationActivitySetting
      ALL_MESSAGES =
      NotificationActivitySettingAction_NotificationActivitySetting._(
          1, _omitEnumNames ? '' : 'ALL_MESSAGES');
  static const NotificationActivitySettingAction_NotificationActivitySetting
      HIGHLIGHTS =
      NotificationActivitySettingAction_NotificationActivitySetting._(
          2, _omitEnumNames ? '' : 'HIGHLIGHTS');
  static const NotificationActivitySettingAction_NotificationActivitySetting
      DEFAULT_HIGHLIGHTS =
      NotificationActivitySettingAction_NotificationActivitySetting._(
          3, _omitEnumNames ? '' : 'DEFAULT_HIGHLIGHTS');

  static const $core
      .List<NotificationActivitySettingAction_NotificationActivitySetting>
      values = <NotificationActivitySettingAction_NotificationActivitySetting>[
    DEFAULT_ALL_MESSAGES,
    ALL_MESSAGES,
    HIGHLIGHTS,
    DEFAULT_HIGHLIGHTS,
  ];

  static final $core
      .List<NotificationActivitySettingAction_NotificationActivitySetting?>
      _byValue = $pb.ProtobufEnum.$_initByValueList(values, 3);
  static NotificationActivitySettingAction_NotificationActivitySetting? valueOf(
          $core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const NotificationActivitySettingAction_NotificationActivitySetting._(
      super.value, super.name);
}

class WaffleAccountLinkStateAction_AccountLinkState extends $pb.ProtobufEnum {
  static const WaffleAccountLinkStateAction_AccountLinkState ACTIVE =
      WaffleAccountLinkStateAction_AccountLinkState._(
          0, _omitEnumNames ? '' : 'ACTIVE');
  static const WaffleAccountLinkStateAction_AccountLinkState PAUSED =
      WaffleAccountLinkStateAction_AccountLinkState._(
          1, _omitEnumNames ? '' : 'PAUSED');
  static const WaffleAccountLinkStateAction_AccountLinkState UNLINKED =
      WaffleAccountLinkStateAction_AccountLinkState._(
          2, _omitEnumNames ? '' : 'UNLINKED');

  static const $core.List<WaffleAccountLinkStateAction_AccountLinkState>
      values = <WaffleAccountLinkStateAction_AccountLinkState>[
    ACTIVE,
    PAUSED,
    UNLINKED,
  ];

  static final $core.List<WaffleAccountLinkStateAction_AccountLinkState?>
      _byValue = $pb.ProtobufEnum.$_initByValueList(values, 2);
  static WaffleAccountLinkStateAction_AccountLinkState? valueOf(
          $core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const WaffleAccountLinkStateAction_AccountLinkState._(
      super.value, super.name);
}

class MerchantPaymentPartnerAction_Status extends $pb.ProtobufEnum {
  static const MerchantPaymentPartnerAction_Status ACTIVE =
      MerchantPaymentPartnerAction_Status._(0, _omitEnumNames ? '' : 'ACTIVE');
  static const MerchantPaymentPartnerAction_Status INACTIVE =
      MerchantPaymentPartnerAction_Status._(
          1, _omitEnumNames ? '' : 'INACTIVE');

  static const $core.List<MerchantPaymentPartnerAction_Status> values =
      <MerchantPaymentPartnerAction_Status>[
    ACTIVE,
    INACTIVE,
  ];

  static final $core.List<MerchantPaymentPartnerAction_Status?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 1);
  static MerchantPaymentPartnerAction_Status? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const MerchantPaymentPartnerAction_Status._(super.value, super.name);
}

class NoteEditAction_NoteType extends $pb.ProtobufEnum {
  static const NoteEditAction_NoteType UNSTRUCTURED =
      NoteEditAction_NoteType._(1, _omitEnumNames ? '' : 'UNSTRUCTURED');
  static const NoteEditAction_NoteType STRUCTURED =
      NoteEditAction_NoteType._(2, _omitEnumNames ? '' : 'STRUCTURED');

  static const $core.List<NoteEditAction_NoteType> values =
      <NoteEditAction_NoteType>[
    UNSTRUCTURED,
    STRUCTURED,
  ];

  static final $core.Map<$core.int, NoteEditAction_NoteType> _byValue =
      $pb.ProtobufEnum.initByValue(values);
  static NoteEditAction_NoteType? valueOf($core.int value) => _byValue[value];

  const NoteEditAction_NoteType._(super.value, super.name);
}

class StatusPrivacyAction_StatusDistributionMode extends $pb.ProtobufEnum {
  static const StatusPrivacyAction_StatusDistributionMode ALLOW_LIST =
      StatusPrivacyAction_StatusDistributionMode._(
          0, _omitEnumNames ? '' : 'ALLOW_LIST');
  static const StatusPrivacyAction_StatusDistributionMode DENY_LIST =
      StatusPrivacyAction_StatusDistributionMode._(
          1, _omitEnumNames ? '' : 'DENY_LIST');
  static const StatusPrivacyAction_StatusDistributionMode CONTACTS =
      StatusPrivacyAction_StatusDistributionMode._(
          2, _omitEnumNames ? '' : 'CONTACTS');
  static const StatusPrivacyAction_StatusDistributionMode CLOSE_FRIENDS =
      StatusPrivacyAction_StatusDistributionMode._(
          3, _omitEnumNames ? '' : 'CLOSE_FRIENDS');
  static const StatusPrivacyAction_StatusDistributionMode CUSTOM_LIST =
      StatusPrivacyAction_StatusDistributionMode._(
          4, _omitEnumNames ? '' : 'CUSTOM_LIST');

  static const $core.List<StatusPrivacyAction_StatusDistributionMode> values =
      <StatusPrivacyAction_StatusDistributionMode>[
    ALLOW_LIST,
    DENY_LIST,
    CONTACTS,
    CLOSE_FRIENDS,
    CUSTOM_LIST,
  ];

  static final $core.List<StatusPrivacyAction_StatusDistributionMode?>
      _byValue = $pb.ProtobufEnum.$_initByValueList(values, 4);
  static StatusPrivacyAction_StatusDistributionMode? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const StatusPrivacyAction_StatusDistributionMode._(super.value, super.name);
}

class MarketingMessageAction_MarketingMessagePrototypeType
    extends $pb.ProtobufEnum {
  static const MarketingMessageAction_MarketingMessagePrototypeType
      PERSONALIZED = MarketingMessageAction_MarketingMessagePrototypeType._(
          0, _omitEnumNames ? '' : 'PERSONALIZED');

  static const $core.List<MarketingMessageAction_MarketingMessagePrototypeType>
      values = <MarketingMessageAction_MarketingMessagePrototypeType>[
    PERSONALIZED,
  ];

  static final $core.List<MarketingMessageAction_MarketingMessagePrototypeType?>
      _byValue = $pb.ProtobufEnum.$_initByValueList(values, 0);
  static MarketingMessageAction_MarketingMessagePrototypeType? valueOf(
          $core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const MarketingMessageAction_MarketingMessagePrototypeType._(
      super.value, super.name);
}

class UsernameChatStartModeAction_ChatStartMode extends $pb.ProtobufEnum {
  static const UsernameChatStartModeAction_ChatStartMode LID =
      UsernameChatStartModeAction_ChatStartMode._(
          1, _omitEnumNames ? '' : 'LID');
  static const UsernameChatStartModeAction_ChatStartMode PN =
      UsernameChatStartModeAction_ChatStartMode._(
          2, _omitEnumNames ? '' : 'PN');

  static const $core.List<UsernameChatStartModeAction_ChatStartMode> values =
      <UsernameChatStartModeAction_ChatStartMode>[
    LID,
    PN,
  ];

  static final $core.Map<$core.int, UsernameChatStartModeAction_ChatStartMode>
      _byValue = $pb.ProtobufEnum.initByValue(values);
  static UsernameChatStartModeAction_ChatStartMode? valueOf($core.int value) =>
      _byValue[value];

  const UsernameChatStartModeAction_ChatStartMode._(super.value, super.name);
}

class LabelEditAction_ListType extends $pb.ProtobufEnum {
  static const LabelEditAction_ListType NONE =
      LabelEditAction_ListType._(0, _omitEnumNames ? '' : 'NONE');
  static const LabelEditAction_ListType UNREAD =
      LabelEditAction_ListType._(1, _omitEnumNames ? '' : 'UNREAD');
  static const LabelEditAction_ListType GROUPS =
      LabelEditAction_ListType._(2, _omitEnumNames ? '' : 'GROUPS');
  static const LabelEditAction_ListType FAVORITES =
      LabelEditAction_ListType._(3, _omitEnumNames ? '' : 'FAVORITES');
  static const LabelEditAction_ListType PREDEFINED =
      LabelEditAction_ListType._(4, _omitEnumNames ? '' : 'PREDEFINED');
  static const LabelEditAction_ListType CUSTOM =
      LabelEditAction_ListType._(5, _omitEnumNames ? '' : 'CUSTOM');
  static const LabelEditAction_ListType COMMUNITY =
      LabelEditAction_ListType._(6, _omitEnumNames ? '' : 'COMMUNITY');
  static const LabelEditAction_ListType SERVER_ASSIGNED =
      LabelEditAction_ListType._(7, _omitEnumNames ? '' : 'SERVER_ASSIGNED');
  static const LabelEditAction_ListType DRAFTED =
      LabelEditAction_ListType._(8, _omitEnumNames ? '' : 'DRAFTED');
  static const LabelEditAction_ListType AI_HANDOFF =
      LabelEditAction_ListType._(9, _omitEnumNames ? '' : 'AI_HANDOFF');
  static const LabelEditAction_ListType CHANNELS =
      LabelEditAction_ListType._(10, _omitEnumNames ? '' : 'CHANNELS');
  static const LabelEditAction_ListType AI_RESPONDING =
      LabelEditAction_ListType._(11, _omitEnumNames ? '' : 'AI_RESPONDING');
  static const LabelEditAction_ListType ARCHIVED =
      LabelEditAction_ListType._(12, _omitEnumNames ? '' : 'ARCHIVED');
  static const LabelEditAction_ListType LOCKED =
      LabelEditAction_ListType._(13, _omitEnumNames ? '' : 'LOCKED');
  static const LabelEditAction_ListType INVITES =
      LabelEditAction_ListType._(14, _omitEnumNames ? '' : 'INVITES');
  static const LabelEditAction_ListType THIRD_PARTY =
      LabelEditAction_ListType._(15, _omitEnumNames ? '' : 'THIRD_PARTY');
  static const LabelEditAction_ListType LEAD =
      LabelEditAction_ListType._(16, _omitEnumNames ? '' : 'LEAD');
  static const LabelEditAction_ListType MENTIONS_AND_REPLIES =
      LabelEditAction_ListType._(
          17, _omitEnumNames ? '' : 'MENTIONS_AND_REPLIES');
  static const LabelEditAction_ListType REQUESTS =
      LabelEditAction_ListType._(18, _omitEnumNames ? '' : 'REQUESTS');
  static const LabelEditAction_ListType BUSINESS =
      LabelEditAction_ListType._(19, _omitEnumNames ? '' : 'BUSINESS');
  static const LabelEditAction_ListType ONE_ON_ONE =
      LabelEditAction_ListType._(20, _omitEnumNames ? '' : 'ONE_ON_ONE');

  static const $core.List<LabelEditAction_ListType> values =
      <LabelEditAction_ListType>[
    NONE,
    UNREAD,
    GROUPS,
    FAVORITES,
    PREDEFINED,
    CUSTOM,
    COMMUNITY,
    SERVER_ASSIGNED,
    DRAFTED,
    AI_HANDOFF,
    CHANNELS,
    AI_RESPONDING,
    ARCHIVED,
    LOCKED,
    INVITES,
    THIRD_PARTY,
    LEAD,
    MENTIONS_AND_REPLIES,
    REQUESTS,
    BUSINESS,
    ONE_ON_ONE,
  ];

  static final $core.List<LabelEditAction_ListType?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 20);
  static LabelEditAction_ListType? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const LabelEditAction_ListType._(super.value, super.name);
}

class PatchDebugData_Platform extends $pb.ProtobufEnum {
  static const PatchDebugData_Platform ANDROID =
      PatchDebugData_Platform._(0, _omitEnumNames ? '' : 'ANDROID');
  static const PatchDebugData_Platform SMBA =
      PatchDebugData_Platform._(1, _omitEnumNames ? '' : 'SMBA');
  static const PatchDebugData_Platform IPHONE =
      PatchDebugData_Platform._(2, _omitEnumNames ? '' : 'IPHONE');
  static const PatchDebugData_Platform SMBI =
      PatchDebugData_Platform._(3, _omitEnumNames ? '' : 'SMBI');
  static const PatchDebugData_Platform WEB =
      PatchDebugData_Platform._(4, _omitEnumNames ? '' : 'WEB');
  static const PatchDebugData_Platform UWP =
      PatchDebugData_Platform._(5, _omitEnumNames ? '' : 'UWP');
  static const PatchDebugData_Platform DARWIN =
      PatchDebugData_Platform._(6, _omitEnumNames ? '' : 'DARWIN');
  static const PatchDebugData_Platform IPAD =
      PatchDebugData_Platform._(7, _omitEnumNames ? '' : 'IPAD');
  static const PatchDebugData_Platform WEAROS =
      PatchDebugData_Platform._(8, _omitEnumNames ? '' : 'WEAROS');
  static const PatchDebugData_Platform WASG =
      PatchDebugData_Platform._(9, _omitEnumNames ? '' : 'WASG');
  static const PatchDebugData_Platform WEARM =
      PatchDebugData_Platform._(10, _omitEnumNames ? '' : 'WEARM');
  static const PatchDebugData_Platform CAPI =
      PatchDebugData_Platform._(11, _omitEnumNames ? '' : 'CAPI');

  static const $core.List<PatchDebugData_Platform> values =
      <PatchDebugData_Platform>[
    ANDROID,
    SMBA,
    IPHONE,
    SMBI,
    WEB,
    UWP,
    DARWIN,
    IPAD,
    WEAROS,
    WASG,
    WEARM,
    CAPI,
  ];

  static final $core.List<PatchDebugData_Platform?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 11);
  static PatchDebugData_Platform? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const PatchDebugData_Platform._(super.value, super.name);
}

const $core.bool _omitEnumNames =
    $core.bool.fromEnvironment('protobuf.omit_enum_names');
