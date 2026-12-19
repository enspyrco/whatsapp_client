// This is a generated file - do not edit.
//
// Generated from waAICommon/WAWebProtobufsAICommon.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

class BotMetricsEntryPoint extends $pb.ProtobufEnum {
  static const BotMetricsEntryPoint UNDEFINED_ENTRY_POINT =
      BotMetricsEntryPoint._(0, _omitEnumNames ? '' : 'UNDEFINED_ENTRY_POINT');
  static const BotMetricsEntryPoint FAVICON =
      BotMetricsEntryPoint._(1, _omitEnumNames ? '' : 'FAVICON');
  static const BotMetricsEntryPoint CHATLIST =
      BotMetricsEntryPoint._(2, _omitEnumNames ? '' : 'CHATLIST');
  static const BotMetricsEntryPoint AISEARCH_NULL_STATE_PAPER_PLANE =
      BotMetricsEntryPoint._(
          3, _omitEnumNames ? '' : 'AISEARCH_NULL_STATE_PAPER_PLANE');
  static const BotMetricsEntryPoint AISEARCH_NULL_STATE_SUGGESTION =
      BotMetricsEntryPoint._(
          4, _omitEnumNames ? '' : 'AISEARCH_NULL_STATE_SUGGESTION');
  static const BotMetricsEntryPoint AISEARCH_TYPE_AHEAD_SUGGESTION =
      BotMetricsEntryPoint._(
          5, _omitEnumNames ? '' : 'AISEARCH_TYPE_AHEAD_SUGGESTION');
  static const BotMetricsEntryPoint AISEARCH_TYPE_AHEAD_PAPER_PLANE =
      BotMetricsEntryPoint._(
          6, _omitEnumNames ? '' : 'AISEARCH_TYPE_AHEAD_PAPER_PLANE');
  static const BotMetricsEntryPoint AISEARCH_TYPE_AHEAD_RESULT_CHATLIST =
      BotMetricsEntryPoint._(
          7, _omitEnumNames ? '' : 'AISEARCH_TYPE_AHEAD_RESULT_CHATLIST');
  static const BotMetricsEntryPoint AISEARCH_TYPE_AHEAD_RESULT_MESSAGES =
      BotMetricsEntryPoint._(
          8, _omitEnumNames ? '' : 'AISEARCH_TYPE_AHEAD_RESULT_MESSAGES');
  static const BotMetricsEntryPoint AIVOICE_SEARCH_BAR =
      BotMetricsEntryPoint._(9, _omitEnumNames ? '' : 'AIVOICE_SEARCH_BAR');
  static const BotMetricsEntryPoint AIVOICE_FAVICON =
      BotMetricsEntryPoint._(10, _omitEnumNames ? '' : 'AIVOICE_FAVICON');
  static const BotMetricsEntryPoint AISTUDIO =
      BotMetricsEntryPoint._(11, _omitEnumNames ? '' : 'AISTUDIO');
  static const BotMetricsEntryPoint DEEPLINK =
      BotMetricsEntryPoint._(12, _omitEnumNames ? '' : 'DEEPLINK');
  static const BotMetricsEntryPoint NOTIFICATION =
      BotMetricsEntryPoint._(13, _omitEnumNames ? '' : 'NOTIFICATION');
  static const BotMetricsEntryPoint PROFILE_MESSAGE_BUTTON =
      BotMetricsEntryPoint._(
          14, _omitEnumNames ? '' : 'PROFILE_MESSAGE_BUTTON');
  static const BotMetricsEntryPoint FORWARD =
      BotMetricsEntryPoint._(15, _omitEnumNames ? '' : 'FORWARD');
  static const BotMetricsEntryPoint APP_SHORTCUT =
      BotMetricsEntryPoint._(16, _omitEnumNames ? '' : 'APP_SHORTCUT');
  static const BotMetricsEntryPoint FF_FAMILY =
      BotMetricsEntryPoint._(17, _omitEnumNames ? '' : 'FF_FAMILY');
  static const BotMetricsEntryPoint AI_TAB =
      BotMetricsEntryPoint._(18, _omitEnumNames ? '' : 'AI_TAB');
  static const BotMetricsEntryPoint AI_HOME =
      BotMetricsEntryPoint._(19, _omitEnumNames ? '' : 'AI_HOME');
  static const BotMetricsEntryPoint AI_DEEPLINK_IMMERSIVE =
      BotMetricsEntryPoint._(20, _omitEnumNames ? '' : 'AI_DEEPLINK_IMMERSIVE');
  static const BotMetricsEntryPoint AI_DEEPLINK =
      BotMetricsEntryPoint._(21, _omitEnumNames ? '' : 'AI_DEEPLINK');
  static const BotMetricsEntryPoint META_AI_CHAT_SHORTCUT_AI_STUDIO =
      BotMetricsEntryPoint._(
          22, _omitEnumNames ? '' : 'META_AI_CHAT_SHORTCUT_AI_STUDIO');
  static const BotMetricsEntryPoint UGC_CHAT_SHORTCUT_AI_STUDIO =
      BotMetricsEntryPoint._(
          23, _omitEnumNames ? '' : 'UGC_CHAT_SHORTCUT_AI_STUDIO');
  static const BotMetricsEntryPoint NEW_CHAT_AI_STUDIO =
      BotMetricsEntryPoint._(24, _omitEnumNames ? '' : 'NEW_CHAT_AI_STUDIO');
  static const BotMetricsEntryPoint AIVOICE_FAVICON_CALL_HISTORY =
      BotMetricsEntryPoint._(
          25, _omitEnumNames ? '' : 'AIVOICE_FAVICON_CALL_HISTORY');
  static const BotMetricsEntryPoint ASK_META_AI_CONTEXT_MENU =
      BotMetricsEntryPoint._(
          26, _omitEnumNames ? '' : 'ASK_META_AI_CONTEXT_MENU');
  static const BotMetricsEntryPoint ASK_META_AI_CONTEXT_MENU_1ON1 =
      BotMetricsEntryPoint._(
          27, _omitEnumNames ? '' : 'ASK_META_AI_CONTEXT_MENU_1ON1');
  static const BotMetricsEntryPoint ASK_META_AI_CONTEXT_MENU_GROUP =
      BotMetricsEntryPoint._(
          28, _omitEnumNames ? '' : 'ASK_META_AI_CONTEXT_MENU_GROUP');
  static const BotMetricsEntryPoint INVOKE_META_AI_1ON1 =
      BotMetricsEntryPoint._(29, _omitEnumNames ? '' : 'INVOKE_META_AI_1ON1');
  static const BotMetricsEntryPoint INVOKE_META_AI_GROUP =
      BotMetricsEntryPoint._(30, _omitEnumNames ? '' : 'INVOKE_META_AI_GROUP');
  static const BotMetricsEntryPoint META_AI_FORWARD =
      BotMetricsEntryPoint._(31, _omitEnumNames ? '' : 'META_AI_FORWARD');
  static const BotMetricsEntryPoint NEW_CHAT_AI_CONTACT =
      BotMetricsEntryPoint._(32, _omitEnumNames ? '' : 'NEW_CHAT_AI_CONTACT');
  static const BotMetricsEntryPoint MESSAGE_QUICK_ACTION_1_ON_1_CHAT =
      BotMetricsEntryPoint._(
          33, _omitEnumNames ? '' : 'MESSAGE_QUICK_ACTION_1_ON_1_CHAT');
  static const BotMetricsEntryPoint MESSAGE_QUICK_ACTION_GROUP_CHAT =
      BotMetricsEntryPoint._(
          34, _omitEnumNames ? '' : 'MESSAGE_QUICK_ACTION_GROUP_CHAT');
  static const BotMetricsEntryPoint ATTACHMENT_TRAY_1_ON_1_CHAT =
      BotMetricsEntryPoint._(
          35, _omitEnumNames ? '' : 'ATTACHMENT_TRAY_1_ON_1_CHAT');
  static const BotMetricsEntryPoint ATTACHMENT_TRAY_GROUP_CHAT =
      BotMetricsEntryPoint._(
          36, _omitEnumNames ? '' : 'ATTACHMENT_TRAY_GROUP_CHAT');
  static const BotMetricsEntryPoint ASK_META_AI_MEDIA_VIEWER_1ON1 =
      BotMetricsEntryPoint._(
          37, _omitEnumNames ? '' : 'ASK_META_AI_MEDIA_VIEWER_1ON1');
  static const BotMetricsEntryPoint ASK_META_AI_MEDIA_VIEWER_GROUP =
      BotMetricsEntryPoint._(
          38, _omitEnumNames ? '' : 'ASK_META_AI_MEDIA_VIEWER_GROUP');
  static const BotMetricsEntryPoint MEDIA_PICKER_1_ON_1_CHAT =
      BotMetricsEntryPoint._(
          39, _omitEnumNames ? '' : 'MEDIA_PICKER_1_ON_1_CHAT');
  static const BotMetricsEntryPoint MEDIA_PICKER_GROUP_CHAT =
      BotMetricsEntryPoint._(
          40, _omitEnumNames ? '' : 'MEDIA_PICKER_GROUP_CHAT');
  static const BotMetricsEntryPoint ASK_META_AI_NO_SEARCH_RESULTS =
      BotMetricsEntryPoint._(
          41, _omitEnumNames ? '' : 'ASK_META_AI_NO_SEARCH_RESULTS');
  static const BotMetricsEntryPoint META_AI_SETTINGS =
      BotMetricsEntryPoint._(45, _omitEnumNames ? '' : 'META_AI_SETTINGS');
  static const BotMetricsEntryPoint WEB_INTRO_PANEL =
      BotMetricsEntryPoint._(46, _omitEnumNames ? '' : 'WEB_INTRO_PANEL');
  static const BotMetricsEntryPoint WEB_NAVIGATION_BAR =
      BotMetricsEntryPoint._(47, _omitEnumNames ? '' : 'WEB_NAVIGATION_BAR');
  static const BotMetricsEntryPoint GROUP_MEMBER =
      BotMetricsEntryPoint._(54, _omitEnumNames ? '' : 'GROUP_MEMBER');
  static const BotMetricsEntryPoint CHATLIST_SEARCH =
      BotMetricsEntryPoint._(55, _omitEnumNames ? '' : 'CHATLIST_SEARCH');
  static const BotMetricsEntryPoint NEW_CHAT_LIST =
      BotMetricsEntryPoint._(56, _omitEnumNames ? '' : 'NEW_CHAT_LIST');
  static const BotMetricsEntryPoint CONTACTS_TAB =
      BotMetricsEntryPoint._(57, _omitEnumNames ? '' : 'CONTACTS_TAB');
  static const BotMetricsEntryPoint NEW_3P_AGENT_CREATION =
      BotMetricsEntryPoint._(58, _omitEnumNames ? '' : 'NEW_3P_AGENT_CREATION');
  static const BotMetricsEntryPoint SHARE =
      BotMetricsEntryPoint._(59, _omitEnumNames ? '' : 'SHARE');
  static const BotMetricsEntryPoint BIRTHDAY_BANNER =
      BotMetricsEntryPoint._(60, _omitEnumNames ? '' : 'BIRTHDAY_BANNER');

  static const $core.List<BotMetricsEntryPoint> values = <BotMetricsEntryPoint>[
    UNDEFINED_ENTRY_POINT,
    FAVICON,
    CHATLIST,
    AISEARCH_NULL_STATE_PAPER_PLANE,
    AISEARCH_NULL_STATE_SUGGESTION,
    AISEARCH_TYPE_AHEAD_SUGGESTION,
    AISEARCH_TYPE_AHEAD_PAPER_PLANE,
    AISEARCH_TYPE_AHEAD_RESULT_CHATLIST,
    AISEARCH_TYPE_AHEAD_RESULT_MESSAGES,
    AIVOICE_SEARCH_BAR,
    AIVOICE_FAVICON,
    AISTUDIO,
    DEEPLINK,
    NOTIFICATION,
    PROFILE_MESSAGE_BUTTON,
    FORWARD,
    APP_SHORTCUT,
    FF_FAMILY,
    AI_TAB,
    AI_HOME,
    AI_DEEPLINK_IMMERSIVE,
    AI_DEEPLINK,
    META_AI_CHAT_SHORTCUT_AI_STUDIO,
    UGC_CHAT_SHORTCUT_AI_STUDIO,
    NEW_CHAT_AI_STUDIO,
    AIVOICE_FAVICON_CALL_HISTORY,
    ASK_META_AI_CONTEXT_MENU,
    ASK_META_AI_CONTEXT_MENU_1ON1,
    ASK_META_AI_CONTEXT_MENU_GROUP,
    INVOKE_META_AI_1ON1,
    INVOKE_META_AI_GROUP,
    META_AI_FORWARD,
    NEW_CHAT_AI_CONTACT,
    MESSAGE_QUICK_ACTION_1_ON_1_CHAT,
    MESSAGE_QUICK_ACTION_GROUP_CHAT,
    ATTACHMENT_TRAY_1_ON_1_CHAT,
    ATTACHMENT_TRAY_GROUP_CHAT,
    ASK_META_AI_MEDIA_VIEWER_1ON1,
    ASK_META_AI_MEDIA_VIEWER_GROUP,
    MEDIA_PICKER_1_ON_1_CHAT,
    MEDIA_PICKER_GROUP_CHAT,
    ASK_META_AI_NO_SEARCH_RESULTS,
    META_AI_SETTINGS,
    WEB_INTRO_PANEL,
    WEB_NAVIGATION_BAR,
    GROUP_MEMBER,
    CHATLIST_SEARCH,
    NEW_CHAT_LIST,
    CONTACTS_TAB,
    NEW_3P_AGENT_CREATION,
    SHARE,
    BIRTHDAY_BANNER,
  ];

