// This is a generated file - do not edit.
//
// Generated from waE2E/WAWebProtobufsE2E.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

class PollType extends $pb.ProtobufEnum {
  static const PollType POLL = PollType._(0, _omitEnumNames ? '' : 'POLL');
  static const PollType QUIZ = PollType._(1, _omitEnumNames ? '' : 'QUIZ');

  static const $core.List<PollType> values = <PollType>[
    POLL,
    QUIZ,
  ];

  static final $core.List<PollType?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 1);
  static PollType? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const PollType._(super.value, super.name);
}

class PollContentType extends $pb.ProtobufEnum {
  static const PollContentType UNKNOWN_POLL_CONTENT_TYPE =
      PollContentType._(0, _omitEnumNames ? '' : 'UNKNOWN_POLL_CONTENT_TYPE');
  static const PollContentType TEXT =
      PollContentType._(1, _omitEnumNames ? '' : 'TEXT');
  static const PollContentType IMAGE =
      PollContentType._(2, _omitEnumNames ? '' : 'IMAGE');

  static const $core.List<PollContentType> values = <PollContentType>[
    UNKNOWN_POLL_CONTENT_TYPE,
    TEXT,
    IMAGE,
  ];

  static final $core.List<PollContentType?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 2);
  static PollContentType? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const PollContentType._(super.value, super.name);
}

class InsightDeliveryState extends $pb.ProtobufEnum {
  static const InsightDeliveryState SENT =
      InsightDeliveryState._(0, _omitEnumNames ? '' : 'SENT');
  static const InsightDeliveryState DELIVERED =
      InsightDeliveryState._(1, _omitEnumNames ? '' : 'DELIVERED');
  static const InsightDeliveryState READ =
      InsightDeliveryState._(2, _omitEnumNames ? '' : 'READ');
  static const InsightDeliveryState REPLIED =
      InsightDeliveryState._(3, _omitEnumNames ? '' : 'REPLIED');
  static const InsightDeliveryState QUICK_REPLIED =
      InsightDeliveryState._(4, _omitEnumNames ? '' : 'QUICK_REPLIED');

  static const $core.List<InsightDeliveryState> values = <InsightDeliveryState>[
    SENT,
    DELIVERED,
    READ,
    REPLIED,
    QUICK_REPLIED,
  ];

  static final $core.List<InsightDeliveryState?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 4);
  static InsightDeliveryState? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const InsightDeliveryState._(super.value, super.name);
}

class PeerDataOperationRequestType extends $pb.ProtobufEnum {
  static const PeerDataOperationRequestType UPLOAD_STICKER =
      PeerDataOperationRequestType._(0, _omitEnumNames ? '' : 'UPLOAD_STICKER');
  static const PeerDataOperationRequestType SEND_RECENT_STICKER_BOOTSTRAP =
      PeerDataOperationRequestType._(
          1, _omitEnumNames ? '' : 'SEND_RECENT_STICKER_BOOTSTRAP');
  static const PeerDataOperationRequestType GENERATE_LINK_PREVIEW =
      PeerDataOperationRequestType._(
          2, _omitEnumNames ? '' : 'GENERATE_LINK_PREVIEW');
  static const PeerDataOperationRequestType HISTORY_SYNC_ON_DEMAND =
      PeerDataOperationRequestType._(
          3, _omitEnumNames ? '' : 'HISTORY_SYNC_ON_DEMAND');
  static const PeerDataOperationRequestType PLACEHOLDER_MESSAGE_RESEND =
      PeerDataOperationRequestType._(
          4, _omitEnumNames ? '' : 'PLACEHOLDER_MESSAGE_RESEND');
  static const PeerDataOperationRequestType WAFFLE_LINKING_NONCE_FETCH =
      PeerDataOperationRequestType._(
          5, _omitEnumNames ? '' : 'WAFFLE_LINKING_NONCE_FETCH');
  static const PeerDataOperationRequestType FULL_HISTORY_SYNC_ON_DEMAND =
      PeerDataOperationRequestType._(
          6, _omitEnumNames ? '' : 'FULL_HISTORY_SYNC_ON_DEMAND');
  static const PeerDataOperationRequestType COMPANION_META_NONCE_FETCH =
      PeerDataOperationRequestType._(
          7, _omitEnumNames ? '' : 'COMPANION_META_NONCE_FETCH');
  static const PeerDataOperationRequestType
      COMPANION_SYNCD_SNAPSHOT_FATAL_RECOVERY = PeerDataOperationRequestType._(
          8, _omitEnumNames ? '' : 'COMPANION_SYNCD_SNAPSHOT_FATAL_RECOVERY');
  static const PeerDataOperationRequestType
      COMPANION_CANONICAL_USER_NONCE_FETCH = PeerDataOperationRequestType._(
          9, _omitEnumNames ? '' : 'COMPANION_CANONICAL_USER_NONCE_FETCH');
  static const PeerDataOperationRequestType HISTORY_SYNC_CHUNK_RETRY =
      PeerDataOperationRequestType._(
          10, _omitEnumNames ? '' : 'HISTORY_SYNC_CHUNK_RETRY');
  static const PeerDataOperationRequestType GALAXY_FLOW_ACTION =
      PeerDataOperationRequestType._(
          11, _omitEnumNames ? '' : 'GALAXY_FLOW_ACTION');
  static const PeerDataOperationRequestType
      BUSINESS_BROADCAST_INSIGHTS_DELIVERED_TO = PeerDataOperationRequestType._(
          12, _omitEnumNames ? '' : 'BUSINESS_BROADCAST_INSIGHTS_DELIVERED_TO');
  static const PeerDataOperationRequestType
      BUSINESS_BROADCAST_INSIGHTS_REFRESH = PeerDataOperationRequestType._(
          13, _omitEnumNames ? '' : 'BUSINESS_BROADCAST_INSIGHTS_REFRESH');
  static const PeerDataOperationRequestType CONTACT_REFRESH_REQUEST =
      PeerDataOperationRequestType._(
          14, _omitEnumNames ? '' : 'CONTACT_REFRESH_REQUEST');
  static const PeerDataOperationRequestType
      RECENT_CONVERSATIONS_ON_DEMAND_REQUEST = PeerDataOperationRequestType._(
          15, _omitEnumNames ? '' : 'RECENT_CONVERSATIONS_ON_DEMAND_REQUEST');

  static const $core.List<PeerDataOperationRequestType> values =
      <PeerDataOperationRequestType>[
    UPLOAD_STICKER,
    SEND_RECENT_STICKER_BOOTSTRAP,
    GENERATE_LINK_PREVIEW,
    HISTORY_SYNC_ON_DEMAND,
    PLACEHOLDER_MESSAGE_RESEND,
    WAFFLE_LINKING_NONCE_FETCH,
    FULL_HISTORY_SYNC_ON_DEMAND,
    COMPANION_META_NONCE_FETCH,
    COMPANION_SYNCD_SNAPSHOT_FATAL_RECOVERY,
    COMPANION_CANONICAL_USER_NONCE_FETCH,
    HISTORY_SYNC_CHUNK_RETRY,
    GALAXY_FLOW_ACTION,
    BUSINESS_BROADCAST_INSIGHTS_DELIVERED_TO,
    BUSINESS_BROADCAST_INSIGHTS_REFRESH,
    CONTACT_REFRESH_REQUEST,
    RECENT_CONVERSATIONS_ON_DEMAND_REQUEST,
  ];

  static final $core.List<PeerDataOperationRequestType?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 15);
  static PeerDataOperationRequestType? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const PeerDataOperationRequestType._(super.value, super.name);
}

class HistorySyncType extends $pb.ProtobufEnum {
  static const HistorySyncType INITIAL_BOOTSTRAP =
      HistorySyncType._(0, _omitEnumNames ? '' : 'INITIAL_BOOTSTRAP');
  static const HistorySyncType INITIAL_STATUS_V3 =
      HistorySyncType._(1, _omitEnumNames ? '' : 'INITIAL_STATUS_V3');
  static const HistorySyncType FULL =
      HistorySyncType._(2, _omitEnumNames ? '' : 'FULL');
  static const HistorySyncType RECENT =
      HistorySyncType._(3, _omitEnumNames ? '' : 'RECENT');
  static const HistorySyncType PUSH_NAME =
      HistorySyncType._(4, _omitEnumNames ? '' : 'PUSH_NAME');
  static const HistorySyncType NON_BLOCKING_DATA =
      HistorySyncType._(5, _omitEnumNames ? '' : 'NON_BLOCKING_DATA');
  static const HistorySyncType ON_DEMAND =
      HistorySyncType._(6, _omitEnumNames ? '' : 'ON_DEMAND');
  static const HistorySyncType NO_HISTORY =
      HistorySyncType._(7, _omitEnumNames ? '' : 'NO_HISTORY');
  static const HistorySyncType MESSAGE_ACCESS_STATUS =
      HistorySyncType._(8, _omitEnumNames ? '' : 'MESSAGE_ACCESS_STATUS');
  static const HistorySyncType RECENT_CONVERSATIONS_ON_DEMAND =
      HistorySyncType._(
          9, _omitEnumNames ? '' : 'RECENT_CONVERSATIONS_ON_DEMAND');

  static const $core.List<HistorySyncType> values = <HistorySyncType>[
    INITIAL_BOOTSTRAP,
    INITIAL_STATUS_V3,
    FULL,
    RECENT,
    PUSH_NAME,
    NON_BLOCKING_DATA,
    ON_DEMAND,
    NO_HISTORY,
    MESSAGE_ACCESS_STATUS,
    RECENT_CONVERSATIONS_ON_DEMAND,
  ];

  static final $core.List<HistorySyncType?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 9);
  static HistorySyncType? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const HistorySyncType._(super.value, super.name);
}

class MediaKeyDomain extends $pb.ProtobufEnum {
  static const MediaKeyDomain MEDIA_KEY_DOMAIN_UNKNOWN =
      MediaKeyDomain._(0, _omitEnumNames ? '' : 'MEDIA_KEY_DOMAIN_UNKNOWN');
  static const MediaKeyDomain MEDIA_KEY_DOMAIN_E2EE =
      MediaKeyDomain._(1, _omitEnumNames ? '' : 'MEDIA_KEY_DOMAIN_E2EE');
  static const MediaKeyDomain MEDIA_KEY_DOMAIN_NON_E2EE =
      MediaKeyDomain._(2, _omitEnumNames ? '' : 'MEDIA_KEY_DOMAIN_NON_E2EE');

  static const $core.List<MediaKeyDomain> values = <MediaKeyDomain>[
    MEDIA_KEY_DOMAIN_UNKNOWN,
    MEDIA_KEY_DOMAIN_E2EE,
    MEDIA_KEY_DOMAIN_NON_E2EE,
  ];

  static final $core.List<MediaKeyDomain?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 2);
  static MediaKeyDomain? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const MediaKeyDomain._(super.value, super.name);
}

class WebLinkRenderConfig extends $pb.ProtobufEnum {
  static const WebLinkRenderConfig WEBVIEW =
      WebLinkRenderConfig._(0, _omitEnumNames ? '' : 'WEBVIEW');
  static const WebLinkRenderConfig SYSTEM =
      WebLinkRenderConfig._(1, _omitEnumNames ? '' : 'SYSTEM');

  static const $core.List<WebLinkRenderConfig> values = <WebLinkRenderConfig>[
    WEBVIEW,
    SYSTEM,
  ];

  static final $core.List<WebLinkRenderConfig?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 1);
  static WebLinkRenderConfig? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const WebLinkRenderConfig._(super.value, super.name);
}

class KeepType extends $pb.ProtobufEnum {
  static const KeepType UNKNOWN_KEEP_TYPE =
      KeepType._(0, _omitEnumNames ? '' : 'UNKNOWN_KEEP_TYPE');
  static const KeepType KEEP_FOR_ALL =
      KeepType._(1, _omitEnumNames ? '' : 'KEEP_FOR_ALL');
  static const KeepType UNDO_KEEP_FOR_ALL =
      KeepType._(2, _omitEnumNames ? '' : 'UNDO_KEEP_FOR_ALL');

  static const $core.List<KeepType> values = <KeepType>[
    UNKNOWN_KEEP_TYPE,
    KEEP_FOR_ALL,
    UNDO_KEEP_FOR_ALL,
  ];

  static final $core.List<KeepType?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 2);
  static KeepType? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const KeepType._(super.value, super.name);
}

class StatusLinkPreviewMetadata_Style extends $pb.ProtobufEnum {
  static const StatusLinkPreviewMetadata_Style AUTO =
      StatusLinkPreviewMetadata_Style._(0, _omitEnumNames ? '' : 'AUTO');
  static const StatusLinkPreviewMetadata_Style COMPACT =
      StatusLinkPreviewMetadata_Style._(1, _omitEnumNames ? '' : 'COMPACT');
  static const StatusLinkPreviewMetadata_Style FULL =
      StatusLinkPreviewMetadata_Style._(2, _omitEnumNames ? '' : 'FULL');
  static const StatusLinkPreviewMetadata_Style IMMERSIVE =
      StatusLinkPreviewMetadata_Style._(3, _omitEnumNames ? '' : 'IMMERSIVE');

  static const $core.List<StatusLinkPreviewMetadata_Style> values =
      <StatusLinkPreviewMetadata_Style>[
    AUTO,
    COMPACT,
    FULL,
    IMMERSIVE,
  ];

  static final $core.List<StatusLinkPreviewMetadata_Style?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 3);
  static StatusLinkPreviewMetadata_Style? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const StatusLinkPreviewMetadata_Style._(super.value, super.name);
}

class StickerPackMessage_StickerPackOrigin extends $pb.ProtobufEnum {
  static const StickerPackMessage_StickerPackOrigin FIRST_PARTY =
      StickerPackMessage_StickerPackOrigin._(
          0, _omitEnumNames ? '' : 'FIRST_PARTY');
  static const StickerPackMessage_StickerPackOrigin THIRD_PARTY =
      StickerPackMessage_StickerPackOrigin._(
          1, _omitEnumNames ? '' : 'THIRD_PARTY');
  static const StickerPackMessage_StickerPackOrigin USER_CREATED =
      StickerPackMessage_StickerPackOrigin._(
          2, _omitEnumNames ? '' : 'USER_CREATED');

  static const $core.List<StickerPackMessage_StickerPackOrigin> values =
      <StickerPackMessage_StickerPackOrigin>[
    FIRST_PARTY,
    THIRD_PARTY,
    USER_CREATED,
  ];

  static final $core.List<StickerPackMessage_StickerPackOrigin?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 2);
  static StickerPackMessage_StickerPackOrigin? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const StickerPackMessage_StickerPackOrigin._(super.value, super.name);
}

class PlaceholderMessage_PlaceholderType extends $pb.ProtobufEnum {
  static const PlaceholderMessage_PlaceholderType MASK_LINKED_DEVICES =
      PlaceholderMessage_PlaceholderType._(
          0, _omitEnumNames ? '' : 'MASK_LINKED_DEVICES');

  static const $core.List<PlaceholderMessage_PlaceholderType> values =
      <PlaceholderMessage_PlaceholderType>[
    MASK_LINKED_DEVICES,
  ];

  static final $core.List<PlaceholderMessage_PlaceholderType?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 0);
  static PlaceholderMessage_PlaceholderType? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const PlaceholderMessage_PlaceholderType._(super.value, super.name);
}

class BCallMessage_MediaType extends $pb.ProtobufEnum {
  static const BCallMessage_MediaType UNKNOWN =
      BCallMessage_MediaType._(0, _omitEnumNames ? '' : 'UNKNOWN');
  static const BCallMessage_MediaType AUDIO =
      BCallMessage_MediaType._(1, _omitEnumNames ? '' : 'AUDIO');
  static const BCallMessage_MediaType VIDEO =
      BCallMessage_MediaType._(2, _omitEnumNames ? '' : 'VIDEO');

  static const $core.List<BCallMessage_MediaType> values =
      <BCallMessage_MediaType>[
    UNKNOWN,
    AUDIO,
    VIDEO,
  ];

  static final $core.List<BCallMessage_MediaType?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 2);
  static BCallMessage_MediaType? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const BCallMessage_MediaType._(super.value, super.name);
}

class CallLogMessage_CallOutcome extends $pb.ProtobufEnum {
  static const CallLogMessage_CallOutcome CONNECTED =
      CallLogMessage_CallOutcome._(0, _omitEnumNames ? '' : 'CONNECTED');
  static const CallLogMessage_CallOutcome MISSED =
      CallLogMessage_CallOutcome._(1, _omitEnumNames ? '' : 'MISSED');
  static const CallLogMessage_CallOutcome FAILED =
      CallLogMessage_CallOutcome._(2, _omitEnumNames ? '' : 'FAILED');
  static const CallLogMessage_CallOutcome REJECTED =
      CallLogMessage_CallOutcome._(3, _omitEnumNames ? '' : 'REJECTED');
  static const CallLogMessage_CallOutcome ACCEPTED_ELSEWHERE =
      CallLogMessage_CallOutcome._(
          4, _omitEnumNames ? '' : 'ACCEPTED_ELSEWHERE');
  static const CallLogMessage_CallOutcome ONGOING =
      CallLogMessage_CallOutcome._(5, _omitEnumNames ? '' : 'ONGOING');
  static const CallLogMessage_CallOutcome SILENCED_BY_DND =
      CallLogMessage_CallOutcome._(6, _omitEnumNames ? '' : 'SILENCED_BY_DND');
  static const CallLogMessage_CallOutcome SILENCED_UNKNOWN_CALLER =
      CallLogMessage_CallOutcome._(
          7, _omitEnumNames ? '' : 'SILENCED_UNKNOWN_CALLER');

  static const $core.List<CallLogMessage_CallOutcome> values =
      <CallLogMessage_CallOutcome>[
    CONNECTED,
    MISSED,
    FAILED,
    REJECTED,
    ACCEPTED_ELSEWHERE,
    ONGOING,
    SILENCED_BY_DND,
    SILENCED_UNKNOWN_CALLER,
  ];

  static final $core.List<CallLogMessage_CallOutcome?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 7);
  static CallLogMessage_CallOutcome? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const CallLogMessage_CallOutcome._(super.value, super.name);
}

class CallLogMessage_CallType extends $pb.ProtobufEnum {
  static const CallLogMessage_CallType REGULAR =
      CallLogMessage_CallType._(0, _omitEnumNames ? '' : 'REGULAR');
  static const CallLogMessage_CallType SCHEDULED_CALL =
      CallLogMessage_CallType._(1, _omitEnumNames ? '' : 'SCHEDULED_CALL');
  static const CallLogMessage_CallType VOICE_CHAT =
      CallLogMessage_CallType._(2, _omitEnumNames ? '' : 'VOICE_CHAT');