  static final $core.List<BotMetricsEntryPoint?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 60);
  static BotMetricsEntryPoint? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const BotMetricsEntryPoint._(super.value, super.name);
}

class BotMetricsThreadEntryPoint extends $pb.ProtobufEnum {
  static const BotMetricsThreadEntryPoint AI_TAB_THREAD =
      BotMetricsThreadEntryPoint._(1, _omitEnumNames ? '' : 'AI_TAB_THREAD');
  static const BotMetricsThreadEntryPoint AI_HOME_THREAD =
      BotMetricsThreadEntryPoint._(2, _omitEnumNames ? '' : 'AI_HOME_THREAD');
  static const BotMetricsThreadEntryPoint AI_DEEPLINK_IMMERSIVE_THREAD =
      BotMetricsThreadEntryPoint._(
          3, _omitEnumNames ? '' : 'AI_DEEPLINK_IMMERSIVE_THREAD');
  static const BotMetricsThreadEntryPoint AI_DEEPLINK_THREAD =
      BotMetricsThreadEntryPoint._(
          4, _omitEnumNames ? '' : 'AI_DEEPLINK_THREAD');
  static const BotMetricsThreadEntryPoint ASK_META_AI_CONTEXT_MENU_THREAD =
      BotMetricsThreadEntryPoint._(
          5, _omitEnumNames ? '' : 'ASK_META_AI_CONTEXT_MENU_THREAD');

  static const $core.List<BotMetricsThreadEntryPoint> values =
      <BotMetricsThreadEntryPoint>[
    AI_TAB_THREAD,
    AI_HOME_THREAD,
    AI_DEEPLINK_IMMERSIVE_THREAD,
    AI_DEEPLINK_THREAD,
    ASK_META_AI_CONTEXT_MENU_THREAD,
  ];

  static final $core.List<BotMetricsThreadEntryPoint?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 5);
  static BotMetricsThreadEntryPoint? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const BotMetricsThreadEntryPoint._(super.value, super.name);
}

class BotSessionSource extends $pb.ProtobufEnum {
  static const BotSessionSource NONE =
      BotSessionSource._(0, _omitEnumNames ? '' : 'NONE');
  static const BotSessionSource NULL_STATE =
      BotSessionSource._(1, _omitEnumNames ? '' : 'NULL_STATE');
  static const BotSessionSource TYPEAHEAD =
      BotSessionSource._(2, _omitEnumNames ? '' : 'TYPEAHEAD');
  static const BotSessionSource USER_INPUT =
      BotSessionSource._(3, _omitEnumNames ? '' : 'USER_INPUT');
  static const BotSessionSource EMU_FLASH =
      BotSessionSource._(4, _omitEnumNames ? '' : 'EMU_FLASH');
  static const BotSessionSource EMU_FLASH_FOLLOWUP =
      BotSessionSource._(5, _omitEnumNames ? '' : 'EMU_FLASH_FOLLOWUP');
  static const BotSessionSource VOICE =
      BotSessionSource._(6, _omitEnumNames ? '' : 'VOICE');
  static const BotSessionSource AI_HOME_SESSION =
      BotSessionSource._(7, _omitEnumNames ? '' : 'AI_HOME_SESSION');

  static const $core.List<BotSessionSource> values = <BotSessionSource>[
    NONE,
    NULL_STATE,
    TYPEAHEAD,
    USER_INPUT,
    EMU_FLASH,
    EMU_FLASH_FOLLOWUP,
    VOICE,
    AI_HOME_SESSION,
  ];

  static final $core.List<BotSessionSource?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 7);
  static BotSessionSource? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const BotSessionSource._(super.value, super.name);
}

class AISubscriptionRequestType extends $pb.ProtobufEnum {
  static const AISubscriptionRequestType UNSPECIFIED =
      AISubscriptionRequestType._(0, _omitEnumNames ? '' : 'UNSPECIFIED');
  static const AISubscriptionRequestType THINK_HARD =
      AISubscriptionRequestType._(1, _omitEnumNames ? '' : 'THINK_HARD');
  static const AISubscriptionRequestType IMAGE_GEN =
      AISubscriptionRequestType._(2, _omitEnumNames ? '' : 'IMAGE_GEN');
  static const AISubscriptionRequestType VIDEO_GEN =
      AISubscriptionRequestType._(3, _omitEnumNames ? '' : 'VIDEO_GEN');

  static const $core.List<AISubscriptionRequestType> values =
      <AISubscriptionRequestType>[
    UNSPECIFIED,
    THINK_HARD,
    IMAGE_GEN,
    VIDEO_GEN,
  ];

  static final $core.List<AISubscriptionRequestType?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 3);
  static AISubscriptionRequestType? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const AISubscriptionRequestType._(super.value, super.name);
}

class SessionTransparencyType extends $pb.ProtobufEnum {
  static const SessionTransparencyType UNKNOWN_TYPE =
      SessionTransparencyType._(0, _omitEnumNames ? '' : 'UNKNOWN_TYPE');
  static const SessionTransparencyType NY_AI_SAFETY_DISCLAIMER =
      SessionTransparencyType._(
          1, _omitEnumNames ? '' : 'NY_AI_SAFETY_DISCLAIMER');

  static const $core.List<SessionTransparencyType> values =
      <SessionTransparencyType>[
    UNKNOWN_TYPE,
    NY_AI_SAFETY_DISCLAIMER,
  ];

  static final $core.List<SessionTransparencyType?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 1);
  static SessionTransparencyType? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const SessionTransparencyType._(super.value, super.name);
}

class BotPluginMetadata_PluginType extends $pb.ProtobufEnum {
  static const BotPluginMetadata_PluginType UNKNOWN_PLUGIN =
      BotPluginMetadata_PluginType._(0, _omitEnumNames ? '' : 'UNKNOWN_PLUGIN');
  static const BotPluginMetadata_PluginType REELS =
      BotPluginMetadata_PluginType._(1, _omitEnumNames ? '' : 'REELS');
  static const BotPluginMetadata_PluginType SEARCH =
      BotPluginMetadata_PluginType._(2, _omitEnumNames ? '' : 'SEARCH');

  static const $core.List<BotPluginMetadata_PluginType> values =
      <BotPluginMetadata_PluginType>[
    UNKNOWN_PLUGIN,
    REELS,
    SEARCH,
  ];

  static final $core.List<BotPluginMetadata_PluginType?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 2);
  static BotPluginMetadata_PluginType? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const BotPluginMetadata_PluginType._(super.value, super.name);
}

class BotPluginMetadata_SearchProvider extends $pb.ProtobufEnum {
  static const BotPluginMetadata_SearchProvider UNKNOWN =
      BotPluginMetadata_SearchProvider._(0, _omitEnumNames ? '' : 'UNKNOWN');
  static const BotPluginMetadata_SearchProvider BING =
      BotPluginMetadata_SearchProvider._(1, _omitEnumNames ? '' : 'BING');
  static const BotPluginMetadata_SearchProvider GOOGLE =
      BotPluginMetadata_SearchProvider._(2, _omitEnumNames ? '' : 'GOOGLE');
  static const BotPluginMetadata_SearchProvider SUPPORT =
      BotPluginMetadata_SearchProvider._(3, _omitEnumNames ? '' : 'SUPPORT');

  static const $core.List<BotPluginMetadata_SearchProvider> values =
      <BotPluginMetadata_SearchProvider>[
    UNKNOWN,
    BING,
    GOOGLE,
    SUPPORT,
  ];

  static final $core.List<BotPluginMetadata_SearchProvider?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 3);
  static BotPluginMetadata_SearchProvider? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const BotPluginMetadata_SearchProvider._(super.value, super.name);
}

class BotLinkedAccount_BotLinkedAccountType extends $pb.ProtobufEnum {
  static const BotLinkedAccount_BotLinkedAccountType
      BOT_LINKED_ACCOUNT_TYPE_1P = BotLinkedAccount_BotLinkedAccountType._(
          0, _omitEnumNames ? '' : 'BOT_LINKED_ACCOUNT_TYPE_1P');

  static const $core.List<BotLinkedAccount_BotLinkedAccountType> values =
      <BotLinkedAccount_BotLinkedAccountType>[
    BOT_LINKED_ACCOUNT_TYPE_1P,
  ];

  static final $core.List<BotLinkedAccount_BotLinkedAccountType?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 0);
  static BotLinkedAccount_BotLinkedAccountType? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const BotLinkedAccount_BotLinkedAccountType._(super.value, super.name);
}

class BotSignatureVerificationUseCaseProof_BotSignatureUseCase
    extends $pb.ProtobufEnum {
  static const BotSignatureVerificationUseCaseProof_BotSignatureUseCase
      UNSPECIFIED = BotSignatureVerificationUseCaseProof_BotSignatureUseCase._(
          0, _omitEnumNames ? '' : 'UNSPECIFIED');
  static const BotSignatureVerificationUseCaseProof_BotSignatureUseCase
      WA_BOT_MSG = BotSignatureVerificationUseCaseProof_BotSignatureUseCase._(
          1, _omitEnumNames ? '' : 'WA_BOT_MSG');
  static const BotSignatureVerificationUseCaseProof_BotSignatureUseCase
      WA_TEE_BOT_MSG =
      BotSignatureVerificationUseCaseProof_BotSignatureUseCase._(
          2, _omitEnumNames ? '' : 'WA_TEE_BOT_MSG');
  static const BotSignatureVerificationUseCaseProof_BotSignatureUseCase
      P2P_PILLS = BotSignatureVerificationUseCaseProof_BotSignatureUseCase._(
          3, _omitEnumNames ? '' : 'P2P_PILLS');
  static const BotSignatureVerificationUseCaseProof_BotSignatureUseCase
      WA_WAFFLE = BotSignatureVerificationUseCaseProof_BotSignatureUseCase._(
          4, _omitEnumNames ? '' : 'WA_WAFFLE');
  static const BotSignatureVerificationUseCaseProof_BotSignatureUseCase
      WA_FEATURE_PKI =
      BotSignatureVerificationUseCaseProof_BotSignatureUseCase._(
          5, _omitEnumNames ? '' : 'WA_FEATURE_PKI');

  static const $core
      .List<BotSignatureVerificationUseCaseProof_BotSignatureUseCase>
      values = <BotSignatureVerificationUseCaseProof_BotSignatureUseCase>[
    UNSPECIFIED,
    WA_BOT_MSG,
    WA_TEE_BOT_MSG,
    P2P_PILLS,
    WA_WAFFLE,
    WA_FEATURE_PKI,
  ];

  static final $core
      .List<BotSignatureVerificationUseCaseProof_BotSignatureUseCase?>
      _byValue = $pb.ProtobufEnum.$_initByValueList(values, 5);
  static BotSignatureVerificationUseCaseProof_BotSignatureUseCase? valueOf(
          $core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const BotSignatureVerificationUseCaseProof_BotSignatureUseCase._(
      super.value, super.name);
}

class BotPromotionMessageMetadata_BotPromotionType extends $pb.ProtobufEnum {
  static const BotPromotionMessageMetadata_BotPromotionType UNKNOWN_TYPE =
      BotPromotionMessageMetadata_BotPromotionType._(
          0, _omitEnumNames ? '' : 'UNKNOWN_TYPE');
  static const BotPromotionMessageMetadata_BotPromotionType C50 =
      BotPromotionMessageMetadata_BotPromotionType._(
          1, _omitEnumNames ? '' : 'C50');
  static const BotPromotionMessageMetadata_BotPromotionType SURVEY_PLATFORM =
      BotPromotionMessageMetadata_BotPromotionType._(
          2, _omitEnumNames ? '' : 'SURVEY_PLATFORM');

  static const $core.List<BotPromotionMessageMetadata_BotPromotionType> values =
      <BotPromotionMessageMetadata_BotPromotionType>[
    UNKNOWN_TYPE,
    C50,
    SURVEY_PLATFORM,
  ];

  static final $core.List<BotPromotionMessageMetadata_BotPromotionType?>
      _byValue = $pb.ProtobufEnum.$_initByValueList(values, 2);
  static BotPromotionMessageMetadata_BotPromotionType? valueOf(
          $core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const BotPromotionMessageMetadata_BotPromotionType._(super.value, super.name);
}

class BotMediaMetadata_OrientationType extends $pb.ProtobufEnum {
  static const BotMediaMetadata_OrientationType CENTER =
      BotMediaMetadata_OrientationType._(1, _omitEnumNames ? '' : 'CENTER');
  static const BotMediaMetadata_OrientationType LEFT =
      BotMediaMetadata_OrientationType._(2, _omitEnumNames ? '' : 'LEFT');
  static const BotMediaMetadata_OrientationType RIGHT =
      BotMediaMetadata_OrientationType._(3, _omitEnumNames ? '' : 'RIGHT');

  static const $core.List<BotMediaMetadata_OrientationType> values =
      <BotMediaMetadata_OrientationType>[
    CENTER,
    LEFT,
    RIGHT,
  ];

  static final $core.List<BotMediaMetadata_OrientationType?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 3);
  static BotMediaMetadata_OrientationType? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const BotMediaMetadata_OrientationType._(super.value, super.name);
}

class BotReminderMetadata_ReminderFrequency extends $pb.ProtobufEnum {
  static const BotReminderMetadata_ReminderFrequency ONCE =
      BotReminderMetadata_ReminderFrequency._(1, _omitEnumNames ? '' : 'ONCE');
  static const BotReminderMetadata_ReminderFrequency DAILY =
      BotReminderMetadata_ReminderFrequency._(2, _omitEnumNames ? '' : 'DAILY');
  static const BotReminderMetadata_ReminderFrequency WEEKLY =
      BotReminderMetadata_ReminderFrequency._(
          3, _omitEnumNames ? '' : 'WEEKLY');
  static const BotReminderMetadata_ReminderFrequency BIWEEKLY =
      BotReminderMetadata_ReminderFrequency._(
          4, _omitEnumNames ? '' : 'BIWEEKLY');
  static const BotReminderMetadata_ReminderFrequency MONTHLY =
      BotReminderMetadata_ReminderFrequency._(
          5, _omitEnumNames ? '' : 'MONTHLY');

  static const $core.List<BotReminderMetadata_ReminderFrequency> values =
      <BotReminderMetadata_ReminderFrequency>[
    ONCE,
    DAILY,
    WEEKLY,
    BIWEEKLY,
    MONTHLY,
  ];

  static final $core.List<BotReminderMetadata_ReminderFrequency?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 5);
  static BotReminderMetadata_ReminderFrequency? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const BotReminderMetadata_ReminderFrequency._(super.value, super.name);
}

class BotReminderMetadata_ReminderAction extends $pb.ProtobufEnum {
  static const BotReminderMetadata_ReminderAction NOTIFY =
      BotReminderMetadata_ReminderAction._(1, _omitEnumNames ? '' : 'NOTIFY');
  static const BotReminderMetadata_ReminderAction CREATE =
      BotReminderMetadata_ReminderAction._(2, _omitEnumNames ? '' : 'CREATE');
  static const BotReminderMetadata_ReminderAction DELETE =
      BotReminderMetadata_ReminderAction._(3, _omitEnumNames ? '' : 'DELETE');
  static const BotReminderMetadata_ReminderAction UPDATE =
      BotReminderMetadata_ReminderAction._(4, _omitEnumNames ? '' : 'UPDATE');

  static const $core.List<BotReminderMetadata_ReminderAction> values =
      <BotReminderMetadata_ReminderAction>[
    NOTIFY,
    CREATE,
    DELETE,
    UPDATE,
  ];

  static final $core.List<BotReminderMetadata_ReminderAction?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 4);
  static BotReminderMetadata_ReminderAction? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const BotReminderMetadata_ReminderAction._(super.value, super.name);
}

class BotModelMetadata_PremiumModelStatus extends $pb.ProtobufEnum {
  static const BotModelMetadata_PremiumModelStatus UNKNOWN_STATUS =
      BotModelMetadata_PremiumModelStatus._(
          0, _omitEnumNames ? '' : 'UNKNOWN_STATUS');
  static const BotModelMetadata_PremiumModelStatus AVAILABLE =
      BotModelMetadata_PremiumModelStatus._(
          1, _omitEnumNames ? '' : 'AVAILABLE');
  static const BotModelMetadata_PremiumModelStatus QUOTA_EXCEED_LIMIT =
      BotModelMetadata_PremiumModelStatus._(
          2, _omitEnumNames ? '' : 'QUOTA_EXCEED_LIMIT');

  static const $core.List<BotModelMetadata_PremiumModelStatus> values =
      <BotModelMetadata_PremiumModelStatus>[
    UNKNOWN_STATUS,
    AVAILABLE,
    QUOTA_EXCEED_LIMIT,
  ];

  static final $core.List<BotModelMetadata_PremiumModelStatus?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 2);
  static BotModelMetadata_PremiumModelStatus? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const BotModelMetadata_PremiumModelStatus._(super.value, super.name);
}

class BotModelMetadata_ModelType extends $pb.ProtobufEnum {
  static const BotModelMetadata_ModelType UNKNOWN_TYPE =
      BotModelMetadata_ModelType._(0, _omitEnumNames ? '' : 'UNKNOWN_TYPE');
  static const BotModelMetadata_ModelType LLAMA_PROD =
      BotModelMetadata_ModelType._(1, _omitEnumNames ? '' : 'LLAMA_PROD');
  static const BotModelMetadata_ModelType LLAMA_PROD_PREMIUM =
      BotModelMetadata_ModelType._(
          2, _omitEnumNames ? '' : 'LLAMA_PROD_PREMIUM');

  static const $core.List<BotModelMetadata_ModelType> values =
      <BotModelMetadata_ModelType>[
    UNKNOWN_TYPE,
    LLAMA_PROD,
    LLAMA_PROD_PREMIUM,
  ];

  static final $core.List<BotModelMetadata_ModelType?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 2);
  static BotModelMetadata_ModelType? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const BotModelMetadata_ModelType._(super.value, super.name);
}

class BotProgressIndicatorMetadata_BotPlanningStepMetadata_BotSearchSourceProvider
    extends $pb.ProtobufEnum {
  static const BotProgressIndicatorMetadata_BotPlanningStepMetadata_BotSearchSourceProvider
      UNKNOWN_PROVIDER =
      BotProgressIndicatorMetadata_BotPlanningStepMetadata_BotSearchSourceProvider
          ._(0, _omitEnumNames ? '' : 'UNKNOWN_PROVIDER');
  static const BotProgressIndicatorMetadata_BotPlanningStepMetadata_BotSearchSourceProvider
      OTHER =
      BotProgressIndicatorMetadata_BotPlanningStepMetadata_BotSearchSourceProvider
          ._(1, _omitEnumNames ? '' : 'OTHER');
  static const BotProgressIndicatorMetadata_BotPlanningStepMetadata_BotSearchSourceProvider
      GOOGLE =
      BotProgressIndicatorMetadata_BotPlanningStepMetadata_BotSearchSourceProvider
          ._(2, _omitEnumNames ? '' : 'GOOGLE');
  static const BotProgressIndicatorMetadata_BotPlanningStepMetadata_BotSearchSourceProvider
      BING =
      BotProgressIndicatorMetadata_BotPlanningStepMetadata_BotSearchSourceProvider
          ._(3, _omitEnumNames ? '' : 'BING');

  static const $core.List<
          BotProgressIndicatorMetadata_BotPlanningStepMetadata_BotSearchSourceProvider>
      values =
      <BotProgressIndicatorMetadata_BotPlanningStepMetadata_BotSearchSourceProvider>[
    UNKNOWN_PROVIDER,
    OTHER,
    GOOGLE,
    BING,
  ];

  static final $core.List<
          BotProgressIndicatorMetadata_BotPlanningStepMetadata_BotSearchSourceProvider?>
      _byValue = $pb.ProtobufEnum.$_initByValueList(values, 3);
  static BotProgressIndicatorMetadata_BotPlanningStepMetadata_BotSearchSourceProvider?
      valueOf($core.int value) =>
          value < 0 || value >= _byValue.length ? null : _byValue[value];

  const BotProgressIndicatorMetadata_BotPlanningStepMetadata_BotSearchSourceProvider._(
      super.value, super.name);
}

class BotProgressIndicatorMetadata_BotPlanningStepMetadata_PlanningStepStatus
    extends $pb.ProtobufEnum {
  static const BotProgressIndicatorMetadata_BotPlanningStepMetadata_PlanningStepStatus
      UNKNOWN =
      BotProgressIndicatorMetadata_BotPlanningStepMetadata_PlanningStepStatus._(
          0, _omitEnumNames ? '' : 'UNKNOWN');
  static const BotProgressIndicatorMetadata_BotPlanningStepMetadata_PlanningStepStatus
      PLANNED =
      BotProgressIndicatorMetadata_BotPlanningStepMetadata_PlanningStepStatus._(
          1, _omitEnumNames ? '' : 'PLANNED');
  static const BotProgressIndicatorMetadata_BotPlanningStepMetadata_PlanningStepStatus
      EXECUTING =
      BotProgressIndicatorMetadata_BotPlanningStepMetadata_PlanningStepStatus._(
          2, _omitEnumNames ? '' : 'EXECUTING');
  static const BotProgressIndicatorMetadata_BotPlanningStepMetadata_PlanningStepStatus
      FINISHED =
      BotProgressIndicatorMetadata_BotPlanningStepMetadata_PlanningStepStatus._(
          3, _omitEnumNames ? '' : 'FINISHED');

  static const $core.List<
          BotProgressIndicatorMetadata_BotPlanningStepMetadata_PlanningStepStatus>
      values =
      <BotProgressIndicatorMetadata_BotPlanningStepMetadata_PlanningStepStatus>[
    UNKNOWN,
    PLANNED,
    EXECUTING,
    FINISHED,
  ];

  static final $core.List<
          BotProgressIndicatorMetadata_BotPlanningStepMetadata_PlanningStepStatus?>
      _byValue = $pb.ProtobufEnum.$_initByValueList(values, 3);
  static BotProgressIndicatorMetadata_BotPlanningStepMetadata_PlanningStepStatus?
      valueOf($core.int value) =>
          value < 0 || value >= _byValue.length ? null : _byValue[value];

  const BotProgressIndicatorMetadata_BotPlanningStepMetadata_PlanningStepStatus._(
      super.value, super.name);
}

class BotProgressIndicatorMetadata_BotPlanningStepMetadata_BotPlanningSearchSourcesMetadata_BotPlanningSearchSourceProvider
    extends $pb.ProtobufEnum {
  static const BotProgressIndicatorMetadata_BotPlanningStepMetadata_BotPlanningSearchSourcesMetadata_BotPlanningSearchSourceProvider
      UNKNOWN =
      BotProgressIndicatorMetadata_BotPlanningStepMetadata_BotPlanningSearchSourcesMetadata_BotPlanningSearchSourceProvider
          ._(0, _omitEnumNames ? '' : 'UNKNOWN');
  static const BotProgressIndicatorMetadata_BotPlanningStepMetadata_BotPlanningSearchSourcesMetadata_BotPlanningSearchSourceProvider
      OTHER =
      BotProgressIndicatorMetadata_BotPlanningStepMetadata_BotPlanningSearchSourcesMetadata_BotPlanningSearchSourceProvider
          ._(1, _omitEnumNames ? '' : 'OTHER');
  static const BotProgressIndicatorMetadata_BotPlanningStepMetadata_BotPlanningSearchSourcesMetadata_BotPlanningSearchSourceProvider
      GOOGLE =
      BotProgressIndicatorMetadata_BotPlanningStepMetadata_BotPlanningSearchSourcesMetadata_BotPlanningSearchSourceProvider
          ._(2, _omitEnumNames ? '' : 'GOOGLE');
  static const BotProgressIndicatorMetadata_BotPlanningStepMetadata_BotPlanningSearchSourcesMetadata_BotPlanningSearchSourceProvider
      BING =
      BotProgressIndicatorMetadata_BotPlanningStepMetadata_BotPlanningSearchSourcesMetadata_BotPlanningSearchSourceProvider
          ._(3, _omitEnumNames ? '' : 'BING');

  static const $core.List<
          BotProgressIndicatorMetadata_BotPlanningStepMetadata_BotPlanningSearchSourcesMetadata_BotPlanningSearchSourceProvider>
      values =
      <BotProgressIndicatorMetadata_BotPlanningStepMetadata_BotPlanningSearchSourcesMetadata_BotPlanningSearchSourceProvider>[
    UNKNOWN,
    OTHER,
    GOOGLE,
    BING,
  ];

  static final $core.List<
          BotProgressIndicatorMetadata_BotPlanningStepMetadata_BotPlanningSearchSourcesMetadata_BotPlanningSearchSourceProvider?>
      _byValue = $pb.ProtobufEnum.$_initByValueList(values, 3);
  static BotProgressIndicatorMetadata_BotPlanningStepMetadata_BotPlanningSearchSourcesMetadata_BotPlanningSearchSourceProvider?
      valueOf($core.int value) =>
          value < 0 || value >= _byValue.length ? null : _byValue[value];

  const BotProgressIndicatorMetadata_BotPlanningStepMetadata_BotPlanningSearchSourcesMetadata_BotPlanningSearchSourceProvider._(
      super.value, super.name);
}