  static const $core.List<CallLogMessage_CallType> values =
      <CallLogMessage_CallType>[
    REGULAR,
    SCHEDULED_CALL,
    VOICE_CHAT,
  ];

  static final $core.List<CallLogMessage_CallType?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 2);
  static CallLogMessage_CallType? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const CallLogMessage_CallType._(super.value, super.name);
}

class ScheduledCallEditMessage_EditType extends $pb.ProtobufEnum {
  static const ScheduledCallEditMessage_EditType UNKNOWN =
      ScheduledCallEditMessage_EditType._(0, _omitEnumNames ? '' : 'UNKNOWN');
  static const ScheduledCallEditMessage_EditType CANCEL =
      ScheduledCallEditMessage_EditType._(1, _omitEnumNames ? '' : 'CANCEL');

  static const $core.List<ScheduledCallEditMessage_EditType> values =
      <ScheduledCallEditMessage_EditType>[
    UNKNOWN,
    CANCEL,
  ];

  static final $core.List<ScheduledCallEditMessage_EditType?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 1);
  static ScheduledCallEditMessage_EditType? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const ScheduledCallEditMessage_EditType._(super.value, super.name);
}

class ScheduledCallCreationMessage_CallType extends $pb.ProtobufEnum {
  static const ScheduledCallCreationMessage_CallType UNKNOWN =
      ScheduledCallCreationMessage_CallType._(
          0, _omitEnumNames ? '' : 'UNKNOWN');
  static const ScheduledCallCreationMessage_CallType VOICE =
      ScheduledCallCreationMessage_CallType._(1, _omitEnumNames ? '' : 'VOICE');
  static const ScheduledCallCreationMessage_CallType VIDEO =
      ScheduledCallCreationMessage_CallType._(2, _omitEnumNames ? '' : 'VIDEO');

  static const $core.List<ScheduledCallCreationMessage_CallType> values =
      <ScheduledCallCreationMessage_CallType>[
    UNKNOWN,
    VOICE,
    VIDEO,
  ];

  static final $core.List<ScheduledCallCreationMessage_CallType?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 2);
  static ScheduledCallCreationMessage_CallType? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const ScheduledCallCreationMessage_CallType._(super.value, super.name);
}

class EventResponseMessage_EventResponseType extends $pb.ProtobufEnum {
  static const EventResponseMessage_EventResponseType UNKNOWN =
      EventResponseMessage_EventResponseType._(
          0, _omitEnumNames ? '' : 'UNKNOWN');
  static const EventResponseMessage_EventResponseType GOING =
      EventResponseMessage_EventResponseType._(
          1, _omitEnumNames ? '' : 'GOING');
  static const EventResponseMessage_EventResponseType NOT_GOING =
      EventResponseMessage_EventResponseType._(
          2, _omitEnumNames ? '' : 'NOT_GOING');
  static const EventResponseMessage_EventResponseType MAYBE =
      EventResponseMessage_EventResponseType._(
          3, _omitEnumNames ? '' : 'MAYBE');

  static const $core.List<EventResponseMessage_EventResponseType> values =
      <EventResponseMessage_EventResponseType>[
    UNKNOWN,
    GOING,
    NOT_GOING,
    MAYBE,
  ];

  static final $core.List<EventResponseMessage_EventResponseType?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 3);
  static EventResponseMessage_EventResponseType? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const EventResponseMessage_EventResponseType._(super.value, super.name);
}

class PinInChatMessage_Type extends $pb.ProtobufEnum {
  static const PinInChatMessage_Type UNKNOWN_TYPE =
      PinInChatMessage_Type._(0, _omitEnumNames ? '' : 'UNKNOWN_TYPE');
  static const PinInChatMessage_Type PIN_FOR_ALL =
      PinInChatMessage_Type._(1, _omitEnumNames ? '' : 'PIN_FOR_ALL');
  static const PinInChatMessage_Type UNPIN_FOR_ALL =
      PinInChatMessage_Type._(2, _omitEnumNames ? '' : 'UNPIN_FOR_ALL');

  static const $core.List<PinInChatMessage_Type> values =
      <PinInChatMessage_Type>[
    UNKNOWN_TYPE,
    PIN_FOR_ALL,
    UNPIN_FOR_ALL,
  ];

  static final $core.List<PinInChatMessage_Type?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 2);
  static PinInChatMessage_Type? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const PinInChatMessage_Type._(super.value, super.name);
}

class StatusStickerInteractionMessage_StatusStickerType
    extends $pb.ProtobufEnum {
  static const StatusStickerInteractionMessage_StatusStickerType UNKNOWN =
      StatusStickerInteractionMessage_StatusStickerType._(
          0, _omitEnumNames ? '' : 'UNKNOWN');
  static const StatusStickerInteractionMessage_StatusStickerType REACTION =
      StatusStickerInteractionMessage_StatusStickerType._(
          1, _omitEnumNames ? '' : 'REACTION');

  static const $core.List<StatusStickerInteractionMessage_StatusStickerType>
      values = <StatusStickerInteractionMessage_StatusStickerType>[
    UNKNOWN,
    REACTION,
  ];

  static final $core.List<StatusStickerInteractionMessage_StatusStickerType?>
      _byValue = $pb.ProtobufEnum.$_initByValueList(values, 1);
  static StatusStickerInteractionMessage_StatusStickerType? valueOf(
          $core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const StatusStickerInteractionMessage_StatusStickerType._(
      super.value, super.name);
}

class ButtonsResponseMessage_Type extends $pb.ProtobufEnum {
  static const ButtonsResponseMessage_Type UNKNOWN =
      ButtonsResponseMessage_Type._(0, _omitEnumNames ? '' : 'UNKNOWN');
  static const ButtonsResponseMessage_Type DISPLAY_TEXT =
      ButtonsResponseMessage_Type._(1, _omitEnumNames ? '' : 'DISPLAY_TEXT');

  static const $core.List<ButtonsResponseMessage_Type> values =
      <ButtonsResponseMessage_Type>[
    UNKNOWN,
    DISPLAY_TEXT,
  ];

  static final $core.List<ButtonsResponseMessage_Type?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 1);
  static ButtonsResponseMessage_Type? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const ButtonsResponseMessage_Type._(super.value, super.name);
}

class ButtonsMessage_HeaderType extends $pb.ProtobufEnum {
  static const ButtonsMessage_HeaderType UNKNOWN =
      ButtonsMessage_HeaderType._(0, _omitEnumNames ? '' : 'UNKNOWN');
  static const ButtonsMessage_HeaderType EMPTY =
      ButtonsMessage_HeaderType._(1, _omitEnumNames ? '' : 'EMPTY');
  static const ButtonsMessage_HeaderType TEXT =
      ButtonsMessage_HeaderType._(2, _omitEnumNames ? '' : 'TEXT');
  static const ButtonsMessage_HeaderType DOCUMENT =
      ButtonsMessage_HeaderType._(3, _omitEnumNames ? '' : 'DOCUMENT');
  static const ButtonsMessage_HeaderType IMAGE =
      ButtonsMessage_HeaderType._(4, _omitEnumNames ? '' : 'IMAGE');
  static const ButtonsMessage_HeaderType VIDEO =
      ButtonsMessage_HeaderType._(5, _omitEnumNames ? '' : 'VIDEO');
  static const ButtonsMessage_HeaderType LOCATION =
      ButtonsMessage_HeaderType._(6, _omitEnumNames ? '' : 'LOCATION');

  static const $core.List<ButtonsMessage_HeaderType> values =
      <ButtonsMessage_HeaderType>[
    UNKNOWN,
    EMPTY,
    TEXT,
    DOCUMENT,
    IMAGE,
    VIDEO,
    LOCATION,
  ];

  static final $core.List<ButtonsMessage_HeaderType?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 6);
  static ButtonsMessage_HeaderType? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const ButtonsMessage_HeaderType._(super.value, super.name);
}

class ButtonsMessage_Button_Type extends $pb.ProtobufEnum {
  static const ButtonsMessage_Button_Type UNKNOWN =
      ButtonsMessage_Button_Type._(0, _omitEnumNames ? '' : 'UNKNOWN');
  static const ButtonsMessage_Button_Type RESPONSE =
      ButtonsMessage_Button_Type._(1, _omitEnumNames ? '' : 'RESPONSE');
  static const ButtonsMessage_Button_Type NATIVE_FLOW =
      ButtonsMessage_Button_Type._(2, _omitEnumNames ? '' : 'NATIVE_FLOW');

  static const $core.List<ButtonsMessage_Button_Type> values =
      <ButtonsMessage_Button_Type>[
    UNKNOWN,
    RESPONSE,
    NATIVE_FLOW,
  ];

  static final $core.List<ButtonsMessage_Button_Type?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 2);
  static ButtonsMessage_Button_Type? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const ButtonsMessage_Button_Type._(super.value, super.name);
}

class ConditionalRevealMessage_ConditionalRevealMessageType
    extends $pb.ProtobufEnum {
  static const ConditionalRevealMessage_ConditionalRevealMessageType UNKNOWN =
      ConditionalRevealMessage_ConditionalRevealMessageType._(
          0, _omitEnumNames ? '' : 'UNKNOWN');
  static const ConditionalRevealMessage_ConditionalRevealMessageType
      SCHEDULED_MESSAGE =
      ConditionalRevealMessage_ConditionalRevealMessageType._(
          1, _omitEnumNames ? '' : 'SCHEDULED_MESSAGE');

  static const $core.List<ConditionalRevealMessage_ConditionalRevealMessageType>
      values = <ConditionalRevealMessage_ConditionalRevealMessageType>[
    UNKNOWN,
    SCHEDULED_MESSAGE,
  ];

  static final $core
      .List<ConditionalRevealMessage_ConditionalRevealMessageType?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 1);
  static ConditionalRevealMessage_ConditionalRevealMessageType? valueOf(
          $core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const ConditionalRevealMessage_ConditionalRevealMessageType._(
      super.value, super.name);
}

class SecretEncryptedMessage_SecretEncType extends $pb.ProtobufEnum {
  static const SecretEncryptedMessage_SecretEncType UNKNOWN =
      SecretEncryptedMessage_SecretEncType._(
          0, _omitEnumNames ? '' : 'UNKNOWN');
  static const SecretEncryptedMessage_SecretEncType EVENT_EDIT =
      SecretEncryptedMessage_SecretEncType._(
          1, _omitEnumNames ? '' : 'EVENT_EDIT');
  static const SecretEncryptedMessage_SecretEncType MESSAGE_EDIT =
      SecretEncryptedMessage_SecretEncType._(
          2, _omitEnumNames ? '' : 'MESSAGE_EDIT');
  static const SecretEncryptedMessage_SecretEncType MESSAGE_SCHEDULE =
      SecretEncryptedMessage_SecretEncType._(
          3, _omitEnumNames ? '' : 'MESSAGE_SCHEDULE');
  static const SecretEncryptedMessage_SecretEncType POLL_EDIT =
      SecretEncryptedMessage_SecretEncType._(
          4, _omitEnumNames ? '' : 'POLL_EDIT');
  static const SecretEncryptedMessage_SecretEncType POLL_ADD_OPTION =
      SecretEncryptedMessage_SecretEncType._(
          5, _omitEnumNames ? '' : 'POLL_ADD_OPTION');

  static const $core.List<SecretEncryptedMessage_SecretEncType> values =
      <SecretEncryptedMessage_SecretEncType>[
    UNKNOWN,
    EVENT_EDIT,
    MESSAGE_EDIT,
    MESSAGE_SCHEDULE,
    POLL_EDIT,
    POLL_ADD_OPTION,
  ];

  static final $core.List<SecretEncryptedMessage_SecretEncType?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 5);
  static SecretEncryptedMessage_SecretEncType? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const SecretEncryptedMessage_SecretEncType._(super.value, super.name);
}

class ChatModeFutureProof_ChatMode extends $pb.ProtobufEnum {
  static const ChatModeFutureProof_ChatMode NOTIFIED =
      ChatModeFutureProof_ChatMode._(0, _omitEnumNames ? '' : 'NOTIFIED');
  static const ChatModeFutureProof_ChatMode READ_ONLY =
      ChatModeFutureProof_ChatMode._(1, _omitEnumNames ? '' : 'READ_ONLY');
  static const ChatModeFutureProof_ChatMode BLOCKED =
      ChatModeFutureProof_ChatMode._(2, _omitEnumNames ? '' : 'BLOCKED');

  static const $core.List<ChatModeFutureProof_ChatMode> values =
      <ChatModeFutureProof_ChatMode>[
    NOTIFIED,
    READ_ONLY,
    BLOCKED,
  ];

  static final $core.List<ChatModeFutureProof_ChatMode?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 2);
  static ChatModeFutureProof_ChatMode? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const ChatModeFutureProof_ChatMode._(super.value, super.name);
}

class VpcRequestMessage_ScopeHint extends $pb.ProtobufEnum {
  static const VpcRequestMessage_ScopeHint UNKNOWN =
      VpcRequestMessage_ScopeHint._(0, _omitEnumNames ? '' : 'UNKNOWN');
  static const VpcRequestMessage_ScopeHint WA_ONLY =
      VpcRequestMessage_ScopeHint._(1, _omitEnumNames ? '' : 'WA_ONLY');
  static const VpcRequestMessage_ScopeHint WAFFLE =
      VpcRequestMessage_ScopeHint._(2, _omitEnumNames ? '' : 'WAFFLE');
  static const VpcRequestMessage_ScopeHint WA_META_AI =
      VpcRequestMessage_ScopeHint._(3, _omitEnumNames ? '' : 'WA_META_AI');
  static const VpcRequestMessage_ScopeHint META_AI_ONLY =
      VpcRequestMessage_ScopeHint._(4, _omitEnumNames ? '' : 'META_AI_ONLY');
  static const VpcRequestMessage_ScopeHint FOA_ONLY =
      VpcRequestMessage_ScopeHint._(5, _omitEnumNames ? '' : 'FOA_ONLY');

  static const $core.List<VpcRequestMessage_ScopeHint> values =
      <VpcRequestMessage_ScopeHint>[
    UNKNOWN,
    WA_ONLY,
    WAFFLE,
    WA_META_AI,
    META_AI_ONLY,
    FOA_ONLY,
  ];

  static final $core.List<VpcRequestMessage_ScopeHint?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 5);
  static VpcRequestMessage_ScopeHint? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const VpcRequestMessage_ScopeHint._(super.value, super.name);
}

class RequestLocationUpdateMessage_UpdateType extends $pb.ProtobufEnum {
  static const RequestLocationUpdateMessage_UpdateType UNKNOWN =
      RequestLocationUpdateMessage_UpdateType._(
          0, _omitEnumNames ? '' : 'UNKNOWN');
  static const RequestLocationUpdateMessage_UpdateType CANCEL =
      RequestLocationUpdateMessage_UpdateType._(
          1, _omitEnumNames ? '' : 'CANCEL');

  static const $core.List<RequestLocationUpdateMessage_UpdateType> values =
      <RequestLocationUpdateMessage_UpdateType>[
    UNKNOWN,
    CANCEL,
  ];

  static final $core.List<RequestLocationUpdateMessage_UpdateType?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 1);
  static RequestLocationUpdateMessage_UpdateType? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const RequestLocationUpdateMessage_UpdateType._(super.value, super.name);
}

class EventInviteMessage_EventStatus extends $pb.ProtobufEnum {
  static const EventInviteMessage_EventStatus UNKNOWN =
      EventInviteMessage_EventStatus._(0, _omitEnumNames ? '' : 'UNKNOWN');
  static const EventInviteMessage_EventStatus ACTIVE =
      EventInviteMessage_EventStatus._(1, _omitEnumNames ? '' : 'ACTIVE');
  static const EventInviteMessage_EventStatus CANCELED =
      EventInviteMessage_EventStatus._(2, _omitEnumNames ? '' : 'CANCELED');
  static const EventInviteMessage_EventStatus SUSPENDED =
      EventInviteMessage_EventStatus._(3, _omitEnumNames ? '' : 'SUSPENDED');
  static const EventInviteMessage_EventStatus DELETED =
      EventInviteMessage_EventStatus._(4, _omitEnumNames ? '' : 'DELETED');
  static const EventInviteMessage_EventStatus LEFT_EVENT =
      EventInviteMessage_EventStatus._(5, _omitEnumNames ? '' : 'LEFT_EVENT');
  static const EventInviteMessage_EventStatus REMOVED_FROM_INVITE_LIST =
      EventInviteMessage_EventStatus._(
          6, _omitEnumNames ? '' : 'REMOVED_FROM_INVITE_LIST');

  static const $core.List<EventInviteMessage_EventStatus> values =
      <EventInviteMessage_EventStatus>[
    UNKNOWN,
    ACTIVE,
    CANCELED,
    SUSPENDED,
    DELETED,
    LEFT_EVENT,
    REMOVED_FROM_INVITE_LIST,
  ];

  static final $core.List<EventInviteMessage_EventStatus?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 6);
  static EventInviteMessage_EventStatus? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const EventInviteMessage_EventStatus._(super.value, super.name);
}

class GroupInviteMessage_GroupType extends $pb.ProtobufEnum {
  static const GroupInviteMessage_GroupType DEFAULT =
      GroupInviteMessage_GroupType._(0, _omitEnumNames ? '' : 'DEFAULT');
  static const GroupInviteMessage_GroupType PARENT =
      GroupInviteMessage_GroupType._(1, _omitEnumNames ? '' : 'PARENT');

  static const $core.List<GroupInviteMessage_GroupType> values =
      <GroupInviteMessage_GroupType>[
    DEFAULT,
    PARENT,
  ];

  static final $core.List<GroupInviteMessage_GroupType?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 1);
  static GroupInviteMessage_GroupType? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const GroupInviteMessage_GroupType._(super.value, super.name);
}

class InteractiveResponseMessage_Body_Format extends $pb.ProtobufEnum {
  static const InteractiveResponseMessage_Body_Format DEFAULT =
      InteractiveResponseMessage_Body_Format._(
          0, _omitEnumNames ? '' : 'DEFAULT');
  static const InteractiveResponseMessage_Body_Format EXTENSIONS_1 =
      InteractiveResponseMessage_Body_Format._(
          1, _omitEnumNames ? '' : 'EXTENSIONS_1');

  static const $core.List<InteractiveResponseMessage_Body_Format> values =
      <InteractiveResponseMessage_Body_Format>[
    DEFAULT,
    EXTENSIONS_1,
  ];