class BotCapabilityMetadata_BotCapabilityType extends $pb.ProtobufEnum {
  static const BotCapabilityMetadata_BotCapabilityType UNKNOWN =
      BotCapabilityMetadata_BotCapabilityType._(
          0, _omitEnumNames ? '' : 'UNKNOWN');
  static const BotCapabilityMetadata_BotCapabilityType PROGRESS_INDICATOR =
      BotCapabilityMetadata_BotCapabilityType._(
          1, _omitEnumNames ? '' : 'PROGRESS_INDICATOR');
  static const BotCapabilityMetadata_BotCapabilityType RICH_RESPONSE_HEADING =
      BotCapabilityMetadata_BotCapabilityType._(
          2, _omitEnumNames ? '' : 'RICH_RESPONSE_HEADING');
  static const BotCapabilityMetadata_BotCapabilityType
      RICH_RESPONSE_NESTED_LIST = BotCapabilityMetadata_BotCapabilityType._(
          3, _omitEnumNames ? '' : 'RICH_RESPONSE_NESTED_LIST');
  static const BotCapabilityMetadata_BotCapabilityType AI_MEMORY =
      BotCapabilityMetadata_BotCapabilityType._(
          4, _omitEnumNames ? '' : 'AI_MEMORY');
  static const BotCapabilityMetadata_BotCapabilityType
      RICH_RESPONSE_THREAD_SURFING = BotCapabilityMetadata_BotCapabilityType._(
          5, _omitEnumNames ? '' : 'RICH_RESPONSE_THREAD_SURFING');
  static const BotCapabilityMetadata_BotCapabilityType RICH_RESPONSE_TABLE =
      BotCapabilityMetadata_BotCapabilityType._(
          6, _omitEnumNames ? '' : 'RICH_RESPONSE_TABLE');
  static const BotCapabilityMetadata_BotCapabilityType RICH_RESPONSE_CODE =
      BotCapabilityMetadata_BotCapabilityType._(
          7, _omitEnumNames ? '' : 'RICH_RESPONSE_CODE');
  static const BotCapabilityMetadata_BotCapabilityType
      RICH_RESPONSE_STRUCTURED_RESPONSE =
      BotCapabilityMetadata_BotCapabilityType._(
          8, _omitEnumNames ? '' : 'RICH_RESPONSE_STRUCTURED_RESPONSE');
  static const BotCapabilityMetadata_BotCapabilityType
      RICH_RESPONSE_INLINE_IMAGE = BotCapabilityMetadata_BotCapabilityType._(
          9, _omitEnumNames ? '' : 'RICH_RESPONSE_INLINE_IMAGE');
  static const BotCapabilityMetadata_BotCapabilityType
      WA_IG_1P_PLUGIN_RANKING_CONTROL =
      BotCapabilityMetadata_BotCapabilityType._(
          10, _omitEnumNames ? '' : 'WA_IG_1P_PLUGIN_RANKING_CONTROL');
  static const BotCapabilityMetadata_BotCapabilityType
      WA_IG_1P_PLUGIN_RANKING_UPDATE_1 =
      BotCapabilityMetadata_BotCapabilityType._(
          11, _omitEnumNames ? '' : 'WA_IG_1P_PLUGIN_RANKING_UPDATE_1');
  static const BotCapabilityMetadata_BotCapabilityType
      WA_IG_1P_PLUGIN_RANKING_UPDATE_2 =
      BotCapabilityMetadata_BotCapabilityType._(
          12, _omitEnumNames ? '' : 'WA_IG_1P_PLUGIN_RANKING_UPDATE_2');
  static const BotCapabilityMetadata_BotCapabilityType
      WA_IG_1P_PLUGIN_RANKING_UPDATE_3 =
      BotCapabilityMetadata_BotCapabilityType._(
          13, _omitEnumNames ? '' : 'WA_IG_1P_PLUGIN_RANKING_UPDATE_3');
  static const BotCapabilityMetadata_BotCapabilityType
      WA_IG_1P_PLUGIN_RANKING_UPDATE_4 =
      BotCapabilityMetadata_BotCapabilityType._(
          14, _omitEnumNames ? '' : 'WA_IG_1P_PLUGIN_RANKING_UPDATE_4');
  static const BotCapabilityMetadata_BotCapabilityType
      WA_IG_1P_PLUGIN_RANKING_UPDATE_5 =
      BotCapabilityMetadata_BotCapabilityType._(
          15, _omitEnumNames ? '' : 'WA_IG_1P_PLUGIN_RANKING_UPDATE_5');
  static const BotCapabilityMetadata_BotCapabilityType
      WA_IG_1P_PLUGIN_RANKING_UPDATE_6 =
      BotCapabilityMetadata_BotCapabilityType._(
          16, _omitEnumNames ? '' : 'WA_IG_1P_PLUGIN_RANKING_UPDATE_6');
  static const BotCapabilityMetadata_BotCapabilityType
      WA_IG_1P_PLUGIN_RANKING_UPDATE_7 =
      BotCapabilityMetadata_BotCapabilityType._(
          17, _omitEnumNames ? '' : 'WA_IG_1P_PLUGIN_RANKING_UPDATE_7');
  static const BotCapabilityMetadata_BotCapabilityType
      WA_IG_1P_PLUGIN_RANKING_UPDATE_8 =
      BotCapabilityMetadata_BotCapabilityType._(
          18, _omitEnumNames ? '' : 'WA_IG_1P_PLUGIN_RANKING_UPDATE_8');
  static const BotCapabilityMetadata_BotCapabilityType
      WA_IG_1P_PLUGIN_RANKING_UPDATE_9 =
      BotCapabilityMetadata_BotCapabilityType._(
          19, _omitEnumNames ? '' : 'WA_IG_1P_PLUGIN_RANKING_UPDATE_9');
  static const BotCapabilityMetadata_BotCapabilityType
      WA_IG_1P_PLUGIN_RANKING_UPDATE_10 =
      BotCapabilityMetadata_BotCapabilityType._(
          20, _omitEnumNames ? '' : 'WA_IG_1P_PLUGIN_RANKING_UPDATE_10');
  static const BotCapabilityMetadata_BotCapabilityType
      RICH_RESPONSE_SUB_HEADING = BotCapabilityMetadata_BotCapabilityType._(
          21, _omitEnumNames ? '' : 'RICH_RESPONSE_SUB_HEADING');
  static const BotCapabilityMetadata_BotCapabilityType
      RICH_RESPONSE_GRID_IMAGE = BotCapabilityMetadata_BotCapabilityType._(
          22, _omitEnumNames ? '' : 'RICH_RESPONSE_GRID_IMAGE');
  static const BotCapabilityMetadata_BotCapabilityType AI_STUDIO_UGC_MEMORY =
      BotCapabilityMetadata_BotCapabilityType._(
          23, _omitEnumNames ? '' : 'AI_STUDIO_UGC_MEMORY');
  static const BotCapabilityMetadata_BotCapabilityType RICH_RESPONSE_LATEX =
      BotCapabilityMetadata_BotCapabilityType._(
          24, _omitEnumNames ? '' : 'RICH_RESPONSE_LATEX');
  static const BotCapabilityMetadata_BotCapabilityType RICH_RESPONSE_MAPS =
      BotCapabilityMetadata_BotCapabilityType._(
          25, _omitEnumNames ? '' : 'RICH_RESPONSE_MAPS');
  static const BotCapabilityMetadata_BotCapabilityType
      RICH_RESPONSE_INLINE_REELS = BotCapabilityMetadata_BotCapabilityType._(
          26, _omitEnumNames ? '' : 'RICH_RESPONSE_INLINE_REELS');
  static const BotCapabilityMetadata_BotCapabilityType AGENTIC_PLANNING =
      BotCapabilityMetadata_BotCapabilityType._(
          27, _omitEnumNames ? '' : 'AGENTIC_PLANNING');
  static const BotCapabilityMetadata_BotCapabilityType ACCOUNT_LINKING =
      BotCapabilityMetadata_BotCapabilityType._(
          28, _omitEnumNames ? '' : 'ACCOUNT_LINKING');
  static const BotCapabilityMetadata_BotCapabilityType
      STREAMING_DISAGGREGATION = BotCapabilityMetadata_BotCapabilityType._(
          29, _omitEnumNames ? '' : 'STREAMING_DISAGGREGATION');
  static const BotCapabilityMetadata_BotCapabilityType
      RICH_RESPONSE_GRID_IMAGE_3P = BotCapabilityMetadata_BotCapabilityType._(
          30, _omitEnumNames ? '' : 'RICH_RESPONSE_GRID_IMAGE_3P');
  static const BotCapabilityMetadata_BotCapabilityType
      RICH_RESPONSE_LATEX_INLINE = BotCapabilityMetadata_BotCapabilityType._(
          31, _omitEnumNames ? '' : 'RICH_RESPONSE_LATEX_INLINE');
  static const BotCapabilityMetadata_BotCapabilityType QUERY_PLAN =
      BotCapabilityMetadata_BotCapabilityType._(
          32, _omitEnumNames ? '' : 'QUERY_PLAN');
  static const BotCapabilityMetadata_BotCapabilityType PROACTIVE_MESSAGE =
      BotCapabilityMetadata_BotCapabilityType._(
          33, _omitEnumNames ? '' : 'PROACTIVE_MESSAGE');
  static const BotCapabilityMetadata_BotCapabilityType
      RICH_RESPONSE_UNIFIED_RESPONSE =
      BotCapabilityMetadata_BotCapabilityType._(
          34, _omitEnumNames ? '' : 'RICH_RESPONSE_UNIFIED_RESPONSE');
  static const BotCapabilityMetadata_BotCapabilityType PROMOTION_MESSAGE =
      BotCapabilityMetadata_BotCapabilityType._(
          35, _omitEnumNames ? '' : 'PROMOTION_MESSAGE');
  static const BotCapabilityMetadata_BotCapabilityType SIMPLIFIED_PROFILE_PAGE =
      BotCapabilityMetadata_BotCapabilityType._(
          36, _omitEnumNames ? '' : 'SIMPLIFIED_PROFILE_PAGE');
  static const BotCapabilityMetadata_BotCapabilityType
      RICH_RESPONSE_SOURCES_IN_MESSAGE =
      BotCapabilityMetadata_BotCapabilityType._(
          37, _omitEnumNames ? '' : 'RICH_RESPONSE_SOURCES_IN_MESSAGE');
  static const BotCapabilityMetadata_BotCapabilityType
      RICH_RESPONSE_SIDE_BY_SIDE_SURVEY =
      BotCapabilityMetadata_BotCapabilityType._(
          38, _omitEnumNames ? '' : 'RICH_RESPONSE_SIDE_BY_SIDE_SURVEY');
  static const BotCapabilityMetadata_BotCapabilityType
      RICH_RESPONSE_UNIFIED_TEXT_COMPONENT =
      BotCapabilityMetadata_BotCapabilityType._(
          39, _omitEnumNames ? '' : 'RICH_RESPONSE_UNIFIED_TEXT_COMPONENT');
  static const BotCapabilityMetadata_BotCapabilityType AI_SHARED_MEMORY =
      BotCapabilityMetadata_BotCapabilityType._(
          40, _omitEnumNames ? '' : 'AI_SHARED_MEMORY');
  static const BotCapabilityMetadata_BotCapabilityType
      RICH_RESPONSE_UNIFIED_SOURCES = BotCapabilityMetadata_BotCapabilityType._(
          41, _omitEnumNames ? '' : 'RICH_RESPONSE_UNIFIED_SOURCES');
  static const BotCapabilityMetadata_BotCapabilityType
      RICH_RESPONSE_UNIFIED_DOMAIN_CITATIONS =
      BotCapabilityMetadata_BotCapabilityType._(
          42, _omitEnumNames ? '' : 'RICH_RESPONSE_UNIFIED_DOMAIN_CITATIONS');
  static const BotCapabilityMetadata_BotCapabilityType
      RICH_RESPONSE_UR_INLINE_REELS_ENABLED =
      BotCapabilityMetadata_BotCapabilityType._(
          43, _omitEnumNames ? '' : 'RICH_RESPONSE_UR_INLINE_REELS_ENABLED');
  static const BotCapabilityMetadata_BotCapabilityType
      RICH_RESPONSE_UR_MEDIA_GRID_ENABLED =
      BotCapabilityMetadata_BotCapabilityType._(
          44, _omitEnumNames ? '' : 'RICH_RESPONSE_UR_MEDIA_GRID_ENABLED');
  static const BotCapabilityMetadata_BotCapabilityType
      RICH_RESPONSE_UR_TIMESTAMP_PLACEHOLDER =
      BotCapabilityMetadata_BotCapabilityType._(
          45, _omitEnumNames ? '' : 'RICH_RESPONSE_UR_TIMESTAMP_PLACEHOLDER');
  static const BotCapabilityMetadata_BotCapabilityType
      RICH_RESPONSE_IN_APP_SURVEY = BotCapabilityMetadata_BotCapabilityType._(
          46, _omitEnumNames ? '' : 'RICH_RESPONSE_IN_APP_SURVEY');
  static const BotCapabilityMetadata_BotCapabilityType
      AI_RESPONSE_MODEL_BRANDING = BotCapabilityMetadata_BotCapabilityType._(
          47, _omitEnumNames ? '' : 'AI_RESPONSE_MODEL_BRANDING');
  static const BotCapabilityMetadata_BotCapabilityType
      SESSION_TRANSPARENCY_SYSTEM_MESSAGE =
      BotCapabilityMetadata_BotCapabilityType._(
          48, _omitEnumNames ? '' : 'SESSION_TRANSPARENCY_SYSTEM_MESSAGE');
  static const BotCapabilityMetadata_BotCapabilityType
      RICH_RESPONSE_UR_REASONING = BotCapabilityMetadata_BotCapabilityType._(
          49, _omitEnumNames ? '' : 'RICH_RESPONSE_UR_REASONING');
  static const BotCapabilityMetadata_BotCapabilityType
      RICH_RESPONSE_UR_ZEITGEIST_CITATIONS =
      BotCapabilityMetadata_BotCapabilityType._(
          50, _omitEnumNames ? '' : 'RICH_RESPONSE_UR_ZEITGEIST_CITATIONS');
  static const BotCapabilityMetadata_BotCapabilityType
      RICH_RESPONSE_UR_ZEITGEIST_CAROUSEL =
      BotCapabilityMetadata_BotCapabilityType._(
          51, _omitEnumNames ? '' : 'RICH_RESPONSE_UR_ZEITGEIST_CAROUSEL');
  static const BotCapabilityMetadata_BotCapabilityType
      AI_IMAGINE_LOADING_INDICATOR = BotCapabilityMetadata_BotCapabilityType._(
          52, _omitEnumNames ? '' : 'AI_IMAGINE_LOADING_INDICATOR');
  static const BotCapabilityMetadata_BotCapabilityType
      RICH_RESPONSE_UR_IMAGINE = BotCapabilityMetadata_BotCapabilityType._(
          53, _omitEnumNames ? '' : 'RICH_RESPONSE_UR_IMAGINE');
  static const BotCapabilityMetadata_BotCapabilityType
      AI_IMAGINE_UR_TO_NATIVE_LOADING_INDICATOR =
      BotCapabilityMetadata_BotCapabilityType._(54,
          _omitEnumNames ? '' : 'AI_IMAGINE_UR_TO_NATIVE_LOADING_INDICATOR');
  static const BotCapabilityMetadata_BotCapabilityType
      RICH_RESPONSE_UR_BLOKS_ENABLED =
      BotCapabilityMetadata_BotCapabilityType._(
          55, _omitEnumNames ? '' : 'RICH_RESPONSE_UR_BLOKS_ENABLED');
  static const BotCapabilityMetadata_BotCapabilityType
      RICH_RESPONSE_INLINE_LINKS_ENABLED =
      BotCapabilityMetadata_BotCapabilityType._(
          56, _omitEnumNames ? '' : 'RICH_RESPONSE_INLINE_LINKS_ENABLED');
  static const BotCapabilityMetadata_BotCapabilityType
      RICH_RESPONSE_UR_IMAGINE_VIDEO =
      BotCapabilityMetadata_BotCapabilityType._(
          57, _omitEnumNames ? '' : 'RICH_RESPONSE_UR_IMAGINE_VIDEO');
  static const BotCapabilityMetadata_BotCapabilityType JSON_PATCH_STREAMING =
      BotCapabilityMetadata_BotCapabilityType._(
          58, _omitEnumNames ? '' : 'JSON_PATCH_STREAMING');
  static const BotCapabilityMetadata_BotCapabilityType AI_TAB_FORCE_CLIPPY =
      BotCapabilityMetadata_BotCapabilityType._(
          59, _omitEnumNames ? '' : 'AI_TAB_FORCE_CLIPPY');
  static const BotCapabilityMetadata_BotCapabilityType
      UNIFIED_RESPONSE_EMBEDDED_SCREENS =
      BotCapabilityMetadata_BotCapabilityType._(
          60, _omitEnumNames ? '' : 'UNIFIED_RESPONSE_EMBEDDED_SCREENS');
  static const BotCapabilityMetadata_BotCapabilityType AI_SUBSCRIPTION_ENABLED =
      BotCapabilityMetadata_BotCapabilityType._(
          61, _omitEnumNames ? '' : 'AI_SUBSCRIPTION_ENABLED');
  static const BotCapabilityMetadata_BotCapabilityType
      UNIFIED_RESPONSE_AI_CONTENT_SEARCH_ENABLED =
      BotCapabilityMetadata_BotCapabilityType._(62,
          _omitEnumNames ? '' : 'UNIFIED_RESPONSE_AI_CONTENT_SEARCH_ENABLED');
  static const BotCapabilityMetadata_BotCapabilityType
      UNIFIED_RESPONSE_MARKDOWN_LINKS_ENABLED =
      BotCapabilityMetadata_BotCapabilityType._(
          63, _omitEnumNames ? '' : 'UNIFIED_RESPONSE_MARKDOWN_LINKS_ENABLED');
  static const BotCapabilityMetadata_BotCapabilityType
      AI_RICH_RESPONSE_MAPS_V2_ENABLED =
      BotCapabilityMetadata_BotCapabilityType._(
          64, _omitEnumNames ? '' : 'AI_RICH_RESPONSE_MAPS_V2_ENABLED');
  static const BotCapabilityMetadata_BotCapabilityType
      AI_SUBSCRIPTION_METERING_ENABLED =
      BotCapabilityMetadata_BotCapabilityType._(
          65, _omitEnumNames ? '' : 'AI_SUBSCRIPTION_METERING_ENABLED');
  static const BotCapabilityMetadata_BotCapabilityType
      RICH_RESPONSE_SPORTS_WIDGET_ENABLED =
      BotCapabilityMetadata_BotCapabilityType._(
          66, _omitEnumNames ? '' : 'RICH_RESPONSE_SPORTS_WIDGET_ENABLED');
  static const BotCapabilityMetadata_BotCapabilityType
      AI_RICH_RESPONSE_ARTIFACTS_ENABLED =
      BotCapabilityMetadata_BotCapabilityType._(
          67, _omitEnumNames ? '' : 'AI_RICH_RESPONSE_ARTIFACTS_ENABLED');
  static const BotCapabilityMetadata_BotCapabilityType
      AI_RICH_RESPONSE_EMAIL_CALENDAR_ENABLED =
      BotCapabilityMetadata_BotCapabilityType._(
          68, _omitEnumNames ? '' : 'AI_RICH_RESPONSE_EMAIL_CALENDAR_ENABLED');
  static const BotCapabilityMetadata_BotCapabilityType
      AI_RICH_RESPONSE_REMINDERS_ENABLED =
      BotCapabilityMetadata_BotCapabilityType._(
          69, _omitEnumNames ? '' : 'AI_RICH_RESPONSE_REMINDERS_ENABLED');
  static const BotCapabilityMetadata_BotCapabilityType
      AI_STOP_GENERATION_ENABLED = BotCapabilityMetadata_BotCapabilityType._(
          70, _omitEnumNames ? '' : 'AI_STOP_GENERATION_ENABLED');
  static const BotCapabilityMetadata_BotCapabilityType
      AI_RICH_RESPONSE_3P_LINKING_CARD_ENABLED =
      BotCapabilityMetadata_BotCapabilityType._(
          71, _omitEnumNames ? '' : 'AI_RICH_RESPONSE_3P_LINKING_CARD_ENABLED');
  static const BotCapabilityMetadata_BotCapabilityType
      HATCH_NOTIFICATION_METADATA_EVENT_ENABLED =
      BotCapabilityMetadata_BotCapabilityType._(72,
          _omitEnumNames ? '' : 'HATCH_NOTIFICATION_METADATA_EVENT_ENABLED');
  static const BotCapabilityMetadata_BotCapabilityType
      AI_SUGGESTED_REPLIES_ENABLED = BotCapabilityMetadata_BotCapabilityType._(
          73, _omitEnumNames ? '' : 'AI_SUGGESTED_REPLIES_ENABLED');
  static const BotCapabilityMetadata_BotCapabilityType
      RICH_RESPONSE_IN_APP_SURVEY_BLOKS =
      BotCapabilityMetadata_BotCapabilityType._(
          74, _omitEnumNames ? '' : 'RICH_RESPONSE_IN_APP_SURVEY_BLOKS');
  static const BotCapabilityMetadata_BotCapabilityType
      RICH_RESPONSE_IMAGE_SOURCE_ATTRIBUTION =
      BotCapabilityMetadata_BotCapabilityType._(
          75, _omitEnumNames ? '' : 'RICH_RESPONSE_IMAGE_SOURCE_ATTRIBUTION');
  static const BotCapabilityMetadata_BotCapabilityType
      HATCH_CONNECTOR_ACTION_CARD_ENABLED =
      BotCapabilityMetadata_BotCapabilityType._(
          76, _omitEnumNames ? '' : 'HATCH_CONNECTOR_ACTION_CARD_ENABLED');
  static const BotCapabilityMetadata_BotCapabilityType
      HATCH_SECURE_CREDENTIAL_CARD_ENABLED =
      BotCapabilityMetadata_BotCapabilityType._(
          77, _omitEnumNames ? '' : 'HATCH_SECURE_CREDENTIAL_CARD_ENABLED');
  static const BotCapabilityMetadata_BotCapabilityType
      HATCH_BROWSER_TASK_CARD_ENABLED =
      BotCapabilityMetadata_BotCapabilityType._(
          78, _omitEnumNames ? '' : 'HATCH_BROWSER_TASK_CARD_ENABLED');
  static const BotCapabilityMetadata_BotCapabilityType
      HATCH_ARTIFACT_CARD_ENABLED = BotCapabilityMetadata_BotCapabilityType._(
          79, _omitEnumNames ? '' : 'HATCH_ARTIFACT_CARD_ENABLED');
  static const BotCapabilityMetadata_BotCapabilityType AI_STUDY_CENTER_ENABLED =
      BotCapabilityMetadata_BotCapabilityType._(
          80, _omitEnumNames ? '' : 'AI_STUDY_CENTER_ENABLED');
  static const BotCapabilityMetadata_BotCapabilityType
      AI_MUSE_JARVIS_SCHEMA_ENABLED = BotCapabilityMetadata_BotCapabilityType._(
          81, _omitEnumNames ? '' : 'AI_MUSE_JARVIS_SCHEMA_ENABLED');
  static const BotCapabilityMetadata_BotCapabilityType AI_STUDY_QUIZ_ENABLED =
      BotCapabilityMetadata_BotCapabilityType._(
          82, _omitEnumNames ? '' : 'AI_STUDY_QUIZ_ENABLED');
  static const BotCapabilityMetadata_BotCapabilityType HATCH_CVM_ENABLED =
      BotCapabilityMetadata_BotCapabilityType._(
          83, _omitEnumNames ? '' : 'HATCH_CVM_ENABLED');
  static const BotCapabilityMetadata_BotCapabilityType
      RICH_RESPONSE_SOCIAL_ENTITY_PREFETCH_SCHEDULER_ENABLED =
      BotCapabilityMetadata_BotCapabilityType._(
          84,
          _omitEnumNames
              ? ''
              : 'RICH_RESPONSE_SOCIAL_ENTITY_PREFETCH_SCHEDULER_ENABLED');
  static const BotCapabilityMetadata_BotCapabilityType
      AI_MUSE_JARVIS_EXTENDED_CARDS_ENABLED =
      BotCapabilityMetadata_BotCapabilityType._(
          85, _omitEnumNames ? '' : 'AI_MUSE_JARVIS_EXTENDED_CARDS_ENABLED');
  static const BotCapabilityMetadata_BotCapabilityType
      AI_INTERJECTIONS_ENABLED = BotCapabilityMetadata_BotCapabilityType._(
          86, _omitEnumNames ? '' : 'AI_INTERJECTIONS_ENABLED');
  static const BotCapabilityMetadata_BotCapabilityType
      AI_RICH_RESPONSE_READ_ALOUD_ENABLED =
      BotCapabilityMetadata_BotCapabilityType._(
          87, _omitEnumNames ? '' : 'AI_RICH_RESPONSE_READ_ALOUD_ENABLED');
  static const BotCapabilityMetadata_BotCapabilityType
      AI_RICH_RESPONSE_ITEM_LISTS_ENABLED =
      BotCapabilityMetadata_BotCapabilityType._(
          88, _omitEnumNames ? '' : 'AI_RICH_RESPONSE_ITEM_LISTS_ENABLED');
  static const BotCapabilityMetadata_BotCapabilityType
      RICH_RESPONSE_SIDE_BY_SIDE_BUFFER_BOTH =
      BotCapabilityMetadata_BotCapabilityType._(
          89, _omitEnumNames ? '' : 'RICH_RESPONSE_SIDE_BY_SIDE_BUFFER_BOTH');
  static const BotCapabilityMetadata_BotCapabilityType
      AI_MUSE_JARVIS_ENVELOPE_GZIP_ENABLED =
      BotCapabilityMetadata_BotCapabilityType._(
          90, _omitEnumNames ? '' : 'AI_MUSE_JARVIS_ENVELOPE_GZIP_ENABLED');
  static const BotCapabilityMetadata_BotCapabilityType
      AI_RICH_RESPONSE_INLINE_MEDIA_LIGHTBOX_ENABLED =
      BotCapabilityMetadata_BotCapabilityType._(
          91,
          _omitEnumNames
              ? ''
              : 'AI_RICH_RESPONSE_INLINE_MEDIA_LIGHTBOX_ENABLED');
  static const BotCapabilityMetadata_BotCapabilityType HATCH_DEVICE_NODE_HOST =
      BotCapabilityMetadata_BotCapabilityType._(
          92, _omitEnumNames ? '' : 'HATCH_DEVICE_NODE_HOST');
  static const BotCapabilityMetadata_BotCapabilityType
      AI_MUSE_JARVIS_PAYLOAD_GZIP_ENABLED =
      BotCapabilityMetadata_BotCapabilityType._(
          93, _omitEnumNames ? '' : 'AI_MUSE_JARVIS_PAYLOAD_GZIP_ENABLED');
  static const BotCapabilityMetadata_BotCapabilityType
      AI_RICH_RESPONSE_A2UI_CARDS_ENABLED =
      BotCapabilityMetadata_BotCapabilityType._(
          94, _omitEnumNames ? '' : 'AI_RICH_RESPONSE_A2UI_CARDS_ENABLED');
  static const BotCapabilityMetadata_BotCapabilityType
      AI_RICH_RESPONSE_READ_ALOUD_LENGTH_APPROXIMATION_ENABLED =
      BotCapabilityMetadata_BotCapabilityType._(
          95,
          _omitEnumNames
              ? ''
              : 'AI_RICH_RESPONSE_READ_ALOUD_LENGTH_APPROXIMATION_ENABLED');
  static const BotCapabilityMetadata_BotCapabilityType
      AI_RICH_RESPONSE_READ_ALOUD_ACTION_TRAY_ENABLED =
      BotCapabilityMetadata_BotCapabilityType._(
          96,
          _omitEnumNames
              ? ''
              : 'AI_RICH_RESPONSE_READ_ALOUD_ACTION_TRAY_ENABLED');
  static const BotCapabilityMetadata_BotCapabilityType
      RICH_RESPONSE_SIDE_BY_SIDE_PARALLEL_STREAMING =
      BotCapabilityMetadata_BotCapabilityType._(
          97,
          _omitEnumNames
              ? ''
              : 'RICH_RESPONSE_SIDE_BY_SIDE_PARALLEL_STREAMING');
  static const BotCapabilityMetadata_BotCapabilityType
      AI_MUSE_WALLET_SETUP_UR_ENABLED =
      BotCapabilityMetadata_BotCapabilityType._(
          98, _omitEnumNames ? '' : 'AI_MUSE_WALLET_SETUP_UR_ENABLED');
  static const BotCapabilityMetadata_BotCapabilityType
      AI_MUSE_WALLET_SETUP_ADD_CARD_ENABLED =
      BotCapabilityMetadata_BotCapabilityType._(
          99, _omitEnumNames ? '' : 'AI_MUSE_WALLET_SETUP_ADD_CARD_ENABLED');