  static final $core.List<InteractiveResponseMessage_Body_Format?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 1);
  static InteractiveResponseMessage_Body_Format? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const InteractiveResponseMessage_Body_Format._(super.value, super.name);
}

class InteractiveMessage_CarouselMessage_CarouselCardType
    extends $pb.ProtobufEnum {
  static const InteractiveMessage_CarouselMessage_CarouselCardType UNKNOWN =
      InteractiveMessage_CarouselMessage_CarouselCardType._(
          0, _omitEnumNames ? '' : 'UNKNOWN');
  static const InteractiveMessage_CarouselMessage_CarouselCardType
      HSCROLL_CARDS = InteractiveMessage_CarouselMessage_CarouselCardType._(
          1, _omitEnumNames ? '' : 'HSCROLL_CARDS');
  static const InteractiveMessage_CarouselMessage_CarouselCardType ALBUM_IMAGE =
      InteractiveMessage_CarouselMessage_CarouselCardType._(
          2, _omitEnumNames ? '' : 'ALBUM_IMAGE');

  static const $core.List<InteractiveMessage_CarouselMessage_CarouselCardType>
      values = <InteractiveMessage_CarouselMessage_CarouselCardType>[
    UNKNOWN,
    HSCROLL_CARDS,
    ALBUM_IMAGE,
  ];

  static final $core.List<InteractiveMessage_CarouselMessage_CarouselCardType?>
      _byValue = $pb.ProtobufEnum.$_initByValueList(values, 2);
  static InteractiveMessage_CarouselMessage_CarouselCardType? valueOf(
          $core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const InteractiveMessage_CarouselMessage_CarouselCardType._(
      super.value, super.name);
}

class InteractiveMessage_ShopMessage_Surface extends $pb.ProtobufEnum {
  static const InteractiveMessage_ShopMessage_Surface UNKNOWN_SURFACE =
      InteractiveMessage_ShopMessage_Surface._(
          0, _omitEnumNames ? '' : 'UNKNOWN_SURFACE');
  static const InteractiveMessage_ShopMessage_Surface FB =
      InteractiveMessage_ShopMessage_Surface._(1, _omitEnumNames ? '' : 'FB');
  static const InteractiveMessage_ShopMessage_Surface IG =
      InteractiveMessage_ShopMessage_Surface._(2, _omitEnumNames ? '' : 'IG');
  static const InteractiveMessage_ShopMessage_Surface WA =
      InteractiveMessage_ShopMessage_Surface._(3, _omitEnumNames ? '' : 'WA');

  static const $core.List<InteractiveMessage_ShopMessage_Surface> values =
      <InteractiveMessage_ShopMessage_Surface>[
    UNKNOWN_SURFACE,
    FB,
    IG,
    WA,
  ];

  static final $core.List<InteractiveMessage_ShopMessage_Surface?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 3);
  static InteractiveMessage_ShopMessage_Surface? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const InteractiveMessage_ShopMessage_Surface._(super.value, super.name);
}

class ListResponseMessage_ListType extends $pb.ProtobufEnum {
  static const ListResponseMessage_ListType UNKNOWN =
      ListResponseMessage_ListType._(0, _omitEnumNames ? '' : 'UNKNOWN');
  static const ListResponseMessage_ListType SINGLE_SELECT =
      ListResponseMessage_ListType._(1, _omitEnumNames ? '' : 'SINGLE_SELECT');

  static const $core.List<ListResponseMessage_ListType> values =
      <ListResponseMessage_ListType>[
    UNKNOWN,
    SINGLE_SELECT,
  ];

  static final $core.List<ListResponseMessage_ListType?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 1);
  static ListResponseMessage_ListType? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const ListResponseMessage_ListType._(super.value, super.name);
}

class ListMessage_ListType extends $pb.ProtobufEnum {
  static const ListMessage_ListType UNKNOWN =
      ListMessage_ListType._(0, _omitEnumNames ? '' : 'UNKNOWN');
  static const ListMessage_ListType SINGLE_SELECT =
      ListMessage_ListType._(1, _omitEnumNames ? '' : 'SINGLE_SELECT');
  static const ListMessage_ListType PRODUCT_LIST =
      ListMessage_ListType._(2, _omitEnumNames ? '' : 'PRODUCT_LIST');

  static const $core.List<ListMessage_ListType> values = <ListMessage_ListType>[
    UNKNOWN,
    SINGLE_SELECT,
    PRODUCT_LIST,
  ];

  static final $core.List<ListMessage_ListType?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 2);
  static ListMessage_ListType? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const ListMessage_ListType._(super.value, super.name);
}

class OrderMessage_OrderSurface extends $pb.ProtobufEnum {
  static const OrderMessage_OrderSurface CATALOG =
      OrderMessage_OrderSurface._(1, _omitEnumNames ? '' : 'CATALOG');

  static const $core.List<OrderMessage_OrderSurface> values =
      <OrderMessage_OrderSurface>[
    CATALOG,
  ];

  static final $core.Map<$core.int, OrderMessage_OrderSurface> _byValue =
      $pb.ProtobufEnum.initByValue(values);
  static OrderMessage_OrderSurface? valueOf($core.int value) => _byValue[value];

  const OrderMessage_OrderSurface._(super.value, super.name);
}

class OrderMessage_OrderStatus extends $pb.ProtobufEnum {
  static const OrderMessage_OrderStatus INQUIRY =
      OrderMessage_OrderStatus._(1, _omitEnumNames ? '' : 'INQUIRY');
  static const OrderMessage_OrderStatus ACCEPTED =
      OrderMessage_OrderStatus._(2, _omitEnumNames ? '' : 'ACCEPTED');
  static const OrderMessage_OrderStatus DECLINED =
      OrderMessage_OrderStatus._(3, _omitEnumNames ? '' : 'DECLINED');

  static const $core.List<OrderMessage_OrderStatus> values =
      <OrderMessage_OrderStatus>[
    INQUIRY,
    ACCEPTED,
    DECLINED,
  ];

  static final $core.List<OrderMessage_OrderStatus?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 3);
  static OrderMessage_OrderStatus? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const OrderMessage_OrderStatus._(super.value, super.name);
}

class StatusQuotedMessage_StatusQuotedMessageType extends $pb.ProtobufEnum {
  static const StatusQuotedMessage_StatusQuotedMessageType QUESTION_ANSWER =
      StatusQuotedMessage_StatusQuotedMessageType._(
          1, _omitEnumNames ? '' : 'QUESTION_ANSWER');

  static const $core.List<StatusQuotedMessage_StatusQuotedMessageType> values =
      <StatusQuotedMessage_StatusQuotedMessageType>[
    QUESTION_ANSWER,
  ];

  static final $core.Map<$core.int, StatusQuotedMessage_StatusQuotedMessageType>
      _byValue = $pb.ProtobufEnum.initByValue(values);
  static StatusQuotedMessage_StatusQuotedMessageType? valueOf(
          $core.int value) =>
      _byValue[value];

  const StatusQuotedMessage_StatusQuotedMessageType._(super.value, super.name);
}

class PaymentDetailsMessage_Status extends $pb.ProtobufEnum {
  static const PaymentDetailsMessage_Status STATUS_UNKNOWN =
      PaymentDetailsMessage_Status._(0, _omitEnumNames ? '' : 'STATUS_UNKNOWN');
  static const PaymentDetailsMessage_Status SUCCESS =
      PaymentDetailsMessage_Status._(1, _omitEnumNames ? '' : 'SUCCESS');

  static const $core.List<PaymentDetailsMessage_Status> values =
      <PaymentDetailsMessage_Status>[
    STATUS_UNKNOWN,
    SUCCESS,
  ];

  static final $core.List<PaymentDetailsMessage_Status?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 1);
  static PaymentDetailsMessage_Status? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const PaymentDetailsMessage_Status._(super.value, super.name);
}

class PaymentDetailsMessage_ServiceType extends $pb.ProtobufEnum {
  static const PaymentDetailsMessage_ServiceType UNKNOWN =
      PaymentDetailsMessage_ServiceType._(0, _omitEnumNames ? '' : 'UNKNOWN');
  static const PaymentDetailsMessage_ServiceType UPI =
      PaymentDetailsMessage_ServiceType._(1, _omitEnumNames ? '' : 'UPI');

  static const $core.List<PaymentDetailsMessage_ServiceType> values =
      <PaymentDetailsMessage_ServiceType>[
    UNKNOWN,
    UPI,
  ];

  static final $core.List<PaymentDetailsMessage_ServiceType?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 1);
  static PaymentDetailsMessage_ServiceType? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const PaymentDetailsMessage_ServiceType._(super.value, super.name);
}

class SplitPaymentParticipant_SplitPaymentStatus extends $pb.ProtobufEnum {
  static const SplitPaymentParticipant_SplitPaymentStatus PENDING =
      SplitPaymentParticipant_SplitPaymentStatus._(
          0, _omitEnumNames ? '' : 'PENDING');
  static const SplitPaymentParticipant_SplitPaymentStatus PAID =
      SplitPaymentParticipant_SplitPaymentStatus._(
          1, _omitEnumNames ? '' : 'PAID');

  static const $core.List<SplitPaymentParticipant_SplitPaymentStatus> values =
      <SplitPaymentParticipant_SplitPaymentStatus>[
    PENDING,
    PAID,
  ];

  static final $core.List<SplitPaymentParticipant_SplitPaymentStatus?>
      _byValue = $pb.ProtobufEnum.$_initByValueList(values, 1);
  static SplitPaymentParticipant_SplitPaymentStatus? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const SplitPaymentParticipant_SplitPaymentStatus._(super.value, super.name);
}

class PaymentReminderMessage_ReminderStatus extends $pb.ProtobufEnum {
  static const PaymentReminderMessage_ReminderStatus REMINDER_STATUS_UNKNOWN =
      PaymentReminderMessage_ReminderStatus._(
          0, _omitEnumNames ? '' : 'REMINDER_STATUS_UNKNOWN');
  static const PaymentReminderMessage_ReminderStatus ACTIVE =
      PaymentReminderMessage_ReminderStatus._(
          1, _omitEnumNames ? '' : 'ACTIVE');
  static const PaymentReminderMessage_ReminderStatus CANCELLED_BY_CREATOR =
      PaymentReminderMessage_ReminderStatus._(
          2, _omitEnumNames ? '' : 'CANCELLED_BY_CREATOR');
  static const PaymentReminderMessage_ReminderStatus STOPPED_BY_RECEIVER =
      PaymentReminderMessage_ReminderStatus._(
          3, _omitEnumNames ? '' : 'STOPPED_BY_RECEIVER');
  static const PaymentReminderMessage_ReminderStatus EXPIRED =
      PaymentReminderMessage_ReminderStatus._(
          4, _omitEnumNames ? '' : 'EXPIRED');
  static const PaymentReminderMessage_ReminderStatus PAID =
      PaymentReminderMessage_ReminderStatus._(5, _omitEnumNames ? '' : 'PAID');

  static const $core.List<PaymentReminderMessage_ReminderStatus> values =
      <PaymentReminderMessage_ReminderStatus>[
    REMINDER_STATUS_UNKNOWN,
    ACTIVE,
    CANCELLED_BY_CREATOR,
    STOPPED_BY_RECEIVER,
    EXPIRED,
    PAID,
  ];

  static final $core.List<PaymentReminderMessage_ReminderStatus?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 5);
  static PaymentReminderMessage_ReminderStatus? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const PaymentReminderMessage_ReminderStatus._(super.value, super.name);
}

class PaymentReminderMessage_ReminderFrequency extends $pb.ProtobufEnum {
  static const PaymentReminderMessage_ReminderFrequency
      REMINDER_FREQUENCY_UNKNOWN = PaymentReminderMessage_ReminderFrequency._(
          0, _omitEnumNames ? '' : 'REMINDER_FREQUENCY_UNKNOWN');
  static const PaymentReminderMessage_ReminderFrequency WEEKLY =
      PaymentReminderMessage_ReminderFrequency._(
          1, _omitEnumNames ? '' : 'WEEKLY');
  static const PaymentReminderMessage_ReminderFrequency BI_WEEKLY =
      PaymentReminderMessage_ReminderFrequency._(
          2, _omitEnumNames ? '' : 'BI_WEEKLY');
  static const PaymentReminderMessage_ReminderFrequency MONTHLY =
      PaymentReminderMessage_ReminderFrequency._(
          3, _omitEnumNames ? '' : 'MONTHLY');
  static const PaymentReminderMessage_ReminderFrequency QUARTERLY =
      PaymentReminderMessage_ReminderFrequency._(
          4, _omitEnumNames ? '' : 'QUARTERLY');

  static const $core.List<PaymentReminderMessage_ReminderFrequency> values =
      <PaymentReminderMessage_ReminderFrequency>[
    REMINDER_FREQUENCY_UNKNOWN,
    WEEKLY,
    BI_WEEKLY,
    MONTHLY,
    QUARTERLY,
  ];

  static final $core.List<PaymentReminderMessage_ReminderFrequency?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 4);
  static PaymentReminderMessage_ReminderFrequency? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const PaymentReminderMessage_ReminderFrequency._(super.value, super.name);
}

class PaymentInviteMessage_InviteType extends $pb.ProtobufEnum {
  static const PaymentInviteMessage_InviteType DEFAULT =
      PaymentInviteMessage_InviteType._(0, _omitEnumNames ? '' : 'DEFAULT');
  static const PaymentInviteMessage_InviteType MAPPER =
      PaymentInviteMessage_InviteType._(1, _omitEnumNames ? '' : 'MAPPER');

  static const $core.List<PaymentInviteMessage_InviteType> values =
      <PaymentInviteMessage_InviteType>[
    DEFAULT,
    MAPPER,
  ];

  static final $core.List<PaymentInviteMessage_InviteType?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 1);
  static PaymentInviteMessage_InviteType? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const PaymentInviteMessage_InviteType._(super.value, super.name);
}

class PaymentInviteMessage_ServiceType extends $pb.ProtobufEnum {
  static const PaymentInviteMessage_ServiceType UNKNOWN =
      PaymentInviteMessage_ServiceType._(0, _omitEnumNames ? '' : 'UNKNOWN');
  static const PaymentInviteMessage_ServiceType FBPAY =
      PaymentInviteMessage_ServiceType._(1, _omitEnumNames ? '' : 'FBPAY');
  static const PaymentInviteMessage_ServiceType NOVI =
      PaymentInviteMessage_ServiceType._(2, _omitEnumNames ? '' : 'NOVI');
  static const PaymentInviteMessage_ServiceType UPI =
      PaymentInviteMessage_ServiceType._(3, _omitEnumNames ? '' : 'UPI');
  static const PaymentInviteMessage_ServiceType PIX =
      PaymentInviteMessage_ServiceType._(4, _omitEnumNames ? '' : 'PIX');

  static const $core.List<PaymentInviteMessage_ServiceType> values =
      <PaymentInviteMessage_ServiceType>[
    UNKNOWN,
    FBPAY,
    NOVI,
    UPI,
    PIX,
  ];

  static final $core.List<PaymentInviteMessage_ServiceType?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 4);
  static PaymentInviteMessage_ServiceType? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const PaymentInviteMessage_ServiceType._(super.value, super.name);
}

class HighlyStructuredMessage_HSMLocalizableParameter_HSMDateTime_HSMDateTimeComponent_CalendarType
    extends $pb.ProtobufEnum {
  static const HighlyStructuredMessage_HSMLocalizableParameter_HSMDateTime_HSMDateTimeComponent_CalendarType
      GREGORIAN =
      HighlyStructuredMessage_HSMLocalizableParameter_HSMDateTime_HSMDateTimeComponent_CalendarType
          ._(1, _omitEnumNames ? '' : 'GREGORIAN');
  static const HighlyStructuredMessage_HSMLocalizableParameter_HSMDateTime_HSMDateTimeComponent_CalendarType
      SOLAR_HIJRI =
      HighlyStructuredMessage_HSMLocalizableParameter_HSMDateTime_HSMDateTimeComponent_CalendarType
          ._(2, _omitEnumNames ? '' : 'SOLAR_HIJRI');

  static const $core.List<
          HighlyStructuredMessage_HSMLocalizableParameter_HSMDateTime_HSMDateTimeComponent_CalendarType>
      values =
      <HighlyStructuredMessage_HSMLocalizableParameter_HSMDateTime_HSMDateTimeComponent_CalendarType>[
    GREGORIAN,
    SOLAR_HIJRI,
  ];

  static final $core.Map<$core.int,
          HighlyStructuredMessage_HSMLocalizableParameter_HSMDateTime_HSMDateTimeComponent_CalendarType>
      _byValue = $pb.ProtobufEnum.initByValue(values);
  static HighlyStructuredMessage_HSMLocalizableParameter_HSMDateTime_HSMDateTimeComponent_CalendarType?
      valueOf($core.int value) => _byValue[value];

  const HighlyStructuredMessage_HSMLocalizableParameter_HSMDateTime_HSMDateTimeComponent_CalendarType._(
      super.value, super.name);
}