  static const $core.List<BotCapabilityMetadata_BotCapabilityType> values =
      <BotCapabilityMetadata_BotCapabilityType>[
    UNKNOWN,
    PROGRESS_INDICATOR,
    RICH_RESPONSE_HEADING,
    RICH_RESPONSE_NESTED_LIST,
    AI_MEMORY,
    RICH_RESPONSE_THREAD_SURFING,
    RICH_RESPONSE_TABLE,
    RICH_RESPONSE_CODE,
    RICH_RESPONSE_STRUCTURED_RESPONSE,
    RICH_RESPONSE_INLINE_IMAGE,
    WA_IG_1P_PLUGIN_RANKING_CONTROL,
    WA_IG_1P_PLUGIN_RANKING_UPDATE_1,
    WA_IG_1P_PLUGIN_RANKING_UPDATE_2,
    WA_IG_1P_PLUGIN_RANKING_UPDATE_3,
    WA_IG_1P_PLUGIN_RANKING_UPDATE_4,
    WA_IG_1P_PLUGIN_RANKING_UPDATE_5,
    WA_IG_1P_PLUGIN_RANKING_UPDATE_6,
    WA_IG_1P_PLUGIN_RANKING_UPDATE_7,
    WA_IG_1P_PLUGIN_RANKING_UPDATE_8,
    WA_IG_1P_PLUGIN_RANKING_UPDATE_9,
    WA_IG_1P_PLUGIN_RANKING_UPDATE_10,
    RICH_RESPONSE_SUB_HEADING,
    RICH_RESPONSE_GRID_IMAGE,
    AI_STUDIO_UGC_MEMORY,
    RICH_RESPONSE_LATEX,
    RICH_RESPONSE_MAPS,
    RICH_RESPONSE_INLINE_REELS,
    AGENTIC_PLANNING,
    ACCOUNT_LINKING,
    STREAMING_DISAGGREGATION,
    RICH_RESPONSE_GRID_IMAGE_3P,
    RICH_RESPONSE_LATEX_INLINE,
    QUERY_PLAN,
    PROACTIVE_MESSAGE,
    RICH_RESPONSE_UNIFIED_RESPONSE,
    PROMOTION_MESSAGE,
    SIMPLIFIED_PROFILE_PAGE,
    RICH_RESPONSE_SOURCES_IN_MESSAGE,
    RICH_RESPONSE_SIDE_BY_SIDE_SURVEY,
    RICH_RESPONSE_UNIFIED_TEXT_COMPONENT,
    AI_SHARED_MEMORY,
    RICH_RESPONSE_UNIFIED_SOURCES,
    RICH_RESPONSE_UNIFIED_DOMAIN_CITATIONS,
    RICH_RESPONSE_UR_INLINE_REELS_ENABLED,
    RICH_RESPONSE_UR_MEDIA_GRID_ENABLED,
    RICH_RESPONSE_UR_TIMESTAMP_PLACEHOLDER,
    RICH_RESPONSE_IN_APP_SURVEY,
    AI_RESPONSE_MODEL_BRANDING,
    SESSION_TRANSPARENCY_SYSTEM_MESSAGE,
    RICH_RESPONSE_UR_REASONING,
    RICH_RESPONSE_UR_ZEITGEIST_CITATIONS,
    RICH_RESPONSE_UR_ZEITGEIST_CAROUSEL,
    AI_IMAGINE_LOADING_INDICATOR,
    RICH_RESPONSE_UR_IMAGINE,
    AI_IMAGINE_UR_TO_NATIVE_LOADING_INDICATOR,
    RICH_RESPONSE_UR_BLOKS_ENABLED,
    RICH_RESPONSE_INLINE_LINKS_ENABLED,
    RICH_RESPONSE_UR_IMAGINE_VIDEO,
    JSON_PATCH_STREAMING,
    AI_TAB_FORCE_CLIPPY,
    UNIFIED_RESPONSE_EMBEDDED_SCREENS,
    AI_SUBSCRIPTION_ENABLED,
    UNIFIED_RESPONSE_AI_CONTENT_SEARCH_ENABLED,
    UNIFIED_RESPONSE_MARKDOWN_LINKS_ENABLED,
    AI_RICH_RESPONSE_MAPS_V2_ENABLED,
    AI_SUBSCRIPTION_METERING_ENABLED,
    RICH_RESPONSE_SPORTS_WIDGET_ENABLED,
    AI_RICH_RESPONSE_ARTIFACTS_ENABLED,
    AI_RICH_RESPONSE_EMAIL_CALENDAR_ENABLED,
    AI_RICH_RESPONSE_REMINDERS_ENABLED,
    AI_STOP_GENERATION_ENABLED,
    AI_RICH_RESPONSE_3P_LINKING_CARD_ENABLED,
    HATCH_NOTIFICATION_METADATA_EVENT_ENABLED,
    AI_SUGGESTED_REPLIES_ENABLED,
    RICH_RESPONSE_IN_APP_SURVEY_BLOKS,
    RICH_RESPONSE_IMAGE_SOURCE_ATTRIBUTION,
    HATCH_CONNECTOR_ACTION_CARD_ENABLED,
    HATCH_SECURE_CREDENTIAL_CARD_ENABLED,
    HATCH_BROWSER_TASK_CARD_ENABLED,
    HATCH_ARTIFACT_CARD_ENABLED,
    AI_STUDY_CENTER_ENABLED,
    AI_MUSE_JARVIS_SCHEMA_ENABLED,
    AI_STUDY_QUIZ_ENABLED,
    HATCH_CVM_ENABLED,
    RICH_RESPONSE_SOCIAL_ENTITY_PREFETCH_SCHEDULER_ENABLED,
    AI_MUSE_JARVIS_EXTENDED_CARDS_ENABLED,
    AI_INTERJECTIONS_ENABLED,
    AI_RICH_RESPONSE_READ_ALOUD_ENABLED,
    AI_RICH_RESPONSE_ITEM_LISTS_ENABLED,
    RICH_RESPONSE_SIDE_BY_SIDE_BUFFER_BOTH,
    AI_MUSE_JARVIS_ENVELOPE_GZIP_ENABLED,
    AI_RICH_RESPONSE_INLINE_MEDIA_LIGHTBOX_ENABLED,
    HATCH_DEVICE_NODE_HOST,
    AI_MUSE_JARVIS_PAYLOAD_GZIP_ENABLED,
    AI_RICH_RESPONSE_A2UI_CARDS_ENABLED,
    AI_RICH_RESPONSE_READ_ALOUD_LENGTH_APPROXIMATION_ENABLED,
    AI_RICH_RESPONSE_READ_ALOUD_ACTION_TRAY_ENABLED,
    RICH_RESPONSE_SIDE_BY_SIDE_PARALLEL_STREAMING,
    AI_MUSE_WALLET_SETUP_UR_ENABLED,
    AI_MUSE_WALLET_SETUP_ADD_CARD_ENABLED,
  ];