class HighlyStructuredMessage_HSMLocalizableParameter_HSMDateTime_HSMDateTimeComponent_DayOfWeekType
    extends $pb.ProtobufEnum {
  static const HighlyStructuredMessage_HSMLocalizableParameter_HSMDateTime_HSMDateTimeComponent_DayOfWeekType
      MONDAY =
      HighlyStructuredMessage_HSMLocalizableParameter_HSMDateTime_HSMDateTimeComponent_DayOfWeekType
          ._(1, _omitEnumNames ? '' : 'MONDAY');
  static const HighlyStructuredMessage_HSMLocalizableParameter_HSMDateTime_HSMDateTimeComponent_DayOfWeekType
      TUESDAY =
      HighlyStructuredMessage_HSMLocalizableParameter_HSMDateTime_HSMDateTimeComponent_DayOfWeekType
          ._(2, _omitEnumNames ? '' : 'TUESDAY');
  static const HighlyStructuredMessage_HSMLocalizableParameter_HSMDateTime_HSMDateTimeComponent_DayOfWeekType
      WEDNESDAY =
      HighlyStructuredMessage_HSMLocalizableParameter_HSMDateTime_HSMDateTimeComponent_DayOfWeekType
          ._(3, _omitEnumNames ? '' : 'WEDNESDAY');
  static const HighlyStructuredMessage_HSMLocalizableParameter_HSMDateTime_HSMDateTimeComponent_DayOfWeekType
      THURSDAY =
      HighlyStructuredMessage_HSMLocalizableParameter_HSMDateTime_HSMDateTimeComponent_DayOfWeekType
          ._(4, _omitEnumNames ? '' : 'THURSDAY');
  static const HighlyStructuredMessage_HSMLocalizableParameter_HSMDateTime_HSMDateTimeComponent_DayOfWeekType
      FRIDAY =
      HighlyStructuredMessage_HSMLocalizableParameter_HSMDateTime_HSMDateTimeComponent_DayOfWeekType
          ._(5, _omitEnumNames ? '' : 'FRIDAY');
  static const HighlyStructuredMessage_HSMLocalizableParameter_HSMDateTime_HSMDateTimeComponent_DayOfWeekType
      SATURDAY =
      HighlyStructuredMessage_HSMLocalizableParameter_HSMDateTime_HSMDateTimeComponent_DayOfWeekType
          ._(6, _omitEnumNames ? '' : 'SATURDAY');
  static const HighlyStructuredMessage_HSMLocalizableParameter_HSMDateTime_HSMDateTimeComponent_DayOfWeekType
      SUNDAY =
      HighlyStructuredMessage_HSMLocalizableParameter_HSMDateTime_HSMDateTimeComponent_DayOfWeekType
          ._(7, _omitEnumNames ? '' : 'SUNDAY');

  static const $core.List<
          HighlyStructuredMessage_HSMLocalizableParameter_HSMDateTime_HSMDateTimeComponent_DayOfWeekType>
      values =
      <HighlyStructuredMessage_HSMLocalizableParameter_HSMDateTime_HSMDateTimeComponent_DayOfWeekType>[
    MONDAY,
    TUESDAY,
    WEDNESDAY,
    THURSDAY,
    FRIDAY,
    SATURDAY,
    SUNDAY,
  ];

  static final $core.List<
          HighlyStructuredMessage_HSMLocalizableParameter_HSMDateTime_HSMDateTimeComponent_DayOfWeekType?>
      _byValue = $pb.ProtobufEnum.$_initByValueList(values, 7);
  static HighlyStructuredMessage_HSMLocalizableParameter_HSMDateTime_HSMDateTimeComponent_DayOfWeekType?
      valueOf($core.int value) =>
          value < 0 || value >= _byValue.length ? null : _byValue[value];

  const HighlyStructuredMessage_HSMLocalizableParameter_HSMDateTime_HSMDateTimeComponent_DayOfWeekType._(
      super.value, super.name);
}

class PeerDataOperationRequestResponseMessage_PeerDataOperationResult_HistorySyncChunkRetryResponseCode
    extends $pb.ProtobufEnum {
  static const PeerDataOperationRequestResponseMessage_PeerDataOperationResult_HistorySyncChunkRetryResponseCode
      GENERATION_ERROR =
      PeerDataOperationRequestResponseMessage_PeerDataOperationResult_HistorySyncChunkRetryResponseCode
          ._(1, _omitEnumNames ? '' : 'GENERATION_ERROR');
  static const PeerDataOperationRequestResponseMessage_PeerDataOperationResult_HistorySyncChunkRetryResponseCode
      CHUNK_CONSUMED =
      PeerDataOperationRequestResponseMessage_PeerDataOperationResult_HistorySyncChunkRetryResponseCode
          ._(2, _omitEnumNames ? '' : 'CHUNK_CONSUMED');
  static const PeerDataOperationRequestResponseMessage_PeerDataOperationResult_HistorySyncChunkRetryResponseCode
      TIMEOUT =
      PeerDataOperationRequestResponseMessage_PeerDataOperationResult_HistorySyncChunkRetryResponseCode
          ._(3, _omitEnumNames ? '' : 'TIMEOUT');
  static const PeerDataOperationRequestResponseMessage_PeerDataOperationResult_HistorySyncChunkRetryResponseCode
      SESSION_EXHAUSTED =
      PeerDataOperationRequestResponseMessage_PeerDataOperationResult_HistorySyncChunkRetryResponseCode
          ._(4, _omitEnumNames ? '' : 'SESSION_EXHAUSTED');
  static const PeerDataOperationRequestResponseMessage_PeerDataOperationResult_HistorySyncChunkRetryResponseCode
      CHUNK_EXHAUSTED =
      PeerDataOperationRequestResponseMessage_PeerDataOperationResult_HistorySyncChunkRetryResponseCode
          ._(5, _omitEnumNames ? '' : 'CHUNK_EXHAUSTED');
  static const PeerDataOperationRequestResponseMessage_PeerDataOperationResult_HistorySyncChunkRetryResponseCode
      DUPLICATED_REQUEST =
      PeerDataOperationRequestResponseMessage_PeerDataOperationResult_HistorySyncChunkRetryResponseCode
          ._(6, _omitEnumNames ? '' : 'DUPLICATED_REQUEST');

  static const $core.List<
          PeerDataOperationRequestResponseMessage_PeerDataOperationResult_HistorySyncChunkRetryResponseCode>
      values =
      <PeerDataOperationRequestResponseMessage_PeerDataOperationResult_HistorySyncChunkRetryResponseCode>[
    GENERATION_ERROR,
    CHUNK_CONSUMED,
    TIMEOUT,
    SESSION_EXHAUSTED,
    CHUNK_EXHAUSTED,
    DUPLICATED_REQUEST,
  ];

  static final $core.List<
          PeerDataOperationRequestResponseMessage_PeerDataOperationResult_HistorySyncChunkRetryResponseCode?>
      _byValue = $pb.ProtobufEnum.$_initByValueList(values, 6);
  static PeerDataOperationRequestResponseMessage_PeerDataOperationResult_HistorySyncChunkRetryResponseCode?
      valueOf($core.int value) =>
          value < 0 || value >= _byValue.length ? null : _byValue[value];

  const PeerDataOperationRequestResponseMessage_PeerDataOperationResult_HistorySyncChunkRetryResponseCode._(
      super.value, super.name);
}

class PeerDataOperationRequestResponseMessage_PeerDataOperationResult_FullHistorySyncOnDemandResponseCode
    extends $pb.ProtobufEnum {
  static const PeerDataOperationRequestResponseMessage_PeerDataOperationResult_FullHistorySyncOnDemandResponseCode
      REQUEST_SUCCESS =
      PeerDataOperationRequestResponseMessage_PeerDataOperationResult_FullHistorySyncOnDemandResponseCode
          ._(0, _omitEnumNames ? '' : 'REQUEST_SUCCESS');
  static const PeerDataOperationRequestResponseMessage_PeerDataOperationResult_FullHistorySyncOnDemandResponseCode
      REQUEST_TIME_EXPIRED =
      PeerDataOperationRequestResponseMessage_PeerDataOperationResult_FullHistorySyncOnDemandResponseCode
          ._(1, _omitEnumNames ? '' : 'REQUEST_TIME_EXPIRED');
  static const PeerDataOperationRequestResponseMessage_PeerDataOperationResult_FullHistorySyncOnDemandResponseCode
      DECLINED_SHARING_HISTORY =
      PeerDataOperationRequestResponseMessage_PeerDataOperationResult_FullHistorySyncOnDemandResponseCode
          ._(2, _omitEnumNames ? '' : 'DECLINED_SHARING_HISTORY');
  static const PeerDataOperationRequestResponseMessage_PeerDataOperationResult_FullHistorySyncOnDemandResponseCode
      GENERIC_ERROR =
      PeerDataOperationRequestResponseMessage_PeerDataOperationResult_FullHistorySyncOnDemandResponseCode
          ._(3, _omitEnumNames ? '' : 'GENERIC_ERROR');
  static const PeerDataOperationRequestResponseMessage_PeerDataOperationResult_FullHistorySyncOnDemandResponseCode
      ERROR_REQUEST_ON_NON_SMB_PRIMARY =
      PeerDataOperationRequestResponseMessage_PeerDataOperationResult_FullHistorySyncOnDemandResponseCode
          ._(4, _omitEnumNames ? '' : 'ERROR_REQUEST_ON_NON_SMB_PRIMARY');
  static const PeerDataOperationRequestResponseMessage_PeerDataOperationResult_FullHistorySyncOnDemandResponseCode
      ERROR_HOSTED_DEVICE_NOT_CONNECTED =
      PeerDataOperationRequestResponseMessage_PeerDataOperationResult_FullHistorySyncOnDemandResponseCode
          ._(5, _omitEnumNames ? '' : 'ERROR_HOSTED_DEVICE_NOT_CONNECTED');
  static const PeerDataOperationRequestResponseMessage_PeerDataOperationResult_FullHistorySyncOnDemandResponseCode
      ERROR_HOSTED_DEVICE_LOGIN_TIME_NOT_SET =
      PeerDataOperationRequestResponseMessage_PeerDataOperationResult_FullHistorySyncOnDemandResponseCode
          ._(6, _omitEnumNames ? '' : 'ERROR_HOSTED_DEVICE_LOGIN_TIME_NOT_SET');
  static const PeerDataOperationRequestResponseMessage_PeerDataOperationResult_FullHistorySyncOnDemandResponseCode
      ERROR_MULTI_PROVIDER_NOT_CONFIGURED =
      PeerDataOperationRequestResponseMessage_PeerDataOperationResult_FullHistorySyncOnDemandResponseCode
          ._(7, _omitEnumNames ? '' : 'ERROR_MULTI_PROVIDER_NOT_CONFIGURED');

  static const $core.List<
          PeerDataOperationRequestResponseMessage_PeerDataOperationResult_FullHistorySyncOnDemandResponseCode>
      values =
      <PeerDataOperationRequestResponseMessage_PeerDataOperationResult_FullHistorySyncOnDemandResponseCode>[
    REQUEST_SUCCESS,
    REQUEST_TIME_EXPIRED,
    DECLINED_SHARING_HISTORY,
    GENERIC_ERROR,
    ERROR_REQUEST_ON_NON_SMB_PRIMARY,
    ERROR_HOSTED_DEVICE_NOT_CONNECTED,
    ERROR_HOSTED_DEVICE_LOGIN_TIME_NOT_SET,
    ERROR_MULTI_PROVIDER_NOT_CONFIGURED,
  ];

  static final $core.List<
          PeerDataOperationRequestResponseMessage_PeerDataOperationResult_FullHistorySyncOnDemandResponseCode?>
      _byValue = $pb.ProtobufEnum.$_initByValueList(values, 7);
  static PeerDataOperationRequestResponseMessage_PeerDataOperationResult_FullHistorySyncOnDemandResponseCode?
      valueOf($core.int value) =>
          value < 0 || value >= _byValue.length ? null : _byValue[value];

  const PeerDataOperationRequestResponseMessage_PeerDataOperationResult_FullHistorySyncOnDemandResponseCode._(
      super.value, super.name);
}

class PeerDataOperationRequestMessage_GalaxyFlowAction_GalaxyFlowActionType
    extends $pb.ProtobufEnum {
  static const PeerDataOperationRequestMessage_GalaxyFlowAction_GalaxyFlowActionType
      NOTIFY_LAUNCH =
      PeerDataOperationRequestMessage_GalaxyFlowAction_GalaxyFlowActionType._(
          1, _omitEnumNames ? '' : 'NOTIFY_LAUNCH');
  static const PeerDataOperationRequestMessage_GalaxyFlowAction_GalaxyFlowActionType
      DOWNLOAD_RESPONSES =
      PeerDataOperationRequestMessage_GalaxyFlowAction_GalaxyFlowActionType._(
          2, _omitEnumNames ? '' : 'DOWNLOAD_RESPONSES');

  static const $core.List<
          PeerDataOperationRequestMessage_GalaxyFlowAction_GalaxyFlowActionType>
      values =
      <PeerDataOperationRequestMessage_GalaxyFlowAction_GalaxyFlowActionType>[
    NOTIFY_LAUNCH,
    DOWNLOAD_RESPONSES,
  ];

  static final $core.Map<$core.int,
          PeerDataOperationRequestMessage_GalaxyFlowAction_GalaxyFlowActionType>
      _byValue = $pb.ProtobufEnum.initByValue(values);
  static PeerDataOperationRequestMessage_GalaxyFlowAction_GalaxyFlowActionType?
      valueOf($core.int value) => _byValue[value];

  const PeerDataOperationRequestMessage_GalaxyFlowAction_GalaxyFlowActionType._(
      super.value, super.name);
}

class PeerDataOperationRequestMessage_HistorySyncOnDemandRequest_Mode
    extends $pb.ProtobufEnum {
  static const PeerDataOperationRequestMessage_HistorySyncOnDemandRequest_Mode
      MODE_UNSPECIFIED =
      PeerDataOperationRequestMessage_HistorySyncOnDemandRequest_Mode._(
          0, _omitEnumNames ? '' : 'MODE_UNSPECIFIED');
  static const PeerDataOperationRequestMessage_HistorySyncOnDemandRequest_Mode
      INITIAL_REVERSE_HISTORY =
      PeerDataOperationRequestMessage_HistorySyncOnDemandRequest_Mode._(
          1, _omitEnumNames ? '' : 'INITIAL_REVERSE_HISTORY');

  static const $core
      .List<PeerDataOperationRequestMessage_HistorySyncOnDemandRequest_Mode>
      values =
      <PeerDataOperationRequestMessage_HistorySyncOnDemandRequest_Mode>[
    MODE_UNSPECIFIED,
    INITIAL_REVERSE_HISTORY,
  ];

  static final $core
      .List<PeerDataOperationRequestMessage_HistorySyncOnDemandRequest_Mode?>
      _byValue = $pb.ProtobufEnum.$_initByValueList(values, 1);
  static PeerDataOperationRequestMessage_HistorySyncOnDemandRequest_Mode?
      valueOf($core.int value) =>
          value < 0 || value >= _byValue.length ? null : _byValue[value];

  const PeerDataOperationRequestMessage_HistorySyncOnDemandRequest_Mode._(
      super.value, super.name);
}

class SharedDeviceContactHashKey_Kind extends $pb.ProtobufEnum {
  static const SharedDeviceContactHashKey_Kind UNKNOWN =
      SharedDeviceContactHashKey_Kind._(0, _omitEnumNames ? '' : 'UNKNOWN');
  static const SharedDeviceContactHashKey_Kind LID =
      SharedDeviceContactHashKey_Kind._(1, _omitEnumNames ? '' : 'LID');
  static const SharedDeviceContactHashKey_Kind PHONE_NUMBER =
      SharedDeviceContactHashKey_Kind._(
          2, _omitEnumNames ? '' : 'PHONE_NUMBER');

  static const $core.List<SharedDeviceContactHashKey_Kind> values =
      <SharedDeviceContactHashKey_Kind>[
    UNKNOWN,
    LID,
    PHONE_NUMBER,
  ];

  static final $core.List<SharedDeviceContactHashKey_Kind?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 2);
  static SharedDeviceContactHashKey_Kind? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const SharedDeviceContactHashKey_Kind._(super.value, super.name);
}

class RequestWelcomeMessageMetadata_WelcomeTrigger extends $pb.ProtobufEnum {
  static const RequestWelcomeMessageMetadata_WelcomeTrigger CHAT_OPEN =
      RequestWelcomeMessageMetadata_WelcomeTrigger._(
          0, _omitEnumNames ? '' : 'CHAT_OPEN');
  static const RequestWelcomeMessageMetadata_WelcomeTrigger COMPANION_PAIRING =
      RequestWelcomeMessageMetadata_WelcomeTrigger._(
          1, _omitEnumNames ? '' : 'COMPANION_PAIRING');
  static const RequestWelcomeMessageMetadata_WelcomeTrigger
      NON_META_AI_ACTIVATION = RequestWelcomeMessageMetadata_WelcomeTrigger._(
          2, _omitEnumNames ? '' : 'NON_META_AI_ACTIVATION');

  static const $core.List<RequestWelcomeMessageMetadata_WelcomeTrigger> values =
      <RequestWelcomeMessageMetadata_WelcomeTrigger>[
    CHAT_OPEN,
    COMPANION_PAIRING,
    NON_META_AI_ACTIVATION,
  ];

  static final $core.List<RequestWelcomeMessageMetadata_WelcomeTrigger?>
      _byValue = $pb.ProtobufEnum.$_initByValueList(values, 2);
  static RequestWelcomeMessageMetadata_WelcomeTrigger? valueOf(
          $core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const RequestWelcomeMessageMetadata_WelcomeTrigger._(super.value, super.name);
}

class RequestWelcomeMessageMetadata_LocalChatState extends $pb.ProtobufEnum {
  static const RequestWelcomeMessageMetadata_LocalChatState EMPTY =
      RequestWelcomeMessageMetadata_LocalChatState._(
          0, _omitEnumNames ? '' : 'EMPTY');
  static const RequestWelcomeMessageMetadata_LocalChatState NON_EMPTY =
      RequestWelcomeMessageMetadata_LocalChatState._(
          1, _omitEnumNames ? '' : 'NON_EMPTY');

  static const $core.List<RequestWelcomeMessageMetadata_LocalChatState> values =
      <RequestWelcomeMessageMetadata_LocalChatState>[
    EMPTY,
    NON_EMPTY,
  ];

  static final $core.List<RequestWelcomeMessageMetadata_LocalChatState?>
      _byValue = $pb.ProtobufEnum.$_initByValueList(values, 1);
  static RequestWelcomeMessageMetadata_LocalChatState? valueOf(
          $core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const RequestWelcomeMessageMetadata_LocalChatState._(super.value, super.name);
}

class ProtocolMessage_MessageEditDisplayType extends $pb.ProtobufEnum {
  static const ProtocolMessage_MessageEditDisplayType DEFAULT =
      ProtocolMessage_MessageEditDisplayType._(
          0, _omitEnumNames ? '' : 'DEFAULT');
  static const ProtocolMessage_MessageEditDisplayType LINK_PREVIEW_ONLY =
      ProtocolMessage_MessageEditDisplayType._(
          1, _omitEnumNames ? '' : 'LINK_PREVIEW_ONLY');

  static const $core.List<ProtocolMessage_MessageEditDisplayType> values =
      <ProtocolMessage_MessageEditDisplayType>[
    DEFAULT,
    LINK_PREVIEW_ONLY,
  ];