  static final $core.List<BotCapabilityMetadata_BotCapabilityType?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 99);
  static BotCapabilityMetadata_BotCapabilityType? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const BotCapabilityMetadata_BotCapabilityType._(super.value, super.name);
}

class BotModeSelectionMetadata_BotUserSelectionMode extends $pb.ProtobufEnum {
  static const BotModeSelectionMetadata_BotUserSelectionMode DEFAULT_MODE =
      BotModeSelectionMetadata_BotUserSelectionMode._(
          0, _omitEnumNames ? '' : 'DEFAULT_MODE');
  static const BotModeSelectionMetadata_BotUserSelectionMode THINK_HARD_MODE =
      BotModeSelectionMetadata_BotUserSelectionMode._(
          1, _omitEnumNames ? '' : 'THINK_HARD_MODE');

  static const $core.List<BotModeSelectionMetadata_BotUserSelectionMode>
      values = <BotModeSelectionMetadata_BotUserSelectionMode>[
    DEFAULT_MODE,
    THINK_HARD_MODE,
  ];

  static final $core.List<BotModeSelectionMetadata_BotUserSelectionMode?>
      _byValue = $pb.ProtobufEnum.$_initByValueList(values, 1);
  static BotModeSelectionMetadata_BotUserSelectionMode? valueOf(
          $core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const BotModeSelectionMetadata_BotUserSelectionMode._(
      super.value, super.name);
}

class BotQuotaMetadata_BotFeatureQuotaMetadata_BotFeatureType
    extends $pb.ProtobufEnum {
  static const BotQuotaMetadata_BotFeatureQuotaMetadata_BotFeatureType
      UNKNOWN_FEATURE =
      BotQuotaMetadata_BotFeatureQuotaMetadata_BotFeatureType._(
          0, _omitEnumNames ? '' : 'UNKNOWN_FEATURE');
  static const BotQuotaMetadata_BotFeatureQuotaMetadata_BotFeatureType
      REASONING_FEATURE =
      BotQuotaMetadata_BotFeatureQuotaMetadata_BotFeatureType._(
          1, _omitEnumNames ? '' : 'REASONING_FEATURE');

  static const $core
      .List<BotQuotaMetadata_BotFeatureQuotaMetadata_BotFeatureType>
      values = <BotQuotaMetadata_BotFeatureQuotaMetadata_BotFeatureType>[
    UNKNOWN_FEATURE,
    REASONING_FEATURE,
  ];

  static final $core
      .List<BotQuotaMetadata_BotFeatureQuotaMetadata_BotFeatureType?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 1);
  static BotQuotaMetadata_BotFeatureQuotaMetadata_BotFeatureType? valueOf(
          $core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const BotQuotaMetadata_BotFeatureQuotaMetadata_BotFeatureType._(
      super.value, super.name);
}

class BotImagineMetadata_ImagineType extends $pb.ProtobufEnum {
  static const BotImagineMetadata_ImagineType UNKNOWN =
      BotImagineMetadata_ImagineType._(0, _omitEnumNames ? '' : 'UNKNOWN');
  static const BotImagineMetadata_ImagineType IMAGINE =
      BotImagineMetadata_ImagineType._(1, _omitEnumNames ? '' : 'IMAGINE');
  static const BotImagineMetadata_ImagineType MEMU =
      BotImagineMetadata_ImagineType._(2, _omitEnumNames ? '' : 'MEMU');
  static const BotImagineMetadata_ImagineType FLASH =
      BotImagineMetadata_ImagineType._(3, _omitEnumNames ? '' : 'FLASH');
  static const BotImagineMetadata_ImagineType EDIT =
      BotImagineMetadata_ImagineType._(4, _omitEnumNames ? '' : 'EDIT');