  static final $core.List<ProtocolMessage_MessageEditDisplayType?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 1);
  static ProtocolMessage_MessageEditDisplayType? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const ProtocolMessage_MessageEditDisplayType._(super.value, super.name);
}

class ProtocolMessage_Type extends $pb.ProtobufEnum {
  static const ProtocolMessage_Type REVOKE =
      ProtocolMessage_Type._(0, _omitEnumNames ? '' : 'REVOKE');
  static const ProtocolMessage_Type EPHEMERAL_SETTING =
      ProtocolMessage_Type._(3, _omitEnumNames ? '' : 'EPHEMERAL_SETTING');
  static const ProtocolMessage_Type EPHEMERAL_SYNC_RESPONSE =
      ProtocolMessage_Type._(
          4, _omitEnumNames ? '' : 'EPHEMERAL_SYNC_RESPONSE');
  static const ProtocolMessage_Type HISTORY_SYNC_NOTIFICATION =
      ProtocolMessage_Type._(
          5, _omitEnumNames ? '' : 'HISTORY_SYNC_NOTIFICATION');
  static const ProtocolMessage_Type APP_STATE_SYNC_KEY_SHARE =
      ProtocolMessage_Type._(
          6, _omitEnumNames ? '' : 'APP_STATE_SYNC_KEY_SHARE');
  static const ProtocolMessage_Type APP_STATE_SYNC_KEY_REQUEST =
      ProtocolMessage_Type._(
          7, _omitEnumNames ? '' : 'APP_STATE_SYNC_KEY_REQUEST');
  static const ProtocolMessage_Type MSG_FANOUT_BACKFILL_REQUEST =
      ProtocolMessage_Type._(
          8, _omitEnumNames ? '' : 'MSG_FANOUT_BACKFILL_REQUEST');
  static const ProtocolMessage_Type INITIAL_SECURITY_NOTIFICATION_SETTING_SYNC =
      ProtocolMessage_Type._(9,
          _omitEnumNames ? '' : 'INITIAL_SECURITY_NOTIFICATION_SETTING_SYNC');
  static const ProtocolMessage_Type APP_STATE_FATAL_EXCEPTION_NOTIFICATION =
      ProtocolMessage_Type._(
          10, _omitEnumNames ? '' : 'APP_STATE_FATAL_EXCEPTION_NOTIFICATION');
  static const ProtocolMessage_Type SHARE_PHONE_NUMBER =
      ProtocolMessage_Type._(11, _omitEnumNames ? '' : 'SHARE_PHONE_NUMBER');
  static const ProtocolMessage_Type MESSAGE_EDIT =
      ProtocolMessage_Type._(14, _omitEnumNames ? '' : 'MESSAGE_EDIT');
  static const ProtocolMessage_Type PEER_DATA_OPERATION_REQUEST_MESSAGE =
      ProtocolMessage_Type._(
          16, _omitEnumNames ? '' : 'PEER_DATA_OPERATION_REQUEST_MESSAGE');
  static const ProtocolMessage_Type
      PEER_DATA_OPERATION_REQUEST_RESPONSE_MESSAGE = ProtocolMessage_Type._(17,
          _omitEnumNames ? '' : 'PEER_DATA_OPERATION_REQUEST_RESPONSE_MESSAGE');
  static const ProtocolMessage_Type REQUEST_WELCOME_MESSAGE =
      ProtocolMessage_Type._(
          18, _omitEnumNames ? '' : 'REQUEST_WELCOME_MESSAGE');
  static const ProtocolMessage_Type BOT_FEEDBACK_MESSAGE =
      ProtocolMessage_Type._(19, _omitEnumNames ? '' : 'BOT_FEEDBACK_MESSAGE');
  static const ProtocolMessage_Type MEDIA_NOTIFY_MESSAGE =
      ProtocolMessage_Type._(20, _omitEnumNames ? '' : 'MEDIA_NOTIFY_MESSAGE');
  static const ProtocolMessage_Type CLOUD_API_THREAD_CONTROL_NOTIFICATION =
      ProtocolMessage_Type._(
          21, _omitEnumNames ? '' : 'CLOUD_API_THREAD_CONTROL_NOTIFICATION');
  static const ProtocolMessage_Type LID_MIGRATION_MAPPING_SYNC =
      ProtocolMessage_Type._(
          22, _omitEnumNames ? '' : 'LID_MIGRATION_MAPPING_SYNC');
  static const ProtocolMessage_Type REMINDER_MESSAGE =
      ProtocolMessage_Type._(23, _omitEnumNames ? '' : 'REMINDER_MESSAGE');
  static const ProtocolMessage_Type BOT_MEMU_ONBOARDING_MESSAGE =
      ProtocolMessage_Type._(
          24, _omitEnumNames ? '' : 'BOT_MEMU_ONBOARDING_MESSAGE');
  static const ProtocolMessage_Type STATUS_MENTION_MESSAGE =
      ProtocolMessage_Type._(
          25, _omitEnumNames ? '' : 'STATUS_MENTION_MESSAGE');
  static const ProtocolMessage_Type STOP_GENERATION_MESSAGE =
      ProtocolMessage_Type._(
          26, _omitEnumNames ? '' : 'STOP_GENERATION_MESSAGE');
  static const ProtocolMessage_Type LIMIT_SHARING =
      ProtocolMessage_Type._(27, _omitEnumNames ? '' : 'LIMIT_SHARING');
  static const ProtocolMessage_Type AI_PSI_METADATA =
      ProtocolMessage_Type._(28, _omitEnumNames ? '' : 'AI_PSI_METADATA');
  static const ProtocolMessage_Type AI_QUERY_FANOUT =
      ProtocolMessage_Type._(29, _omitEnumNames ? '' : 'AI_QUERY_FANOUT');
  static const ProtocolMessage_Type GROUP_MEMBER_LABEL_CHANGE =
      ProtocolMessage_Type._(
          30, _omitEnumNames ? '' : 'GROUP_MEMBER_LABEL_CHANGE');
  static const ProtocolMessage_Type AI_MEDIA_COLLECTION_MESSAGE =
      ProtocolMessage_Type._(
          31, _omitEnumNames ? '' : 'AI_MEDIA_COLLECTION_MESSAGE');
  static const ProtocolMessage_Type MESSAGE_UNSCHEDULE =
      ProtocolMessage_Type._(32, _omitEnumNames ? '' : 'MESSAGE_UNSCHEDULE');
  static const ProtocolMessage_Type CHAT_THEME_SETTING =
      ProtocolMessage_Type._(34, _omitEnumNames ? '' : 'CHAT_THEME_SETTING');
  static const ProtocolMessage_Type AI_METADATA_OPERATION =
      ProtocolMessage_Type._(35, _omitEnumNames ? '' : 'AI_METADATA_OPERATION');
  static const ProtocolMessage_Type MARK_AS_VERIFIED_ACTION =
      ProtocolMessage_Type._(
          36, _omitEnumNames ? '' : 'MARK_AS_VERIFIED_ACTION');
  static const ProtocolMessage_Type COEX_STATE_SYNC =
      ProtocolMessage_Type._(37, _omitEnumNames ? '' : 'COEX_STATE_SYNC');
  static const ProtocolMessage_Type ACP2_SETTING =
      ProtocolMessage_Type._(39, _omitEnumNames ? '' : 'ACP2_SETTING');
  static const ProtocolMessage_Type SHARED_DEVICE_CONTACT_HASH_KEY_SHARE =
      ProtocolMessage_Type._(
          40, _omitEnumNames ? '' : 'SHARED_DEVICE_CONTACT_HASH_KEY_SHARE');
  static const ProtocolMessage_Type SHARED_DEVICE_CONTACT_HASH_KEY_REQUEST =
      ProtocolMessage_Type._(
          41, _omitEnumNames ? '' : 'SHARED_DEVICE_CONTACT_HASH_KEY_REQUEST');
  static const ProtocolMessage_Type GROUP_ROOT_KEY_REQUEST =
      ProtocolMessage_Type._(
          42, _omitEnumNames ? '' : 'GROUP_ROOT_KEY_REQUEST');
  static const ProtocolMessage_Type
      MEMBERSHIP_FORM_KEY_FINGERPRINT_VERIFICATION = ProtocolMessage_Type._(43,
          _omitEnumNames ? '' : 'MEMBERSHIP_FORM_KEY_FINGERPRINT_VERIFICATION');
  static const ProtocolMessage_Type GROUP_ROOT_KEY_SHARE =
      ProtocolMessage_Type._(44, _omitEnumNames ? '' : 'GROUP_ROOT_KEY_SHARE');
  static const ProtocolMessage_Type DRAFT_MESSAGE_SYNC =
      ProtocolMessage_Type._(45, _omitEnumNames ? '' : 'DRAFT_MESSAGE_SYNC');
  static const ProtocolMessage_Type COMPANION_RECOVERY_KEY_DISTRIBUTION =
      ProtocolMessage_Type._(
          46, _omitEnumNames ? '' : 'COMPANION_RECOVERY_KEY_DISTRIBUTION');

  static const $core.List<ProtocolMessage_Type> values = <ProtocolMessage_Type>[
    REVOKE,
    EPHEMERAL_SETTING,
    EPHEMERAL_SYNC_RESPONSE,
    HISTORY_SYNC_NOTIFICATION,
    APP_STATE_SYNC_KEY_SHARE,
    APP_STATE_SYNC_KEY_REQUEST,
    MSG_FANOUT_BACKFILL_REQUEST,
    INITIAL_SECURITY_NOTIFICATION_SETTING_SYNC,
    APP_STATE_FATAL_EXCEPTION_NOTIFICATION,
    SHARE_PHONE_NUMBER,
    MESSAGE_EDIT,
    PEER_DATA_OPERATION_REQUEST_MESSAGE,
    PEER_DATA_OPERATION_REQUEST_RESPONSE_MESSAGE,
    REQUEST_WELCOME_MESSAGE,
    BOT_FEEDBACK_MESSAGE,
    MEDIA_NOTIFY_MESSAGE,
    CLOUD_API_THREAD_CONTROL_NOTIFICATION,
    LID_MIGRATION_MAPPING_SYNC,
    REMINDER_MESSAGE,
    BOT_MEMU_ONBOARDING_MESSAGE,
    STATUS_MENTION_MESSAGE,
    STOP_GENERATION_MESSAGE,
    LIMIT_SHARING,
    AI_PSI_METADATA,
    AI_QUERY_FANOUT,
    GROUP_MEMBER_LABEL_CHANGE,
    AI_MEDIA_COLLECTION_MESSAGE,
    MESSAGE_UNSCHEDULE,
    CHAT_THEME_SETTING,
    AI_METADATA_OPERATION,
    MARK_AS_VERIFIED_ACTION,
    COEX_STATE_SYNC,
    ACP2_SETTING,
    SHARED_DEVICE_CONTACT_HASH_KEY_SHARE,
    SHARED_DEVICE_CONTACT_HASH_KEY_REQUEST,
    GROUP_ROOT_KEY_REQUEST,
    MEMBERSHIP_FORM_KEY_FINGERPRINT_VERIFICATION,
    GROUP_ROOT_KEY_SHARE,
    DRAFT_MESSAGE_SYNC,
    COMPANION_RECOVERY_KEY_DISTRIBUTION,
  ];

  static final $core.List<ProtocolMessage_Type?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 46);
  static ProtocolMessage_Type? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const ProtocolMessage_Type._(super.value, super.name);
}

class CloudAPIThreadControlNotification_CloudAPIThreadControl
    extends $pb.ProtobufEnum {
  static const CloudAPIThreadControlNotification_CloudAPIThreadControl UNKNOWN =
      CloudAPIThreadControlNotification_CloudAPIThreadControl._(
          0, _omitEnumNames ? '' : 'UNKNOWN');
  static const CloudAPIThreadControlNotification_CloudAPIThreadControl
      CONTROL_PASSED =
      CloudAPIThreadControlNotification_CloudAPIThreadControl._(
          1, _omitEnumNames ? '' : 'CONTROL_PASSED');
  static const CloudAPIThreadControlNotification_CloudAPIThreadControl
      CONTROL_TAKEN = CloudAPIThreadControlNotification_CloudAPIThreadControl._(
          2, _omitEnumNames ? '' : 'CONTROL_TAKEN');
  static const CloudAPIThreadControlNotification_CloudAPIThreadControl INFO =
      CloudAPIThreadControlNotification_CloudAPIThreadControl._(
          3, _omitEnumNames ? '' : 'INFO');

  static const $core
      .List<CloudAPIThreadControlNotification_CloudAPIThreadControl>
      values = <CloudAPIThreadControlNotification_CloudAPIThreadControl>[
    UNKNOWN,
    CONTROL_PASSED,
    CONTROL_TAKEN,
    INFO,
  ];

  static final $core
      .List<CloudAPIThreadControlNotification_CloudAPIThreadControl?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 3);
  static CloudAPIThreadControlNotification_CloudAPIThreadControl? valueOf(
          $core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const CloudAPIThreadControlNotification_CloudAPIThreadControl._(
      super.value, super.name);
}

class VideoMessage_VideoSourceType extends $pb.ProtobufEnum {
  static const VideoMessage_VideoSourceType USER_VIDEO =
      VideoMessage_VideoSourceType._(0, _omitEnumNames ? '' : 'USER_VIDEO');
  static const VideoMessage_VideoSourceType AI_GENERATED =
      VideoMessage_VideoSourceType._(1, _omitEnumNames ? '' : 'AI_GENERATED');

  static const $core.List<VideoMessage_VideoSourceType> values =
      <VideoMessage_VideoSourceType>[
    USER_VIDEO,
    AI_GENERATED,
  ];

  static final $core.List<VideoMessage_VideoSourceType?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 1);
  static VideoMessage_VideoSourceType? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const VideoMessage_VideoSourceType._(super.value, super.name);
}

class VideoMessage_Attribution extends $pb.ProtobufEnum {
  static const VideoMessage_Attribution NONE =
      VideoMessage_Attribution._(0, _omitEnumNames ? '' : 'NONE');
  static const VideoMessage_Attribution GIPHY =
      VideoMessage_Attribution._(1, _omitEnumNames ? '' : 'GIPHY');
  static const VideoMessage_Attribution TENOR =
      VideoMessage_Attribution._(2, _omitEnumNames ? '' : 'TENOR');
  static const VideoMessage_Attribution KLIPY =
      VideoMessage_Attribution._(3, _omitEnumNames ? '' : 'KLIPY');

  static const $core.List<VideoMessage_Attribution> values =
      <VideoMessage_Attribution>[
    NONE,
    GIPHY,
    TENOR,
    KLIPY,
  ];

  static final $core.List<VideoMessage_Attribution?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 3);
  static VideoMessage_Attribution? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const VideoMessage_Attribution._(super.value, super.name);
}

class MusicMessage_MusicMessageStyle extends $pb.ProtobufEnum {
  static const MusicMessage_MusicMessageStyle UNKNOWN =
      MusicMessage_MusicMessageStyle._(0, _omitEnumNames ? '' : 'UNKNOWN');
  static const MusicMessage_MusicMessageStyle VINYL =
      MusicMessage_MusicMessageStyle._(1, _omitEnumNames ? '' : 'VINYL');
  static const MusicMessage_MusicMessageStyle MESSAGE_BUBBLE =
      MusicMessage_MusicMessageStyle._(
          2, _omitEnumNames ? '' : 'MESSAGE_BUBBLE');
  static const MusicMessage_MusicMessageStyle LYRICS =
      MusicMessage_MusicMessageStyle._(3, _omitEnumNames ? '' : 'LYRICS');

  static const $core.List<MusicMessage_MusicMessageStyle> values =
      <MusicMessage_MusicMessageStyle>[
    UNKNOWN,
    VINYL,
    MESSAGE_BUBBLE,
    LYRICS,
  ];

  static final $core.List<MusicMessage_MusicMessageStyle?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 3);
  static MusicMessage_MusicMessageStyle? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const MusicMessage_MusicMessageStyle._(super.value, super.name);
}

class ExtendedTextMessage_InviteLinkGroupType extends $pb.ProtobufEnum {
  static const ExtendedTextMessage_InviteLinkGroupType DEFAULT =
      ExtendedTextMessage_InviteLinkGroupType._(
          0, _omitEnumNames ? '' : 'DEFAULT');
  static const ExtendedTextMessage_InviteLinkGroupType PARENT =
      ExtendedTextMessage_InviteLinkGroupType._(
          1, _omitEnumNames ? '' : 'PARENT');
  static const ExtendedTextMessage_InviteLinkGroupType SUB =
      ExtendedTextMessage_InviteLinkGroupType._(2, _omitEnumNames ? '' : 'SUB');
  static const ExtendedTextMessage_InviteLinkGroupType DEFAULT_SUB =
      ExtendedTextMessage_InviteLinkGroupType._(
          3, _omitEnumNames ? '' : 'DEFAULT_SUB');

  static const $core.List<ExtendedTextMessage_InviteLinkGroupType> values =
      <ExtendedTextMessage_InviteLinkGroupType>[
    DEFAULT,
    PARENT,
    SUB,
    DEFAULT_SUB,
  ];

  static final $core.List<ExtendedTextMessage_InviteLinkGroupType?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 3);
  static ExtendedTextMessage_InviteLinkGroupType? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const ExtendedTextMessage_InviteLinkGroupType._(super.value, super.name);
}

class ExtendedTextMessage_PreviewType extends $pb.ProtobufEnum {
  static const ExtendedTextMessage_PreviewType NONE =
      ExtendedTextMessage_PreviewType._(0, _omitEnumNames ? '' : 'NONE');
  static const ExtendedTextMessage_PreviewType VIDEO =
      ExtendedTextMessage_PreviewType._(1, _omitEnumNames ? '' : 'VIDEO');
  static const ExtendedTextMessage_PreviewType PLACEHOLDER =
      ExtendedTextMessage_PreviewType._(4, _omitEnumNames ? '' : 'PLACEHOLDER');
  static const ExtendedTextMessage_PreviewType IMAGE =
      ExtendedTextMessage_PreviewType._(5, _omitEnumNames ? '' : 'IMAGE');
  static const ExtendedTextMessage_PreviewType PAYMENT_LINKS =
      ExtendedTextMessage_PreviewType._(
          6, _omitEnumNames ? '' : 'PAYMENT_LINKS');
  static const ExtendedTextMessage_PreviewType PROFILE =
      ExtendedTextMessage_PreviewType._(7, _omitEnumNames ? '' : 'PROFILE');

  static const $core.List<ExtendedTextMessage_PreviewType> values =
      <ExtendedTextMessage_PreviewType>[
    NONE,
    VIDEO,
    PLACEHOLDER,
    IMAGE,
    PAYMENT_LINKS,
    PROFILE,
  ];

  static final $core.List<ExtendedTextMessage_PreviewType?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 7);
  static ExtendedTextMessage_PreviewType? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const ExtendedTextMessage_PreviewType._(super.value, super.name);
}

class ExtendedTextMessage_FontType extends $pb.ProtobufEnum {
  static const ExtendedTextMessage_FontType SYSTEM =
      ExtendedTextMessage_FontType._(0, _omitEnumNames ? '' : 'SYSTEM');
  static const ExtendedTextMessage_FontType SYSTEM_TEXT =
      ExtendedTextMessage_FontType._(1, _omitEnumNames ? '' : 'SYSTEM_TEXT');
  static const ExtendedTextMessage_FontType FB_SCRIPT =
      ExtendedTextMessage_FontType._(2, _omitEnumNames ? '' : 'FB_SCRIPT');
  static const ExtendedTextMessage_FontType SYSTEM_BOLD =
      ExtendedTextMessage_FontType._(6, _omitEnumNames ? '' : 'SYSTEM_BOLD');
  static const ExtendedTextMessage_FontType MORNINGBREEZE_REGULAR =
      ExtendedTextMessage_FontType._(
          7, _omitEnumNames ? '' : 'MORNINGBREEZE_REGULAR');
  static const ExtendedTextMessage_FontType CALISTOGA_REGULAR =
      ExtendedTextMessage_FontType._(
          8, _omitEnumNames ? '' : 'CALISTOGA_REGULAR');
  static const ExtendedTextMessage_FontType EXO2_EXTRABOLD =
      ExtendedTextMessage_FontType._(9, _omitEnumNames ? '' : 'EXO2_EXTRABOLD');
  static const ExtendedTextMessage_FontType COURIERPRIME_BOLD =
      ExtendedTextMessage_FontType._(
          10, _omitEnumNames ? '' : 'COURIERPRIME_BOLD');

  static const $core.List<ExtendedTextMessage_FontType> values =
      <ExtendedTextMessage_FontType>[
    SYSTEM,
    SYSTEM_TEXT,
    FB_SCRIPT,
    SYSTEM_BOLD,
    MORNINGBREEZE_REGULAR,
    CALISTOGA_REGULAR,
    EXO2_EXTRABOLD,
    COURIERPRIME_BOLD,
  ];

  static final $core.List<ExtendedTextMessage_FontType?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 10);
  static ExtendedTextMessage_FontType? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const ExtendedTextMessage_FontType._(super.value, super.name);
}

class LinkPreviewMetadata_SocialMediaPostType extends $pb.ProtobufEnum {
  static const LinkPreviewMetadata_SocialMediaPostType NONE =
      LinkPreviewMetadata_SocialMediaPostType._(
          0, _omitEnumNames ? '' : 'NONE');
  static const LinkPreviewMetadata_SocialMediaPostType REEL =
      LinkPreviewMetadata_SocialMediaPostType._(
          1, _omitEnumNames ? '' : 'REEL');
  static const LinkPreviewMetadata_SocialMediaPostType LIVE_VIDEO =
      LinkPreviewMetadata_SocialMediaPostType._(
          2, _omitEnumNames ? '' : 'LIVE_VIDEO');
  static const LinkPreviewMetadata_SocialMediaPostType LONG_VIDEO =
      LinkPreviewMetadata_SocialMediaPostType._(
          3, _omitEnumNames ? '' : 'LONG_VIDEO');
  static const LinkPreviewMetadata_SocialMediaPostType SINGLE_IMAGE =
      LinkPreviewMetadata_SocialMediaPostType._(
          4, _omitEnumNames ? '' : 'SINGLE_IMAGE');
  static const LinkPreviewMetadata_SocialMediaPostType CAROUSEL =
      LinkPreviewMetadata_SocialMediaPostType._(
          5, _omitEnumNames ? '' : 'CAROUSEL');

  static const $core.List<LinkPreviewMetadata_SocialMediaPostType> values =
      <LinkPreviewMetadata_SocialMediaPostType>[
    NONE,
    REEL,
    LIVE_VIDEO,
    LONG_VIDEO,
    SINGLE_IMAGE,
    CAROUSEL,
  ];

  static final $core.List<LinkPreviewMetadata_SocialMediaPostType?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 5);
  static LinkPreviewMetadata_SocialMediaPostType? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const LinkPreviewMetadata_SocialMediaPostType._(super.value, super.name);
}

class PaymentLinkMetadata_PaymentLinkHeader_PaymentLinkHeaderType
    extends $pb.ProtobufEnum {
  static const PaymentLinkMetadata_PaymentLinkHeader_PaymentLinkHeaderType
      LINK_PREVIEW =
      PaymentLinkMetadata_PaymentLinkHeader_PaymentLinkHeaderType._(
          0, _omitEnumNames ? '' : 'LINK_PREVIEW');
  static const PaymentLinkMetadata_PaymentLinkHeader_PaymentLinkHeaderType
      ORDER = PaymentLinkMetadata_PaymentLinkHeader_PaymentLinkHeaderType._(
          1, _omitEnumNames ? '' : 'ORDER');

  static const $core
      .List<PaymentLinkMetadata_PaymentLinkHeader_PaymentLinkHeaderType>
      values = <PaymentLinkMetadata_PaymentLinkHeader_PaymentLinkHeaderType>[
    LINK_PREVIEW,
    ORDER,
  ];

  static final $core
      .List<PaymentLinkMetadata_PaymentLinkHeader_PaymentLinkHeaderType?>
      _byValue = $pb.ProtobufEnum.$_initByValueList(values, 1);
  static PaymentLinkMetadata_PaymentLinkHeader_PaymentLinkHeaderType? valueOf(
          $core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const PaymentLinkMetadata_PaymentLinkHeader_PaymentLinkHeaderType._(
      super.value, super.name);
}

class StatusNotificationMessage_StatusNotificationType
    extends $pb.ProtobufEnum {
  static const StatusNotificationMessage_StatusNotificationType UNKNOWN =
      StatusNotificationMessage_StatusNotificationType._(
          0, _omitEnumNames ? '' : 'UNKNOWN');
  static const StatusNotificationMessage_StatusNotificationType
      STATUS_ADD_YOURS = StatusNotificationMessage_StatusNotificationType._(
          1, _omitEnumNames ? '' : 'STATUS_ADD_YOURS');
  static const StatusNotificationMessage_StatusNotificationType STATUS_RESHARE =
      StatusNotificationMessage_StatusNotificationType._(
          2, _omitEnumNames ? '' : 'STATUS_RESHARE');
  static const StatusNotificationMessage_StatusNotificationType
      STATUS_QUESTION_ANSWER_RESHARE =
      StatusNotificationMessage_StatusNotificationType._(
          3, _omitEnumNames ? '' : 'STATUS_QUESTION_ANSWER_RESHARE');
  static const StatusNotificationMessage_StatusNotificationType
      STATUS_GROUP_STATUS_REPLY =
      StatusNotificationMessage_StatusNotificationType._(
          4, _omitEnumNames ? '' : 'STATUS_GROUP_STATUS_REPLY');

  static const $core.List<StatusNotificationMessage_StatusNotificationType>
      values = <StatusNotificationMessage_StatusNotificationType>[
    UNKNOWN,
    STATUS_ADD_YOURS,
    STATUS_RESHARE,
    STATUS_QUESTION_ANSWER_RESHARE,
    STATUS_GROUP_STATUS_REPLY,
  ];

  static final $core.List<StatusNotificationMessage_StatusNotificationType?>
      _byValue = $pb.ProtobufEnum.$_initByValueList(values, 4);
  static StatusNotificationMessage_StatusNotificationType? valueOf(
          $core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const StatusNotificationMessage_StatusNotificationType._(
      super.value, super.name);
}

class InvoiceMessage_AttachmentType extends $pb.ProtobufEnum {
  static const InvoiceMessage_AttachmentType IMAGE =
      InvoiceMessage_AttachmentType._(0, _omitEnumNames ? '' : 'IMAGE');
  static const InvoiceMessage_AttachmentType PDF =
      InvoiceMessage_AttachmentType._(1, _omitEnumNames ? '' : 'PDF');

  static const $core.List<InvoiceMessage_AttachmentType> values =
      <InvoiceMessage_AttachmentType>[
    IMAGE,
    PDF,
  ];

  static final $core.List<InvoiceMessage_AttachmentType?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 1);
  static InvoiceMessage_AttachmentType? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const InvoiceMessage_AttachmentType._(super.value, super.name);
}

class ImageMessage_ImageSourceType extends $pb.ProtobufEnum {
  static const ImageMessage_ImageSourceType USER_IMAGE =
      ImageMessage_ImageSourceType._(0, _omitEnumNames ? '' : 'USER_IMAGE');
  static const ImageMessage_ImageSourceType AI_GENERATED =
      ImageMessage_ImageSourceType._(1, _omitEnumNames ? '' : 'AI_GENERATED');
  static const ImageMessage_ImageSourceType AI_MODIFIED =
      ImageMessage_ImageSourceType._(2, _omitEnumNames ? '' : 'AI_MODIFIED');
  static const ImageMessage_ImageSourceType RASTERIZED_TEXT_STATUS =
      ImageMessage_ImageSourceType._(
          3, _omitEnumNames ? '' : 'RASTERIZED_TEXT_STATUS');

  static const $core.List<ImageMessage_ImageSourceType> values =
      <ImageMessage_ImageSourceType>[
    USER_IMAGE,
    AI_GENERATED,
    AI_MODIFIED,
    RASTERIZED_TEXT_STATUS,
  ];

  static final $core.List<ImageMessage_ImageSourceType?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 3);
  static ImageMessage_ImageSourceType? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const ImageMessage_ImageSourceType._(super.value, super.name);
}

class ContextInfo_CrossAppSource extends $pb.ProtobufEnum {
  static const ContextInfo_CrossAppSource CROSS_APP_SOURCE_UNKNOWN =
      ContextInfo_CrossAppSource._(
          0, _omitEnumNames ? '' : 'CROSS_APP_SOURCE_UNKNOWN');
  static const ContextInfo_CrossAppSource CROSS_APP_SOURCE_INSTAGRAM =
      ContextInfo_CrossAppSource._(
          1, _omitEnumNames ? '' : 'CROSS_APP_SOURCE_INSTAGRAM');
  static const ContextInfo_CrossAppSource CROSS_APP_SOURCE_FACEBOOK =
      ContextInfo_CrossAppSource._(
          2, _omitEnumNames ? '' : 'CROSS_APP_SOURCE_FACEBOOK');

  static const $core.List<ContextInfo_CrossAppSource> values =
      <ContextInfo_CrossAppSource>[
    CROSS_APP_SOURCE_UNKNOWN,
    CROSS_APP_SOURCE_INSTAGRAM,
    CROSS_APP_SOURCE_FACEBOOK,
  ];

  static final $core.List<ContextInfo_CrossAppSource?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 2);
  static ContextInfo_CrossAppSource? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const ContextInfo_CrossAppSource._(super.value, super.name);
}

class ContextInfo_QuotedType extends $pb.ProtobufEnum {
  static const ContextInfo_QuotedType EXPLICIT =
      ContextInfo_QuotedType._(0, _omitEnumNames ? '' : 'EXPLICIT');
  static const ContextInfo_QuotedType AUTO =
      ContextInfo_QuotedType._(1, _omitEnumNames ? '' : 'AUTO');

  static const $core.List<ContextInfo_QuotedType> values =
      <ContextInfo_QuotedType>[
    EXPLICIT,
    AUTO,
  ];

  static final $core.List<ContextInfo_QuotedType?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 1);
  static ContextInfo_QuotedType? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const ContextInfo_QuotedType._(super.value, super.name);
}

class ContextInfo_ForwardOrigin extends $pb.ProtobufEnum {
  static const ContextInfo_ForwardOrigin UNKNOWN =
      ContextInfo_ForwardOrigin._(0, _omitEnumNames ? '' : 'UNKNOWN');
  static const ContextInfo_ForwardOrigin CHAT =
      ContextInfo_ForwardOrigin._(1, _omitEnumNames ? '' : 'CHAT');
  static const ContextInfo_ForwardOrigin STATUS =
      ContextInfo_ForwardOrigin._(2, _omitEnumNames ? '' : 'STATUS');
  static const ContextInfo_ForwardOrigin CHANNELS =
      ContextInfo_ForwardOrigin._(3, _omitEnumNames ? '' : 'CHANNELS');
  static const ContextInfo_ForwardOrigin META_AI =
      ContextInfo_ForwardOrigin._(4, _omitEnumNames ? '' : 'META_AI');
  static const ContextInfo_ForwardOrigin UGC =
      ContextInfo_ForwardOrigin._(5, _omitEnumNames ? '' : 'UGC');

  static const $core.List<ContextInfo_ForwardOrigin> values =
      <ContextInfo_ForwardOrigin>[
    UNKNOWN,
    CHAT,
    STATUS,
    CHANNELS,
    META_AI,
    UGC,
  ];

  static final $core.List<ContextInfo_ForwardOrigin?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 5);
  static ContextInfo_ForwardOrigin? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const ContextInfo_ForwardOrigin._(super.value, super.name);
}

class ContextInfo_StatusSourceType extends $pb.ProtobufEnum {
  static const ContextInfo_StatusSourceType IMAGE =
      ContextInfo_StatusSourceType._(0, _omitEnumNames ? '' : 'IMAGE');
  static const ContextInfo_StatusSourceType VIDEO =
      ContextInfo_StatusSourceType._(1, _omitEnumNames ? '' : 'VIDEO');
  static const ContextInfo_StatusSourceType GIF =
      ContextInfo_StatusSourceType._(2, _omitEnumNames ? '' : 'GIF');
  static const ContextInfo_StatusSourceType AUDIO =
      ContextInfo_StatusSourceType._(3, _omitEnumNames ? '' : 'AUDIO');
  static const ContextInfo_StatusSourceType TEXT =
      ContextInfo_StatusSourceType._(4, _omitEnumNames ? '' : 'TEXT');
  static const ContextInfo_StatusSourceType MUSIC_STANDALONE =
      ContextInfo_StatusSourceType._(
          5, _omitEnumNames ? '' : 'MUSIC_STANDALONE');

  static const $core.List<ContextInfo_StatusSourceType> values =
      <ContextInfo_StatusSourceType>[
    IMAGE,
    VIDEO,
    GIF,
    AUDIO,
    TEXT,
    MUSIC_STANDALONE,
  ];

  static final $core.List<ContextInfo_StatusSourceType?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 5);
  static ContextInfo_StatusSourceType? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const ContextInfo_StatusSourceType._(super.value, super.name);
}

class ContextInfo_PairedMediaType extends $pb.ProtobufEnum {
  static const ContextInfo_PairedMediaType NOT_PAIRED_MEDIA =
      ContextInfo_PairedMediaType._(
          0, _omitEnumNames ? '' : 'NOT_PAIRED_MEDIA');
  static const ContextInfo_PairedMediaType SD_VIDEO_PARENT =
      ContextInfo_PairedMediaType._(1, _omitEnumNames ? '' : 'SD_VIDEO_PARENT');
  static const ContextInfo_PairedMediaType HD_VIDEO_CHILD =
      ContextInfo_PairedMediaType._(2, _omitEnumNames ? '' : 'HD_VIDEO_CHILD');
  static const ContextInfo_PairedMediaType SD_IMAGE_PARENT =
      ContextInfo_PairedMediaType._(3, _omitEnumNames ? '' : 'SD_IMAGE_PARENT');
  static const ContextInfo_PairedMediaType HD_IMAGE_CHILD =
      ContextInfo_PairedMediaType._(4, _omitEnumNames ? '' : 'HD_IMAGE_CHILD');
  static const ContextInfo_PairedMediaType MOTION_PHOTO_PARENT =
      ContextInfo_PairedMediaType._(
          5, _omitEnumNames ? '' : 'MOTION_PHOTO_PARENT');
  static const ContextInfo_PairedMediaType MOTION_PHOTO_CHILD =
      ContextInfo_PairedMediaType._(
          6, _omitEnumNames ? '' : 'MOTION_PHOTO_CHILD');
  static const ContextInfo_PairedMediaType HEVC_VIDEO_PARENT =
      ContextInfo_PairedMediaType._(
          7, _omitEnumNames ? '' : 'HEVC_VIDEO_PARENT');
  static const ContextInfo_PairedMediaType HEVC_VIDEO_CHILD =
      ContextInfo_PairedMediaType._(
          8, _omitEnumNames ? '' : 'HEVC_VIDEO_CHILD');
  static const ContextInfo_PairedMediaType AV1_VIDEO_PARENT =
      ContextInfo_PairedMediaType._(
          9, _omitEnumNames ? '' : 'AV1_VIDEO_PARENT');
  static const ContextInfo_PairedMediaType AV1_VIDEO_CHILD =
      ContextInfo_PairedMediaType._(
          10, _omitEnumNames ? '' : 'AV1_VIDEO_CHILD');
  static const ContextInfo_PairedMediaType STREAMED_VIDEO_PARENT =
      ContextInfo_PairedMediaType._(
          11, _omitEnumNames ? '' : 'STREAMED_VIDEO_PARENT');
  static const ContextInfo_PairedMediaType STREAMED_VIDEO_CHILD =
      ContextInfo_PairedMediaType._(
          12, _omitEnumNames ? '' : 'STREAMED_VIDEO_CHILD');
  static const ContextInfo_PairedMediaType ORIGINAL_VIDEO_CHILD =
      ContextInfo_PairedMediaType._(
          13, _omitEnumNames ? '' : 'ORIGINAL_VIDEO_CHILD');
  static const ContextInfo_PairedMediaType ORIGINAL_IMAGE_CHILD =
      ContextInfo_PairedMediaType._(
          14, _omitEnumNames ? '' : 'ORIGINAL_IMAGE_CHILD');
  static const ContextInfo_PairedMediaType STREAMED_HEVC_VIDEO_CHILD =
      ContextInfo_PairedMediaType._(
          15, _omitEnumNames ? '' : 'STREAMED_HEVC_VIDEO_CHILD');
  static const ContextInfo_PairedMediaType AVIF_IMAGE_CHILD =
      ContextInfo_PairedMediaType._(
          16, _omitEnumNames ? '' : 'AVIF_IMAGE_CHILD');

  static const $core.List<ContextInfo_PairedMediaType> values =
      <ContextInfo_PairedMediaType>[
    NOT_PAIRED_MEDIA,
    SD_VIDEO_PARENT,
    HD_VIDEO_CHILD,
    SD_IMAGE_PARENT,
    HD_IMAGE_CHILD,
    MOTION_PHOTO_PARENT,
    MOTION_PHOTO_CHILD,
    HEVC_VIDEO_PARENT,
    HEVC_VIDEO_CHILD,
    AV1_VIDEO_PARENT,
    AV1_VIDEO_CHILD,
    STREAMED_VIDEO_PARENT,
    STREAMED_VIDEO_CHILD,
    ORIGINAL_VIDEO_CHILD,
    ORIGINAL_IMAGE_CHILD,
    STREAMED_HEVC_VIDEO_CHILD,
    AVIF_IMAGE_CHILD,
  ];