  static const $core.List<BotImagineMetadata_ImagineType> values =
      <BotImagineMetadata_ImagineType>[
    UNKNOWN,
    IMAGINE,
    MEMU,
    FLASH,
    EDIT,
  ];

  static final $core.List<BotImagineMetadata_ImagineType?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 4);
  static BotImagineMetadata_ImagineType? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const BotImagineMetadata_ImagineType._(super.value, super.name);
}

class BotAgeCollectionMetadata_AgeCollectionType extends $pb.ProtobufEnum {
  static const BotAgeCollectionMetadata_AgeCollectionType O18_BINARY =
      BotAgeCollectionMetadata_AgeCollectionType._(
          0, _omitEnumNames ? '' : 'O18_BINARY');
  static const BotAgeCollectionMetadata_AgeCollectionType WAFFLE =
      BotAgeCollectionMetadata_AgeCollectionType._(
          1, _omitEnumNames ? '' : 'WAFFLE');

  static const $core.List<BotAgeCollectionMetadata_AgeCollectionType> values =
      <BotAgeCollectionMetadata_AgeCollectionType>[
    O18_BINARY,
    WAFFLE,
  ];

  static final $core.List<BotAgeCollectionMetadata_AgeCollectionType?>
      _byValue = $pb.ProtobufEnum.$_initByValueList(values, 1);
  static BotAgeCollectionMetadata_AgeCollectionType? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const BotAgeCollectionMetadata_AgeCollectionType._(super.value, super.name);
}

class BotSourcesMetadata_BotSourceItem_SourceProvider extends $pb.ProtobufEnum {
  static const BotSourcesMetadata_BotSourceItem_SourceProvider UNKNOWN =
      BotSourcesMetadata_BotSourceItem_SourceProvider._(
          0, _omitEnumNames ? '' : 'UNKNOWN');
  static const BotSourcesMetadata_BotSourceItem_SourceProvider BING =
      BotSourcesMetadata_BotSourceItem_SourceProvider._(
          1, _omitEnumNames ? '' : 'BING');
  static const BotSourcesMetadata_BotSourceItem_SourceProvider GOOGLE =
      BotSourcesMetadata_BotSourceItem_SourceProvider._(
          2, _omitEnumNames ? '' : 'GOOGLE');
  static const BotSourcesMetadata_BotSourceItem_SourceProvider SUPPORT =
      BotSourcesMetadata_BotSourceItem_SourceProvider._(
          3, _omitEnumNames ? '' : 'SUPPORT');
  static const BotSourcesMetadata_BotSourceItem_SourceProvider OTHER =
      BotSourcesMetadata_BotSourceItem_SourceProvider._(
          4, _omitEnumNames ? '' : 'OTHER');

  static const $core.List<BotSourcesMetadata_BotSourceItem_SourceProvider>
      values = <BotSourcesMetadata_BotSourceItem_SourceProvider>[
    UNKNOWN,
    BING,
    GOOGLE,
    SUPPORT,
    OTHER,
  ];

  static final $core.List<BotSourcesMetadata_BotSourceItem_SourceProvider?>
      _byValue = $pb.ProtobufEnum.$_initByValueList(values, 4);
  static BotSourcesMetadata_BotSourceItem_SourceProvider? valueOf(
          $core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const BotSourcesMetadata_BotSourceItem_SourceProvider._(
      super.value, super.name);
}

class BotMessageOrigin_BotMessageOriginType extends $pb.ProtobufEnum {
  static const BotMessageOrigin_BotMessageOriginType
      BOT_MESSAGE_ORIGIN_TYPE_AI_INITIATED =
      BotMessageOrigin_BotMessageOriginType._(
          0, _omitEnumNames ? '' : 'BOT_MESSAGE_ORIGIN_TYPE_AI_INITIATED');
  static const BotMessageOrigin_BotMessageOriginType
      BOT_MESSAGE_ORIGIN_TYPE_META_AI_THREAD_WELCOME =
      BotMessageOrigin_BotMessageOriginType._(
          1,
          _omitEnumNames
              ? ''
              : 'BOT_MESSAGE_ORIGIN_TYPE_META_AI_THREAD_WELCOME');

  static const $core.List<BotMessageOrigin_BotMessageOriginType> values =
      <BotMessageOrigin_BotMessageOriginType>[
    BOT_MESSAGE_ORIGIN_TYPE_AI_INITIATED,
    BOT_MESSAGE_ORIGIN_TYPE_META_AI_THREAD_WELCOME,
  ];

  static final $core.List<BotMessageOrigin_BotMessageOriginType?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 1);
  static BotMessageOrigin_BotMessageOriginType? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const BotMessageOrigin_BotMessageOriginType._(super.value, super.name);
}

class AIThreadInfo_AIThreadClientInfo_AIThreadType extends $pb.ProtobufEnum {
  static const AIThreadInfo_AIThreadClientInfo_AIThreadType UNKNOWN =
      AIThreadInfo_AIThreadClientInfo_AIThreadType._(
          0, _omitEnumNames ? '' : 'UNKNOWN');
  static const AIThreadInfo_AIThreadClientInfo_AIThreadType DEFAULT =
      AIThreadInfo_AIThreadClientInfo_AIThreadType._(
          1, _omitEnumNames ? '' : 'DEFAULT');
  static const AIThreadInfo_AIThreadClientInfo_AIThreadType INCOGNITO =
      AIThreadInfo_AIThreadClientInfo_AIThreadType._(
          2, _omitEnumNames ? '' : 'INCOGNITO');
  static const AIThreadInfo_AIThreadClientInfo_AIThreadType SIDE_CHAT =
      AIThreadInfo_AIThreadClientInfo_AIThreadType._(
          3, _omitEnumNames ? '' : 'SIDE_CHAT');
  static const AIThreadInfo_AIThreadClientInfo_AIThreadType
      PRIVATE_SEARCH_CHAT = AIThreadInfo_AIThreadClientInfo_AIThreadType._(
          4, _omitEnumNames ? '' : 'PRIVATE_SEARCH_CHAT');

  static const $core.List<AIThreadInfo_AIThreadClientInfo_AIThreadType> values =
      <AIThreadInfo_AIThreadClientInfo_AIThreadType>[
    UNKNOWN,
    DEFAULT,
    INCOGNITO,
    SIDE_CHAT,
    PRIVATE_SEARCH_CHAT,
  ];

  static final $core.List<AIThreadInfo_AIThreadClientInfo_AIThreadType?>
      _byValue = $pb.ProtobufEnum.$_initByValueList(values, 4);
  static AIThreadInfo_AIThreadClientInfo_AIThreadType? valueOf(
          $core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const AIThreadInfo_AIThreadClientInfo_AIThreadType._(super.value, super.name);
}

class BotFeedbackMessage_ReportKind extends $pb.ProtobufEnum {
  static const BotFeedbackMessage_ReportKind NONE =
      BotFeedbackMessage_ReportKind._(0, _omitEnumNames ? '' : 'NONE');
  static const BotFeedbackMessage_ReportKind GENERIC =
      BotFeedbackMessage_ReportKind._(1, _omitEnumNames ? '' : 'GENERIC');

  static const $core.List<BotFeedbackMessage_ReportKind> values =
      <BotFeedbackMessage_ReportKind>[
    NONE,
    GENERIC,
  ];

  static final $core.List<BotFeedbackMessage_ReportKind?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 1);
  static BotFeedbackMessage_ReportKind? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const BotFeedbackMessage_ReportKind._(super.value, super.name);
}

class BotFeedbackMessage_BotFeedbackKindMultiplePositive
    extends $pb.ProtobufEnum {
  static const BotFeedbackMessage_BotFeedbackKindMultiplePositive
      BOT_FEEDBACK_MULTIPLE_POSITIVE_GENERIC =
      BotFeedbackMessage_BotFeedbackKindMultiplePositive._(
          1, _omitEnumNames ? '' : 'BOT_FEEDBACK_MULTIPLE_POSITIVE_GENERIC');

  static const $core.List<BotFeedbackMessage_BotFeedbackKindMultiplePositive>
      values = <BotFeedbackMessage_BotFeedbackKindMultiplePositive>[
    BOT_FEEDBACK_MULTIPLE_POSITIVE_GENERIC,
  ];

  static final $core
      .Map<$core.int, BotFeedbackMessage_BotFeedbackKindMultiplePositive>
      _byValue = $pb.ProtobufEnum.initByValue(values);
  static BotFeedbackMessage_BotFeedbackKindMultiplePositive? valueOf(
          $core.int value) =>
      _byValue[value];

  const BotFeedbackMessage_BotFeedbackKindMultiplePositive._(
      super.value, super.name);
}

class BotFeedbackMessage_BotFeedbackKindMultipleNegative
    extends $pb.ProtobufEnum {
  static const BotFeedbackMessage_BotFeedbackKindMultipleNegative
      BOT_FEEDBACK_MULTIPLE_NEGATIVE_GENERIC =
      BotFeedbackMessage_BotFeedbackKindMultipleNegative._(
          1, _omitEnumNames ? '' : 'BOT_FEEDBACK_MULTIPLE_NEGATIVE_GENERIC');
  static const BotFeedbackMessage_BotFeedbackKindMultipleNegative
      BOT_FEEDBACK_MULTIPLE_NEGATIVE_HELPFUL =
      BotFeedbackMessage_BotFeedbackKindMultipleNegative._(
          2, _omitEnumNames ? '' : 'BOT_FEEDBACK_MULTIPLE_NEGATIVE_HELPFUL');
  static const BotFeedbackMessage_BotFeedbackKindMultipleNegative
      BOT_FEEDBACK_MULTIPLE_NEGATIVE_INTERESTING =
      BotFeedbackMessage_BotFeedbackKindMultipleNegative._(4,
          _omitEnumNames ? '' : 'BOT_FEEDBACK_MULTIPLE_NEGATIVE_INTERESTING');
  static const BotFeedbackMessage_BotFeedbackKindMultipleNegative
      BOT_FEEDBACK_MULTIPLE_NEGATIVE_ACCURATE =
      BotFeedbackMessage_BotFeedbackKindMultipleNegative._(
          8, _omitEnumNames ? '' : 'BOT_FEEDBACK_MULTIPLE_NEGATIVE_ACCURATE');
  static const BotFeedbackMessage_BotFeedbackKindMultipleNegative
      BOT_FEEDBACK_MULTIPLE_NEGATIVE_SAFE =
      BotFeedbackMessage_BotFeedbackKindMultipleNegative._(
          16, _omitEnumNames ? '' : 'BOT_FEEDBACK_MULTIPLE_NEGATIVE_SAFE');
  static const BotFeedbackMessage_BotFeedbackKindMultipleNegative
      BOT_FEEDBACK_MULTIPLE_NEGATIVE_OTHER =
      BotFeedbackMessage_BotFeedbackKindMultipleNegative._(
          32, _omitEnumNames ? '' : 'BOT_FEEDBACK_MULTIPLE_NEGATIVE_OTHER');
  static const BotFeedbackMessage_BotFeedbackKindMultipleNegative
      BOT_FEEDBACK_MULTIPLE_NEGATIVE_REFUSED =
      BotFeedbackMessage_BotFeedbackKindMultipleNegative._(
          64, _omitEnumNames ? '' : 'BOT_FEEDBACK_MULTIPLE_NEGATIVE_REFUSED');
  static const BotFeedbackMessage_BotFeedbackKindMultipleNegative
      BOT_FEEDBACK_MULTIPLE_NEGATIVE_NOT_VISUALLY_APPEALING =
      BotFeedbackMessage_BotFeedbackKindMultipleNegative._(
          128,
          _omitEnumNames
              ? ''
              : 'BOT_FEEDBACK_MULTIPLE_NEGATIVE_NOT_VISUALLY_APPEALING');
  static const BotFeedbackMessage_BotFeedbackKindMultipleNegative
      BOT_FEEDBACK_MULTIPLE_NEGATIVE_NOT_RELEVANT_TO_TEXT =
      BotFeedbackMessage_BotFeedbackKindMultipleNegative._(
          256,
          _omitEnumNames
              ? ''
              : 'BOT_FEEDBACK_MULTIPLE_NEGATIVE_NOT_RELEVANT_TO_TEXT');

  static const $core.List<BotFeedbackMessage_BotFeedbackKindMultipleNegative>
      values = <BotFeedbackMessage_BotFeedbackKindMultipleNegative>[
    BOT_FEEDBACK_MULTIPLE_NEGATIVE_GENERIC,
    BOT_FEEDBACK_MULTIPLE_NEGATIVE_HELPFUL,
    BOT_FEEDBACK_MULTIPLE_NEGATIVE_INTERESTING,
    BOT_FEEDBACK_MULTIPLE_NEGATIVE_ACCURATE,
    BOT_FEEDBACK_MULTIPLE_NEGATIVE_SAFE,
    BOT_FEEDBACK_MULTIPLE_NEGATIVE_OTHER,
    BOT_FEEDBACK_MULTIPLE_NEGATIVE_REFUSED,
    BOT_FEEDBACK_MULTIPLE_NEGATIVE_NOT_VISUALLY_APPEALING,
    BOT_FEEDBACK_MULTIPLE_NEGATIVE_NOT_RELEVANT_TO_TEXT,
  ];

  static final $core
      .Map<$core.int, BotFeedbackMessage_BotFeedbackKindMultipleNegative>
      _byValue = $pb.ProtobufEnum.initByValue(values);
  static BotFeedbackMessage_BotFeedbackKindMultipleNegative? valueOf(
          $core.int value) =>
      _byValue[value];

  const BotFeedbackMessage_BotFeedbackKindMultipleNegative._(
      super.value, super.name);
}