  static final $core.List<ContextInfo_PairedMediaType?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 16);
  static ContextInfo_PairedMediaType? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const ContextInfo_PairedMediaType._(super.value, super.name);
}

class ContextInfo_StatusAttributionType extends $pb.ProtobufEnum {
  static const ContextInfo_StatusAttributionType NONE =
      ContextInfo_StatusAttributionType._(0, _omitEnumNames ? '' : 'NONE');
  static const ContextInfo_StatusAttributionType RESHARED_FROM_MENTION =
      ContextInfo_StatusAttributionType._(
          1, _omitEnumNames ? '' : 'RESHARED_FROM_MENTION');
  static const ContextInfo_StatusAttributionType RESHARED_FROM_POST =
      ContextInfo_StatusAttributionType._(
          2, _omitEnumNames ? '' : 'RESHARED_FROM_POST');
  static const ContextInfo_StatusAttributionType RESHARED_FROM_POST_MANY_TIMES =
      ContextInfo_StatusAttributionType._(
          3, _omitEnumNames ? '' : 'RESHARED_FROM_POST_MANY_TIMES');
  static const ContextInfo_StatusAttributionType FORWARDED_FROM_STATUS =
      ContextInfo_StatusAttributionType._(
          4, _omitEnumNames ? '' : 'FORWARDED_FROM_STATUS');

  static const $core.List<ContextInfo_StatusAttributionType> values =
      <ContextInfo_StatusAttributionType>[
    NONE,
    RESHARED_FROM_MENTION,
    RESHARED_FROM_POST,
    RESHARED_FROM_POST_MANY_TIMES,
    FORWARDED_FROM_STATUS,
  ];

  static final $core.List<ContextInfo_StatusAttributionType?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 4);
  static ContextInfo_StatusAttributionType? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const ContextInfo_StatusAttributionType._(super.value, super.name);
}

class ContextInfo_BusinessInteractionPills_EntryPoint extends $pb.ProtobufEnum {
  static const ContextInfo_BusinessInteractionPills_EntryPoint
      ENTRY_POINT_UNKNOWN = ContextInfo_BusinessInteractionPills_EntryPoint._(
          0, _omitEnumNames ? '' : 'ENTRY_POINT_UNKNOWN');
  static const ContextInfo_BusinessInteractionPills_EntryPoint P2P_LINK_SHARE =
      ContextInfo_BusinessInteractionPills_EntryPoint._(
          1, _omitEnumNames ? '' : 'P2P_LINK_SHARE');
  static const ContextInfo_BusinessInteractionPills_EntryPoint
      CONTACT_CARD_SHARING = ContextInfo_BusinessInteractionPills_EntryPoint._(
          2, _omitEnumNames ? '' : 'CONTACT_CARD_SHARING');
  static const ContextInfo_BusinessInteractionPills_EntryPoint PHONE_NUMBER =
      ContextInfo_BusinessInteractionPills_EntryPoint._(
          3, _omitEnumNames ? '' : 'PHONE_NUMBER');
  static const ContextInfo_BusinessInteractionPills_EntryPoint STATUS =
      ContextInfo_BusinessInteractionPills_EntryPoint._(
          4, _omitEnumNames ? '' : 'STATUS');
  static const ContextInfo_BusinessInteractionPills_EntryPoint
      IN_THREAD_CONTEXT_CARD =
      ContextInfo_BusinessInteractionPills_EntryPoint._(
          5, _omitEnumNames ? '' : 'IN_THREAD_CONTEXT_CARD');

  static const $core.List<ContextInfo_BusinessInteractionPills_EntryPoint>
      values = <ContextInfo_BusinessInteractionPills_EntryPoint>[
    ENTRY_POINT_UNKNOWN,
    P2P_LINK_SHARE,
    CONTACT_CARD_SHARING,
    PHONE_NUMBER,
    STATUS,
    IN_THREAD_CONTEXT_CARD,
  ];

  static final $core.List<ContextInfo_BusinessInteractionPills_EntryPoint?>
      _byValue = $pb.ProtobufEnum.$_initByValueList(values, 5);
  static ContextInfo_BusinessInteractionPills_EntryPoint? valueOf(
          $core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const ContextInfo_BusinessInteractionPills_EntryPoint._(
      super.value, super.name);
}

class ContextInfo_BusinessInteractionPills_PillType extends $pb.ProtobufEnum {
  static const ContextInfo_BusinessInteractionPills_PillType UNKNOWN =
      ContextInfo_BusinessInteractionPills_PillType._(
          0, _omitEnumNames ? '' : 'UNKNOWN');
  static const ContextInfo_BusinessInteractionPills_PillType VIEW_BUSINESS =
      ContextInfo_BusinessInteractionPills_PillType._(
          1, _omitEnumNames ? '' : 'VIEW_BUSINESS');
  static const ContextInfo_BusinessInteractionPills_PillType CHAT =
      ContextInfo_BusinessInteractionPills_PillType._(
          2, _omitEnumNames ? '' : 'CHAT');
  static const ContextInfo_BusinessInteractionPills_PillType CALL =
      ContextInfo_BusinessInteractionPills_PillType._(
          3, _omitEnumNames ? '' : 'CALL');
  static const ContextInfo_BusinessInteractionPills_PillType CATALOG =
      ContextInfo_BusinessInteractionPills_PillType._(
          4, _omitEnumNames ? '' : 'CATALOG');
  static const ContextInfo_BusinessInteractionPills_PillType CHANNEL =
      ContextInfo_BusinessInteractionPills_PillType._(
          5, _omitEnumNames ? '' : 'CHANNEL');
  static const ContextInfo_BusinessInteractionPills_PillType BOOK_APPOINTMENT =
      ContextInfo_BusinessInteractionPills_PillType._(
          6, _omitEnumNames ? '' : 'BOOK_APPOINTMENT');
  static const ContextInfo_BusinessInteractionPills_PillType OFFERS =
      ContextInfo_BusinessInteractionPills_PillType._(
          7, _omitEnumNames ? '' : 'OFFERS');
  static const ContextInfo_BusinessInteractionPills_PillType BESTSELLERS =
      ContextInfo_BusinessInteractionPills_PillType._(
          8, _omitEnumNames ? '' : 'BESTSELLERS');
  static const ContextInfo_BusinessInteractionPills_PillType MENU =
      ContextInfo_BusinessInteractionPills_PillType._(
          9, _omitEnumNames ? '' : 'MENU');
  static const ContextInfo_BusinessInteractionPills_PillType ABOUT =
      ContextInfo_BusinessInteractionPills_PillType._(
          10, _omitEnumNames ? '' : 'ABOUT');
  static const ContextInfo_BusinessInteractionPills_PillType SHOP =
      ContextInfo_BusinessInteractionPills_PillType._(
          11, _omitEnumNames ? '' : 'SHOP');
  static const ContextInfo_BusinessInteractionPills_PillType ORDER =
      ContextInfo_BusinessInteractionPills_PillType._(
          12, _omitEnumNames ? '' : 'ORDER');

  static const $core.List<ContextInfo_BusinessInteractionPills_PillType>
      values = <ContextInfo_BusinessInteractionPills_PillType>[
    UNKNOWN,
    VIEW_BUSINESS,
    CHAT,
    CALL,
    CATALOG,
    CHANNEL,
    BOOK_APPOINTMENT,
    OFFERS,
    BESTSELLERS,
    MENU,
    ABOUT,
    SHOP,
    ORDER,
  ];

  static final $core.List<ContextInfo_BusinessInteractionPills_PillType?>
      _byValue = $pb.ProtobufEnum.$_initByValueList(values, 12);
  static ContextInfo_BusinessInteractionPills_PillType? valueOf(
          $core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const ContextInfo_BusinessInteractionPills_PillType._(
      super.value, super.name);
}

class ContextInfo_StatusAudienceMetadata_AudienceType extends $pb.ProtobufEnum {
  static const ContextInfo_StatusAudienceMetadata_AudienceType UNKNOWN =
      ContextInfo_StatusAudienceMetadata_AudienceType._(
          0, _omitEnumNames ? '' : 'UNKNOWN');
  static const ContextInfo_StatusAudienceMetadata_AudienceType CLOSE_FRIENDS =
      ContextInfo_StatusAudienceMetadata_AudienceType._(
          1, _omitEnumNames ? '' : 'CLOSE_FRIENDS');
  static const ContextInfo_StatusAudienceMetadata_AudienceType CUSTOM_LIST =
      ContextInfo_StatusAudienceMetadata_AudienceType._(
          2, _omitEnumNames ? '' : 'CUSTOM_LIST');
  static const ContextInfo_StatusAudienceMetadata_AudienceType ORG =
      ContextInfo_StatusAudienceMetadata_AudienceType._(
          3, _omitEnumNames ? '' : 'ORG');

  static const $core.List<ContextInfo_StatusAudienceMetadata_AudienceType>
      values = <ContextInfo_StatusAudienceMetadata_AudienceType>[
    UNKNOWN,
    CLOSE_FRIENDS,
    CUSTOM_LIST,
    ORG,
  ];

  static final $core.List<ContextInfo_StatusAudienceMetadata_AudienceType?>
      _byValue = $pb.ProtobufEnum.$_initByValueList(values, 3);
  static ContextInfo_StatusAudienceMetadata_AudienceType? valueOf(
          $core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const ContextInfo_StatusAudienceMetadata_AudienceType._(
      super.value, super.name);
}

class ContextInfo_DataSharingContext_DataSharingFlags extends $pb.ProtobufEnum {
  static const ContextInfo_DataSharingContext_DataSharingFlags
      SHOW_MM_DISCLOSURE_ON_CLICK =
      ContextInfo_DataSharingContext_DataSharingFlags._(
          1, _omitEnumNames ? '' : 'SHOW_MM_DISCLOSURE_ON_CLICK');
  static const ContextInfo_DataSharingContext_DataSharingFlags
      SHOW_MM_DISCLOSURE_ON_READ =
      ContextInfo_DataSharingContext_DataSharingFlags._(
          2, _omitEnumNames ? '' : 'SHOW_MM_DISCLOSURE_ON_READ');

  static const $core.List<ContextInfo_DataSharingContext_DataSharingFlags>
      values = <ContextInfo_DataSharingContext_DataSharingFlags>[
    SHOW_MM_DISCLOSURE_ON_CLICK,
    SHOW_MM_DISCLOSURE_ON_READ,
  ];

  static final $core
      .Map<$core.int, ContextInfo_DataSharingContext_DataSharingFlags>
      _byValue = $pb.ProtobufEnum.initByValue(values);
  static ContextInfo_DataSharingContext_DataSharingFlags? valueOf(
          $core.int value) =>
      _byValue[value];

  const ContextInfo_DataSharingContext_DataSharingFlags._(
      super.value, super.name);
}

class ContextInfo_ForwardedNewsletterMessageInfo_ContentType
    extends $pb.ProtobufEnum {
  static const ContextInfo_ForwardedNewsletterMessageInfo_ContentType UPDATE =
      ContextInfo_ForwardedNewsletterMessageInfo_ContentType._(
          1, _omitEnumNames ? '' : 'UPDATE');
  static const ContextInfo_ForwardedNewsletterMessageInfo_ContentType
      UPDATE_CARD = ContextInfo_ForwardedNewsletterMessageInfo_ContentType._(
          2, _omitEnumNames ? '' : 'UPDATE_CARD');
  static const ContextInfo_ForwardedNewsletterMessageInfo_ContentType
      LINK_CARD = ContextInfo_ForwardedNewsletterMessageInfo_ContentType._(
          3, _omitEnumNames ? '' : 'LINK_CARD');

  static const $core
      .List<ContextInfo_ForwardedNewsletterMessageInfo_ContentType>
      values = <ContextInfo_ForwardedNewsletterMessageInfo_ContentType>[
    UPDATE,
    UPDATE_CARD,
    LINK_CARD,
  ];

  static final $core
      .List<ContextInfo_ForwardedNewsletterMessageInfo_ContentType?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 3);
  static ContextInfo_ForwardedNewsletterMessageInfo_ContentType? valueOf(
          $core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const ContextInfo_ForwardedNewsletterMessageInfo_ContentType._(
      super.value, super.name);
}

class ContextInfo_ExternalAdReplyInfo_AdType extends $pb.ProtobufEnum {
  static const ContextInfo_ExternalAdReplyInfo_AdType CTWA =
      ContextInfo_ExternalAdReplyInfo_AdType._(0, _omitEnumNames ? '' : 'CTWA');
  static const ContextInfo_ExternalAdReplyInfo_AdType CAWC =
      ContextInfo_ExternalAdReplyInfo_AdType._(1, _omitEnumNames ? '' : 'CAWC');

  static const $core.List<ContextInfo_ExternalAdReplyInfo_AdType> values =
      <ContextInfo_ExternalAdReplyInfo_AdType>[
    CTWA,
    CAWC,
  ];

  static final $core.List<ContextInfo_ExternalAdReplyInfo_AdType?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 1);
  static ContextInfo_ExternalAdReplyInfo_AdType? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const ContextInfo_ExternalAdReplyInfo_AdType._(super.value, super.name);
}

class ContextInfo_ExternalAdReplyInfo_MediaType extends $pb.ProtobufEnum {
  static const ContextInfo_ExternalAdReplyInfo_MediaType NONE =
      ContextInfo_ExternalAdReplyInfo_MediaType._(
          0, _omitEnumNames ? '' : 'NONE');
  static const ContextInfo_ExternalAdReplyInfo_MediaType IMAGE =
      ContextInfo_ExternalAdReplyInfo_MediaType._(
          1, _omitEnumNames ? '' : 'IMAGE');
  static const ContextInfo_ExternalAdReplyInfo_MediaType VIDEO =
      ContextInfo_ExternalAdReplyInfo_MediaType._(
          2, _omitEnumNames ? '' : 'VIDEO');

  static const $core.List<ContextInfo_ExternalAdReplyInfo_MediaType> values =
      <ContextInfo_ExternalAdReplyInfo_MediaType>[
    NONE,
    IMAGE,
    VIDEO,
  ];

  static final $core.List<ContextInfo_ExternalAdReplyInfo_MediaType?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 2);
  static ContextInfo_ExternalAdReplyInfo_MediaType? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const ContextInfo_ExternalAdReplyInfo_MediaType._(super.value, super.name);
}

class ContextInfo_AdReplyInfo_MediaType extends $pb.ProtobufEnum {
  static const ContextInfo_AdReplyInfo_MediaType NONE =
      ContextInfo_AdReplyInfo_MediaType._(0, _omitEnumNames ? '' : 'NONE');
  static const ContextInfo_AdReplyInfo_MediaType IMAGE =
      ContextInfo_AdReplyInfo_MediaType._(1, _omitEnumNames ? '' : 'IMAGE');
  static const ContextInfo_AdReplyInfo_MediaType VIDEO =
      ContextInfo_AdReplyInfo_MediaType._(2, _omitEnumNames ? '' : 'VIDEO');

  static const $core.List<ContextInfo_AdReplyInfo_MediaType> values =
      <ContextInfo_AdReplyInfo_MediaType>[
    NONE,
    IMAGE,
    VIDEO,
  ];

  static final $core.List<ContextInfo_AdReplyInfo_MediaType?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 2);
  static ContextInfo_AdReplyInfo_MediaType? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const ContextInfo_AdReplyInfo_MediaType._(super.value, super.name);
}

class MessageAssociation_AssociationType extends $pb.ProtobufEnum {
  static const MessageAssociation_AssociationType UNKNOWN =
      MessageAssociation_AssociationType._(0, _omitEnumNames ? '' : 'UNKNOWN');
  static const MessageAssociation_AssociationType MEDIA_ALBUM =
      MessageAssociation_AssociationType._(
          1, _omitEnumNames ? '' : 'MEDIA_ALBUM');
  static const MessageAssociation_AssociationType BOT_PLUGIN =
      MessageAssociation_AssociationType._(
          2, _omitEnumNames ? '' : 'BOT_PLUGIN');
  static const MessageAssociation_AssociationType EVENT_COVER_IMAGE =
      MessageAssociation_AssociationType._(
          3, _omitEnumNames ? '' : 'EVENT_COVER_IMAGE');
  static const MessageAssociation_AssociationType STATUS_POLL =
      MessageAssociation_AssociationType._(
          4, _omitEnumNames ? '' : 'STATUS_POLL');
  static const MessageAssociation_AssociationType HD_VIDEO_DUAL_UPLOAD =
      MessageAssociation_AssociationType._(
          5, _omitEnumNames ? '' : 'HD_VIDEO_DUAL_UPLOAD');
  static const MessageAssociation_AssociationType STATUS_EXTERNAL_RESHARE =
      MessageAssociation_AssociationType._(
          6, _omitEnumNames ? '' : 'STATUS_EXTERNAL_RESHARE');
  static const MessageAssociation_AssociationType MEDIA_POLL =
      MessageAssociation_AssociationType._(
          7, _omitEnumNames ? '' : 'MEDIA_POLL');
  static const MessageAssociation_AssociationType STATUS_ADD_YOURS =
      MessageAssociation_AssociationType._(
          8, _omitEnumNames ? '' : 'STATUS_ADD_YOURS');
  static const MessageAssociation_AssociationType STATUS_NOTIFICATION =
      MessageAssociation_AssociationType._(
          9, _omitEnumNames ? '' : 'STATUS_NOTIFICATION');
  static const MessageAssociation_AssociationType HD_IMAGE_DUAL_UPLOAD =
      MessageAssociation_AssociationType._(
          10, _omitEnumNames ? '' : 'HD_IMAGE_DUAL_UPLOAD');
  static const MessageAssociation_AssociationType STICKER_ANNOTATION =
      MessageAssociation_AssociationType._(
          11, _omitEnumNames ? '' : 'STICKER_ANNOTATION');
  static const MessageAssociation_AssociationType MOTION_PHOTO =
      MessageAssociation_AssociationType._(
          12, _omitEnumNames ? '' : 'MOTION_PHOTO');
  static const MessageAssociation_AssociationType STATUS_LINK_ACTION =
      MessageAssociation_AssociationType._(
          13, _omitEnumNames ? '' : 'STATUS_LINK_ACTION');
  static const MessageAssociation_AssociationType VIEW_ALL_REPLIES =
      MessageAssociation_AssociationType._(
          14, _omitEnumNames ? '' : 'VIEW_ALL_REPLIES');
  static const MessageAssociation_AssociationType STATUS_ADD_YOURS_AI_IMAGINE =
      MessageAssociation_AssociationType._(
          15, _omitEnumNames ? '' : 'STATUS_ADD_YOURS_AI_IMAGINE');
  static const MessageAssociation_AssociationType STATUS_QUESTION =
      MessageAssociation_AssociationType._(
          16, _omitEnumNames ? '' : 'STATUS_QUESTION');
  static const MessageAssociation_AssociationType STATUS_ADD_YOURS_DIWALI =
      MessageAssociation_AssociationType._(
          17, _omitEnumNames ? '' : 'STATUS_ADD_YOURS_DIWALI');
  static const MessageAssociation_AssociationType STATUS_REACTION =
      MessageAssociation_AssociationType._(
          18, _omitEnumNames ? '' : 'STATUS_REACTION');
  static const MessageAssociation_AssociationType HEVC_VIDEO_DUAL_UPLOAD =
      MessageAssociation_AssociationType._(
          19, _omitEnumNames ? '' : 'HEVC_VIDEO_DUAL_UPLOAD');
  static const MessageAssociation_AssociationType POLL_ADD_OPTION =
      MessageAssociation_AssociationType._(
          20, _omitEnumNames ? '' : 'POLL_ADD_OPTION');
  static const MessageAssociation_AssociationType AV1_VIDEO_DUAL_UPLOAD =
      MessageAssociation_AssociationType._(
          21, _omitEnumNames ? '' : 'AV1_VIDEO_DUAL_UPLOAD');
  static const MessageAssociation_AssociationType
      STREAMED_HD_VIDEO_DUAL_UPLOAD = MessageAssociation_AssociationType._(
          22, _omitEnumNames ? '' : 'STREAMED_HD_VIDEO_DUAL_UPLOAD');
  static const MessageAssociation_AssociationType ORIGINAL_VIDEO_DUAL_UPLOAD =
      MessageAssociation_AssociationType._(
          23, _omitEnumNames ? '' : 'ORIGINAL_VIDEO_DUAL_UPLOAD');
  static const MessageAssociation_AssociationType ORIGINAL_IMAGE_DUAL_UPLOAD =
      MessageAssociation_AssociationType._(
          24, _omitEnumNames ? '' : 'ORIGINAL_IMAGE_DUAL_UPLOAD');
  static const MessageAssociation_AssociationType
      STREAMED_HEVC_VIDEO_DUAL_UPLOAD = MessageAssociation_AssociationType._(
          25, _omitEnumNames ? '' : 'STREAMED_HEVC_VIDEO_DUAL_UPLOAD');
  static const MessageAssociation_AssociationType AVIF_IMAGE_DUAL_UPLOAD =
      MessageAssociation_AssociationType._(
          26, _omitEnumNames ? '' : 'AVIF_IMAGE_DUAL_UPLOAD');