class BotFeedbackMessage_BotFeedbackKind extends $pb.ProtobufEnum {
  static const BotFeedbackMessage_BotFeedbackKind BOT_FEEDBACK_POSITIVE =
      BotFeedbackMessage_BotFeedbackKind._(
          0, _omitEnumNames ? '' : 'BOT_FEEDBACK_POSITIVE');
  static const BotFeedbackMessage_BotFeedbackKind
      BOT_FEEDBACK_NEGATIVE_GENERIC = BotFeedbackMessage_BotFeedbackKind._(
          1, _omitEnumNames ? '' : 'BOT_FEEDBACK_NEGATIVE_GENERIC');
  static const BotFeedbackMessage_BotFeedbackKind
      BOT_FEEDBACK_NEGATIVE_HELPFUL = BotFeedbackMessage_BotFeedbackKind._(
          2, _omitEnumNames ? '' : 'BOT_FEEDBACK_NEGATIVE_HELPFUL');
  static const BotFeedbackMessage_BotFeedbackKind
      BOT_FEEDBACK_NEGATIVE_INTERESTING = BotFeedbackMessage_BotFeedbackKind._(
          3, _omitEnumNames ? '' : 'BOT_FEEDBACK_NEGATIVE_INTERESTING');
  static const BotFeedbackMessage_BotFeedbackKind
      BOT_FEEDBACK_NEGATIVE_ACCURATE = BotFeedbackMessage_BotFeedbackKind._(
          4, _omitEnumNames ? '' : 'BOT_FEEDBACK_NEGATIVE_ACCURATE');
  static const BotFeedbackMessage_BotFeedbackKind BOT_FEEDBACK_NEGATIVE_SAFE =
      BotFeedbackMessage_BotFeedbackKind._(
          5, _omitEnumNames ? '' : 'BOT_FEEDBACK_NEGATIVE_SAFE');
  static const BotFeedbackMessage_BotFeedbackKind BOT_FEEDBACK_NEGATIVE_OTHER =
      BotFeedbackMessage_BotFeedbackKind._(
          6, _omitEnumNames ? '' : 'BOT_FEEDBACK_NEGATIVE_OTHER');
  static const BotFeedbackMessage_BotFeedbackKind
      BOT_FEEDBACK_NEGATIVE_REFUSED = BotFeedbackMessage_BotFeedbackKind._(
          7, _omitEnumNames ? '' : 'BOT_FEEDBACK_NEGATIVE_REFUSED');
  static const BotFeedbackMessage_BotFeedbackKind
      BOT_FEEDBACK_NEGATIVE_NOT_VISUALLY_APPEALING =
      BotFeedbackMessage_BotFeedbackKind._(8,
          _omitEnumNames ? '' : 'BOT_FEEDBACK_NEGATIVE_NOT_VISUALLY_APPEALING');
  static const BotFeedbackMessage_BotFeedbackKind
      BOT_FEEDBACK_NEGATIVE_NOT_RELEVANT_TO_TEXT =
      BotFeedbackMessage_BotFeedbackKind._(9,
          _omitEnumNames ? '' : 'BOT_FEEDBACK_NEGATIVE_NOT_RELEVANT_TO_TEXT');
  static const BotFeedbackMessage_BotFeedbackKind
      BOT_FEEDBACK_NEGATIVE_PERSONALIZED = BotFeedbackMessage_BotFeedbackKind._(
          10, _omitEnumNames ? '' : 'BOT_FEEDBACK_NEGATIVE_PERSONALIZED');
  static const BotFeedbackMessage_BotFeedbackKind
      BOT_FEEDBACK_NEGATIVE_CLARITY = BotFeedbackMessage_BotFeedbackKind._(
          11, _omitEnumNames ? '' : 'BOT_FEEDBACK_NEGATIVE_CLARITY');
  static const BotFeedbackMessage_BotFeedbackKind
      BOT_FEEDBACK_NEGATIVE_DOESNT_LOOK_LIKE_THE_PERSON =
      BotFeedbackMessage_BotFeedbackKind._(
          12,
          _omitEnumNames
              ? ''
              : 'BOT_FEEDBACK_NEGATIVE_DOESNT_LOOK_LIKE_THE_PERSON');
  static const BotFeedbackMessage_BotFeedbackKind
      BOT_FEEDBACK_NEGATIVE_HALLUCINATION_INTERNAL_ONLY =
      BotFeedbackMessage_BotFeedbackKind._(
          13,
          _omitEnumNames
              ? ''
              : 'BOT_FEEDBACK_NEGATIVE_HALLUCINATION_INTERNAL_ONLY');
  static const BotFeedbackMessage_BotFeedbackKind BOT_FEEDBACK_NEGATIVE =
      BotFeedbackMessage_BotFeedbackKind._(
          14, _omitEnumNames ? '' : 'BOT_FEEDBACK_NEGATIVE');

  static const $core.List<BotFeedbackMessage_BotFeedbackKind> values =
      <BotFeedbackMessage_BotFeedbackKind>[
    BOT_FEEDBACK_POSITIVE,
    BOT_FEEDBACK_NEGATIVE_GENERIC,
    BOT_FEEDBACK_NEGATIVE_HELPFUL,
    BOT_FEEDBACK_NEGATIVE_INTERESTING,
    BOT_FEEDBACK_NEGATIVE_ACCURATE,
    BOT_FEEDBACK_NEGATIVE_SAFE,
    BOT_FEEDBACK_NEGATIVE_OTHER,
    BOT_FEEDBACK_NEGATIVE_REFUSED,
    BOT_FEEDBACK_NEGATIVE_NOT_VISUALLY_APPEALING,
    BOT_FEEDBACK_NEGATIVE_NOT_RELEVANT_TO_TEXT,
    BOT_FEEDBACK_NEGATIVE_PERSONALIZED,
    BOT_FEEDBACK_NEGATIVE_CLARITY,
    BOT_FEEDBACK_NEGATIVE_DOESNT_LOOK_LIKE_THE_PERSON,
    BOT_FEEDBACK_NEGATIVE_HALLUCINATION_INTERNAL_ONLY,
    BOT_FEEDBACK_NEGATIVE,
  ];

  static final $core.List<BotFeedbackMessage_BotFeedbackKind?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 14);
  static BotFeedbackMessage_BotFeedbackKind? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const BotFeedbackMessage_BotFeedbackKind._(super.value, super.name);
}

class BotDocumentMessageMetadata_DocumentPluginType extends $pb.ProtobufEnum {
  static const BotDocumentMessageMetadata_DocumentPluginType TEXT_EXTRACTION =
      BotDocumentMessageMetadata_DocumentPluginType._(
          0, _omitEnumNames ? '' : 'TEXT_EXTRACTION');
  static const BotDocumentMessageMetadata_DocumentPluginType OCR_AND_IMAGES =
      BotDocumentMessageMetadata_DocumentPluginType._(
          1, _omitEnumNames ? '' : 'OCR_AND_IMAGES');

  static const $core.List<BotDocumentMessageMetadata_DocumentPluginType>
      values = <BotDocumentMessageMetadata_DocumentPluginType>[
    TEXT_EXTRACTION,
    OCR_AND_IMAGES,
  ];

  static final $core.List<BotDocumentMessageMetadata_DocumentPluginType?>
      _byValue = $pb.ProtobufEnum.$_initByValueList(values, 1);
  static BotDocumentMessageMetadata_DocumentPluginType? valueOf(
          $core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const BotDocumentMessageMetadata_DocumentPluginType._(
      super.value, super.name);
}

class AIHomeState_AIHomeOption_AIHomeActionType extends $pb.ProtobufEnum {
  static const AIHomeState_AIHomeOption_AIHomeActionType PROMPT =
      AIHomeState_AIHomeOption_AIHomeActionType._(
          0, _omitEnumNames ? '' : 'PROMPT');
  static const AIHomeState_AIHomeOption_AIHomeActionType CREATE_IMAGE =
      AIHomeState_AIHomeOption_AIHomeActionType._(
          1, _omitEnumNames ? '' : 'CREATE_IMAGE');
  static const AIHomeState_AIHomeOption_AIHomeActionType ANIMATE_PHOTO =
      AIHomeState_AIHomeOption_AIHomeActionType._(
          2, _omitEnumNames ? '' : 'ANIMATE_PHOTO');
  static const AIHomeState_AIHomeOption_AIHomeActionType ANALYZE_FILE =
      AIHomeState_AIHomeOption_AIHomeActionType._(
          3, _omitEnumNames ? '' : 'ANALYZE_FILE');
  static const AIHomeState_AIHomeOption_AIHomeActionType COLLABORATE =
      AIHomeState_AIHomeOption_AIHomeActionType._(
          4, _omitEnumNames ? '' : 'COLLABORATE');
  static const AIHomeState_AIHomeOption_AIHomeActionType OPEN_GREETING_CARD =
      AIHomeState_AIHomeOption_AIHomeActionType._(
          5, _omitEnumNames ? '' : 'OPEN_GREETING_CARD');

  static const $core.List<AIHomeState_AIHomeOption_AIHomeActionType> values =
      <AIHomeState_AIHomeOption_AIHomeActionType>[
    PROMPT,
    CREATE_IMAGE,
    ANIMATE_PHOTO,
    ANALYZE_FILE,
    COLLABORATE,
    OPEN_GREETING_CARD,
  ];

  static final $core.List<AIHomeState_AIHomeOption_AIHomeActionType?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 5);
  static AIHomeState_AIHomeOption_AIHomeActionType? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const AIHomeState_AIHomeOption_AIHomeActionType._(super.value, super.name);
}

class BotInfrastructureDiagnostics_BotBackend extends $pb.ProtobufEnum {
  static const BotInfrastructureDiagnostics_BotBackend AAPI =
      BotInfrastructureDiagnostics_BotBackend._(
          0, _omitEnumNames ? '' : 'AAPI');
  static const BotInfrastructureDiagnostics_BotBackend CLIPPY =
      BotInfrastructureDiagnostics_BotBackend._(
          1, _omitEnumNames ? '' : 'CLIPPY');

  static const $core.List<BotInfrastructureDiagnostics_BotBackend> values =
      <BotInfrastructureDiagnostics_BotBackend>[
    AAPI,
    CLIPPY,
  ];

  static final $core.List<BotInfrastructureDiagnostics_BotBackend?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 1);
  static BotInfrastructureDiagnostics_BotBackend? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const BotInfrastructureDiagnostics_BotBackend._(super.value, super.name);
}

class BizAIMetadataSync_ServerEvent_ProtocolEvent extends $pb.ProtobufEnum {
  static const BizAIMetadataSync_ServerEvent_ProtocolEvent UNSPECIFIED =
      BizAIMetadataSync_ServerEvent_ProtocolEvent._(
          0, _omitEnumNames ? '' : 'UNSPECIFIED');
  static const BizAIMetadataSync_ServerEvent_ProtocolEvent AGENT_CHAT_READY =
      BizAIMetadataSync_ServerEvent_ProtocolEvent._(
          1, _omitEnumNames ? '' : 'AGENT_CHAT_READY');

  static const $core.List<BizAIMetadataSync_ServerEvent_ProtocolEvent> values =
      <BizAIMetadataSync_ServerEvent_ProtocolEvent>[
    UNSPECIFIED,
    AGENT_CHAT_READY,
  ];

  static final $core.List<BizAIMetadataSync_ServerEvent_ProtocolEvent?>
      _byValue = $pb.ProtobufEnum.$_initByValueList(values, 1);
  static BizAIMetadataSync_ServerEvent_ProtocolEvent? valueOf(
          $core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const BizAIMetadataSync_ServerEvent_ProtocolEvent._(super.value, super.name);
}

const $core.bool _omitEnumNames =
    $core.bool.fromEnvironment('protobuf.omit_enum_names');