  static const $core.List<MessageAssociation_AssociationType> values =
      <MessageAssociation_AssociationType>[
    UNKNOWN,
    MEDIA_ALBUM,
    BOT_PLUGIN,
    EVENT_COVER_IMAGE,
    STATUS_POLL,
    HD_VIDEO_DUAL_UPLOAD,
    STATUS_EXTERNAL_RESHARE,
    MEDIA_POLL,
    STATUS_ADD_YOURS,
    STATUS_NOTIFICATION,
    HD_IMAGE_DUAL_UPLOAD,
    STICKER_ANNOTATION,
    MOTION_PHOTO,
    STATUS_LINK_ACTION,
    VIEW_ALL_REPLIES,
    STATUS_ADD_YOURS_AI_IMAGINE,
    STATUS_QUESTION,
    STATUS_ADD_YOURS_DIWALI,
    STATUS_REACTION,
    HEVC_VIDEO_DUAL_UPLOAD,
    POLL_ADD_OPTION,
    AV1_VIDEO_DUAL_UPLOAD,
    STREAMED_HD_VIDEO_DUAL_UPLOAD,
    ORIGINAL_VIDEO_DUAL_UPLOAD,
    ORIGINAL_IMAGE_DUAL_UPLOAD,
    STREAMED_HEVC_VIDEO_DUAL_UPLOAD,
    AVIF_IMAGE_DUAL_UPLOAD,
  ];

  static final $core.List<MessageAssociation_AssociationType?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 26);
  static MessageAssociation_AssociationType? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const MessageAssociation_AssociationType._(super.value, super.name);
}

class ThreadID_ThreadType extends $pb.ProtobufEnum {
  static const ThreadID_ThreadType UNKNOWN =
      ThreadID_ThreadType._(0, _omitEnumNames ? '' : 'UNKNOWN');
  static const ThreadID_ThreadType VIEW_REPLIES =
      ThreadID_ThreadType._(1, _omitEnumNames ? '' : 'VIEW_REPLIES');
  static const ThreadID_ThreadType AI_THREAD =
      ThreadID_ThreadType._(2, _omitEnumNames ? '' : 'AI_THREAD');

  static const $core.List<ThreadID_ThreadType> values = <ThreadID_ThreadType>[
    UNKNOWN,
    VIEW_REPLIES,
    AI_THREAD,
  ];

  static final $core.List<ThreadID_ThreadType?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 2);
  static ThreadID_ThreadType? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const ThreadID_ThreadType._(super.value, super.name);
}

class MessageContextInfo_MessageAddonExpiryType extends $pb.ProtobufEnum {
  static const MessageContextInfo_MessageAddonExpiryType STATIC =
      MessageContextInfo_MessageAddonExpiryType._(
          1, _omitEnumNames ? '' : 'STATIC');
  static const MessageContextInfo_MessageAddonExpiryType DEPENDENT_ON_PARENT =
      MessageContextInfo_MessageAddonExpiryType._(
          2, _omitEnumNames ? '' : 'DEPENDENT_ON_PARENT');

  static const $core.List<MessageContextInfo_MessageAddonExpiryType> values =
      <MessageContextInfo_MessageAddonExpiryType>[
    STATIC,
    DEPENDENT_ON_PARENT,
  ];

  static final $core.Map<$core.int, MessageContextInfo_MessageAddonExpiryType>
      _byValue = $pb.ProtobufEnum.initByValue(values);
  static MessageContextInfo_MessageAddonExpiryType? valueOf($core.int value) =>
      _byValue[value];

  const MessageContextInfo_MessageAddonExpiryType._(super.value, super.name);
}

class InteractiveAnnotation_StatusLinkType extends $pb.ProtobufEnum {
  static const InteractiveAnnotation_StatusLinkType RASTERIZED_LINK_PREVIEW =
      InteractiveAnnotation_StatusLinkType._(
          1, _omitEnumNames ? '' : 'RASTERIZED_LINK_PREVIEW');
  static const InteractiveAnnotation_StatusLinkType RASTERIZED_LINK_TRUNCATED =
      InteractiveAnnotation_StatusLinkType._(
          2, _omitEnumNames ? '' : 'RASTERIZED_LINK_TRUNCATED');
  static const InteractiveAnnotation_StatusLinkType RASTERIZED_LINK_FULL_URL =
      InteractiveAnnotation_StatusLinkType._(
          3, _omitEnumNames ? '' : 'RASTERIZED_LINK_FULL_URL');

  static const $core.List<InteractiveAnnotation_StatusLinkType> values =
      <InteractiveAnnotation_StatusLinkType>[
    RASTERIZED_LINK_PREVIEW,
    RASTERIZED_LINK_TRUNCATED,
    RASTERIZED_LINK_FULL_URL,
  ];

  static final $core.List<InteractiveAnnotation_StatusLinkType?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 3);
  static InteractiveAnnotation_StatusLinkType? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const InteractiveAnnotation_StatusLinkType._(super.value, super.name);
}

class StatusPixKey_KeyType extends $pb.ProtobufEnum {
  static const StatusPixKey_KeyType UNKNOWN =
      StatusPixKey_KeyType._(0, _omitEnumNames ? '' : 'UNKNOWN');
  static const StatusPixKey_KeyType CPF =
      StatusPixKey_KeyType._(1, _omitEnumNames ? '' : 'CPF');
  static const StatusPixKey_KeyType CNPJ =
      StatusPixKey_KeyType._(2, _omitEnumNames ? '' : 'CNPJ');
  static const StatusPixKey_KeyType PHONE =
      StatusPixKey_KeyType._(3, _omitEnumNames ? '' : 'PHONE');
  static const StatusPixKey_KeyType EMAIL =
      StatusPixKey_KeyType._(4, _omitEnumNames ? '' : 'EMAIL');
  static const StatusPixKey_KeyType EVP =
      StatusPixKey_KeyType._(5, _omitEnumNames ? '' : 'EVP');

  static const $core.List<StatusPixKey_KeyType> values = <StatusPixKey_KeyType>[
    UNKNOWN,
    CPF,
    CNPJ,
    PHONE,
    EMAIL,
    EVP,
  ];

  static final $core.List<StatusPixKey_KeyType?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 5);
  static StatusPixKey_KeyType? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const StatusPixKey_KeyType._(super.value, super.name);
}

class HydratedTemplateButton_HydratedURLButton_WebviewPresentationType
    extends $pb.ProtobufEnum {
  static const HydratedTemplateButton_HydratedURLButton_WebviewPresentationType
      FULL = HydratedTemplateButton_HydratedURLButton_WebviewPresentationType._(
          1, _omitEnumNames ? '' : 'FULL');
  static const HydratedTemplateButton_HydratedURLButton_WebviewPresentationType
      TALL = HydratedTemplateButton_HydratedURLButton_WebviewPresentationType._(
          2, _omitEnumNames ? '' : 'TALL');
  static const HydratedTemplateButton_HydratedURLButton_WebviewPresentationType
      COMPACT =
      HydratedTemplateButton_HydratedURLButton_WebviewPresentationType._(
          3, _omitEnumNames ? '' : 'COMPACT');

  static const $core
      .List<HydratedTemplateButton_HydratedURLButton_WebviewPresentationType>
      values =
      <HydratedTemplateButton_HydratedURLButton_WebviewPresentationType>[
    FULL,
    TALL,
    COMPACT,
  ];

  static final $core
      .List<HydratedTemplateButton_HydratedURLButton_WebviewPresentationType?>
      _byValue = $pb.ProtobufEnum.$_initByValueList(values, 3);
  static HydratedTemplateButton_HydratedURLButton_WebviewPresentationType?
      valueOf($core.int value) =>
          value < 0 || value >= _byValue.length ? null : _byValue[value];

  const HydratedTemplateButton_HydratedURLButton_WebviewPresentationType._(
      super.value, super.name);
}

class PaymentGift_Occasion extends $pb.ProtobufEnum {
  static const PaymentGift_Occasion UNKNOWN =
      PaymentGift_Occasion._(0, _omitEnumNames ? '' : 'UNKNOWN');
  static const PaymentGift_Occasion BIRTHDAY =
      PaymentGift_Occasion._(1, _omitEnumNames ? '' : 'BIRTHDAY');
  static const PaymentGift_Occasion NEW_YEAR =
      PaymentGift_Occasion._(2, _omitEnumNames ? '' : 'NEW_YEAR');
  static const PaymentGift_Occasion CHRISTMAS =
      PaymentGift_Occasion._(3, _omitEnumNames ? '' : 'CHRISTMAS');

  static const $core.List<PaymentGift_Occasion> values = <PaymentGift_Occasion>[
    UNKNOWN,
    BIRTHDAY,
    NEW_YEAR,
    CHRISTMAS,
  ];

  static final $core.List<PaymentGift_Occasion?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 3);
  static PaymentGift_Occasion? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const PaymentGift_Occasion._(super.value, super.name);
}

class PaymentBackground_Type extends $pb.ProtobufEnum {
  static const PaymentBackground_Type UNKNOWN =
      PaymentBackground_Type._(0, _omitEnumNames ? '' : 'UNKNOWN');
  static const PaymentBackground_Type DEFAULT =
      PaymentBackground_Type._(1, _omitEnumNames ? '' : 'DEFAULT');

  static const $core.List<PaymentBackground_Type> values =
      <PaymentBackground_Type>[
    UNKNOWN,
    DEFAULT,
  ];

  static final $core.List<PaymentBackground_Type?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 1);
  static PaymentBackground_Type? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const PaymentBackground_Type._(super.value, super.name);
}

class DisappearingMode_Trigger extends $pb.ProtobufEnum {
  static const DisappearingMode_Trigger UNKNOWN =
      DisappearingMode_Trigger._(0, _omitEnumNames ? '' : 'UNKNOWN');
  static const DisappearingMode_Trigger CHAT_SETTING =
      DisappearingMode_Trigger._(1, _omitEnumNames ? '' : 'CHAT_SETTING');
  static const DisappearingMode_Trigger ACCOUNT_SETTING =
      DisappearingMode_Trigger._(2, _omitEnumNames ? '' : 'ACCOUNT_SETTING');
  static const DisappearingMode_Trigger BULK_CHANGE =
      DisappearingMode_Trigger._(3, _omitEnumNames ? '' : 'BULK_CHANGE');
  static const DisappearingMode_Trigger BIZ_SUPPORTS_FB_HOSTING =
      DisappearingMode_Trigger._(
          4, _omitEnumNames ? '' : 'BIZ_SUPPORTS_FB_HOSTING');
  static const DisappearingMode_Trigger UNKNOWN_GROUPS =
      DisappearingMode_Trigger._(5, _omitEnumNames ? '' : 'UNKNOWN_GROUPS');

  static const $core.List<DisappearingMode_Trigger> values =
      <DisappearingMode_Trigger>[
    UNKNOWN,
    CHAT_SETTING,
    ACCOUNT_SETTING,
    BULK_CHANGE,
    BIZ_SUPPORTS_FB_HOSTING,
    UNKNOWN_GROUPS,
  ];

  static final $core.List<DisappearingMode_Trigger?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 5);
  static DisappearingMode_Trigger? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const DisappearingMode_Trigger._(super.value, super.name);
}

class DisappearingMode_Initiator extends $pb.ProtobufEnum {
  static const DisappearingMode_Initiator CHANGED_IN_CHAT =
      DisappearingMode_Initiator._(0, _omitEnumNames ? '' : 'CHANGED_IN_CHAT');
  static const DisappearingMode_Initiator INITIATED_BY_ME =
      DisappearingMode_Initiator._(1, _omitEnumNames ? '' : 'INITIATED_BY_ME');
  static const DisappearingMode_Initiator INITIATED_BY_OTHER =
      DisappearingMode_Initiator._(
          2, _omitEnumNames ? '' : 'INITIATED_BY_OTHER');
  static const DisappearingMode_Initiator BIZ_UPGRADE_FB_HOSTING =
      DisappearingMode_Initiator._(
          3, _omitEnumNames ? '' : 'BIZ_UPGRADE_FB_HOSTING');

  static const $core.List<DisappearingMode_Initiator> values =
      <DisappearingMode_Initiator>[
    CHANGED_IN_CHAT,
    INITIATED_BY_ME,
    INITIATED_BY_OTHER,
    BIZ_UPGRADE_FB_HOSTING,
  ];

  static final $core.List<DisappearingMode_Initiator?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 3);
  static DisappearingMode_Initiator? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const DisappearingMode_Initiator._(super.value, super.name);
}

class DraftMessageSync_ClearReason extends $pb.ProtobufEnum {
  static const DraftMessageSync_ClearReason CLEAR_REASON_UNKNOWN =
      DraftMessageSync_ClearReason._(
          0, _omitEnumNames ? '' : 'CLEAR_REASON_UNKNOWN');
  static const DraftMessageSync_ClearReason USER_CLEARED =
      DraftMessageSync_ClearReason._(1, _omitEnumNames ? '' : 'USER_CLEARED');
  static const DraftMessageSync_ClearReason SENT =
      DraftMessageSync_ClearReason._(2, _omitEnumNames ? '' : 'SENT');
  static const DraftMessageSync_ClearReason CHAT_LOCKED =
      DraftMessageSync_ClearReason._(3, _omitEnumNames ? '' : 'CHAT_LOCKED');
  static const DraftMessageSync_ClearReason REPLACED_BY_NON_TEXT =
      DraftMessageSync_ClearReason._(
          4, _omitEnumNames ? '' : 'REPLACED_BY_NON_TEXT');

  static const $core.List<DraftMessageSync_ClearReason> values =
      <DraftMessageSync_ClearReason>[
    CLEAR_REASON_UNKNOWN,
    USER_CLEARED,
    SENT,
    CHAT_LOCKED,
    REPLACED_BY_NON_TEXT,
  ];

  static final $core.List<DraftMessageSync_ClearReason?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 4);
  static DraftMessageSync_ClearReason? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const DraftMessageSync_ClearReason._(super.value, super.name);
}

class DraftMessageSync_Action extends $pb.ProtobufEnum {
  static const DraftMessageSync_Action ACTION_UNKNOWN =
      DraftMessageSync_Action._(0, _omitEnumNames ? '' : 'ACTION_UNKNOWN');
  static const DraftMessageSync_Action SET =
      DraftMessageSync_Action._(1, _omitEnumNames ? '' : 'SET');
  static const DraftMessageSync_Action CLEAR =
      DraftMessageSync_Action._(2, _omitEnumNames ? '' : 'CLEAR');

  static const $core.List<DraftMessageSync_Action> values =
      <DraftMessageSync_Action>[
    ACTION_UNKNOWN,
    SET,
    CLEAR,
  ];

  static final $core.List<DraftMessageSync_Action?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 2);
  static DraftMessageSync_Action? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const DraftMessageSync_Action._(super.value, super.name);
}

class ProcessedVideo_VideoQuality extends $pb.ProtobufEnum {
  static const ProcessedVideo_VideoQuality UNDEFINED =
      ProcessedVideo_VideoQuality._(0, _omitEnumNames ? '' : 'UNDEFINED');
  static const ProcessedVideo_VideoQuality LOW =
      ProcessedVideo_VideoQuality._(1, _omitEnumNames ? '' : 'LOW');
  static const ProcessedVideo_VideoQuality MID =
      ProcessedVideo_VideoQuality._(2, _omitEnumNames ? '' : 'MID');
  static const ProcessedVideo_VideoQuality HIGH =
      ProcessedVideo_VideoQuality._(3, _omitEnumNames ? '' : 'HIGH');

  static const $core.List<ProcessedVideo_VideoQuality> values =
      <ProcessedVideo_VideoQuality>[
    UNDEFINED,
    LOW,
    MID,
    HIGH,
  ];

  static final $core.List<ProcessedVideo_VideoQuality?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 3);
  static ProcessedVideo_VideoQuality? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const ProcessedVideo_VideoQuality._(super.value, super.name);
}

const $core.bool _omitEnumNames =
    $core.bool.fromEnvironment('protobuf.omit_enum_names');
