// This is a generated file - do not edit.
//
// Generated from waStatusAttributions/WAStatusAttributions.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

class StatusAttribution_Type extends $pb.ProtobufEnum {
  static const StatusAttribution_Type UNKNOWN =
      StatusAttribution_Type._(0, _omitEnumNames ? '' : 'UNKNOWN');
  static const StatusAttribution_Type RESHARE =
      StatusAttribution_Type._(1, _omitEnumNames ? '' : 'RESHARE');
  static const StatusAttribution_Type EXTERNAL_SHARE =
      StatusAttribution_Type._(2, _omitEnumNames ? '' : 'EXTERNAL_SHARE');
  static const StatusAttribution_Type MUSIC =
      StatusAttribution_Type._(3, _omitEnumNames ? '' : 'MUSIC');
  static const StatusAttribution_Type STATUS_MENTION =
      StatusAttribution_Type._(4, _omitEnumNames ? '' : 'STATUS_MENTION');
  static const StatusAttribution_Type GROUP_STATUS =
      StatusAttribution_Type._(5, _omitEnumNames ? '' : 'GROUP_STATUS');
  static const StatusAttribution_Type RL_ATTRIBUTION =
      StatusAttribution_Type._(6, _omitEnumNames ? '' : 'RL_ATTRIBUTION');
  static const StatusAttribution_Type AI_CREATED =
      StatusAttribution_Type._(7, _omitEnumNames ? '' : 'AI_CREATED');
  static const StatusAttribution_Type LAYOUTS =
      StatusAttribution_Type._(8, _omitEnumNames ? '' : 'LAYOUTS');
  static const StatusAttribution_Type NEWSLETTER_STATUS =
      StatusAttribution_Type._(9, _omitEnumNames ? '' : 'NEWSLETTER_STATUS');
  static const StatusAttribution_Type STATUS_CLOSE_SHARING =
      StatusAttribution_Type._(
          10, _omitEnumNames ? '' : 'STATUS_CLOSE_SHARING');

  static const $core.List<StatusAttribution_Type> values =
      <StatusAttribution_Type>[
    UNKNOWN,
    RESHARE,
    EXTERNAL_SHARE,
    MUSIC,
    STATUS_MENTION,
    GROUP_STATUS,
    RL_ATTRIBUTION,
    AI_CREATED,
    LAYOUTS,
    NEWSLETTER_STATUS,
    STATUS_CLOSE_SHARING,
  ];

  static final $core.List<StatusAttribution_Type?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 10);
  static StatusAttribution_Type? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const StatusAttribution_Type._(super.value, super.name);
}

class StatusAttribution_AiCreatedAttribution_Source extends $pb.ProtobufEnum {
  static const StatusAttribution_AiCreatedAttribution_Source UNKNOWN =
      StatusAttribution_AiCreatedAttribution_Source._(
          0, _omitEnumNames ? '' : 'UNKNOWN');
  static const StatusAttribution_AiCreatedAttribution_Source STATUS_MIMICRY =
      StatusAttribution_AiCreatedAttribution_Source._(
          1, _omitEnumNames ? '' : 'STATUS_MIMICRY');

  static const $core.List<StatusAttribution_AiCreatedAttribution_Source>
      values = <StatusAttribution_AiCreatedAttribution_Source>[
    UNKNOWN,
    STATUS_MIMICRY,
  ];

  static final $core.List<StatusAttribution_AiCreatedAttribution_Source?>
      _byValue = $pb.ProtobufEnum.$_initByValueList(values, 1);
  static StatusAttribution_AiCreatedAttribution_Source? valueOf(
          $core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const StatusAttribution_AiCreatedAttribution_Source._(
      super.value, super.name);
}

class StatusAttribution_RLAttribution_Source extends $pb.ProtobufEnum {
  static const StatusAttribution_RLAttribution_Source UNKNOWN =
      StatusAttribution_RLAttribution_Source._(
          0, _omitEnumNames ? '' : 'UNKNOWN');
  static const StatusAttribution_RLAttribution_Source RAY_BAN_META_GLASSES =
      StatusAttribution_RLAttribution_Source._(
          1, _omitEnumNames ? '' : 'RAY_BAN_META_GLASSES');
  static const StatusAttribution_RLAttribution_Source OAKLEY_META_GLASSES =
      StatusAttribution_RLAttribution_Source._(
          2, _omitEnumNames ? '' : 'OAKLEY_META_GLASSES');
  static const StatusAttribution_RLAttribution_Source HYPERNOVA_GLASSES =
      StatusAttribution_RLAttribution_Source._(
          3, _omitEnumNames ? '' : 'HYPERNOVA_GLASSES');

  static const $core.List<StatusAttribution_RLAttribution_Source> values =
      <StatusAttribution_RLAttribution_Source>[
    UNKNOWN,
    RAY_BAN_META_GLASSES,
    OAKLEY_META_GLASSES,
    HYPERNOVA_GLASSES,
  ];

  static final $core.List<StatusAttribution_RLAttribution_Source?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 3);
  static StatusAttribution_RLAttribution_Source? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const StatusAttribution_RLAttribution_Source._(super.value, super.name);
}

class StatusAttribution_ExternalShare_Source extends $pb.ProtobufEnum {
  static const StatusAttribution_ExternalShare_Source UNKNOWN =
      StatusAttribution_ExternalShare_Source._(
          0, _omitEnumNames ? '' : 'UNKNOWN');
  static const StatusAttribution_ExternalShare_Source INSTAGRAM =
      StatusAttribution_ExternalShare_Source._(
          1, _omitEnumNames ? '' : 'INSTAGRAM');
  static const StatusAttribution_ExternalShare_Source FACEBOOK =
      StatusAttribution_ExternalShare_Source._(
          2, _omitEnumNames ? '' : 'FACEBOOK');
  static const StatusAttribution_ExternalShare_Source MESSENGER =
      StatusAttribution_ExternalShare_Source._(
          3, _omitEnumNames ? '' : 'MESSENGER');
  static const StatusAttribution_ExternalShare_Source SPOTIFY =
      StatusAttribution_ExternalShare_Source._(
          4, _omitEnumNames ? '' : 'SPOTIFY');
  static const StatusAttribution_ExternalShare_Source YOUTUBE =
      StatusAttribution_ExternalShare_Source._(
          5, _omitEnumNames ? '' : 'YOUTUBE');
  static const StatusAttribution_ExternalShare_Source PINTEREST =
      StatusAttribution_ExternalShare_Source._(
          6, _omitEnumNames ? '' : 'PINTEREST');
  static const StatusAttribution_ExternalShare_Source THREADS =
      StatusAttribution_ExternalShare_Source._(
          7, _omitEnumNames ? '' : 'THREADS');
  static const StatusAttribution_ExternalShare_Source APPLE_MUSIC =
      StatusAttribution_ExternalShare_Source._(
          8, _omitEnumNames ? '' : 'APPLE_MUSIC');
  static const StatusAttribution_ExternalShare_Source SHARECHAT =
      StatusAttribution_ExternalShare_Source._(
          9, _omitEnumNames ? '' : 'SHARECHAT');
  static const StatusAttribution_ExternalShare_Source GOOGLE_PHOTOS =
      StatusAttribution_ExternalShare_Source._(
          10, _omitEnumNames ? '' : 'GOOGLE_PHOTOS');
  static const StatusAttribution_ExternalShare_Source SOUNDCLOUD =
      StatusAttribution_ExternalShare_Source._(
          11, _omitEnumNames ? '' : 'SOUNDCLOUD');

  static const $core.List<StatusAttribution_ExternalShare_Source> values =
      <StatusAttribution_ExternalShare_Source>[
    UNKNOWN,
    INSTAGRAM,
    FACEBOOK,
    MESSENGER,
    SPOTIFY,
    YOUTUBE,
    PINTEREST,
    THREADS,
    APPLE_MUSIC,
    SHARECHAT,
    GOOGLE_PHOTOS,
    SOUNDCLOUD,
  ];

  static final $core.List<StatusAttribution_ExternalShare_Source?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 11);
  static StatusAttribution_ExternalShare_Source? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const StatusAttribution_ExternalShare_Source._(super.value, super.name);
}

class StatusAttribution_StatusReshare_Source extends $pb.ProtobufEnum {
  static const StatusAttribution_StatusReshare_Source UNKNOWN =
      StatusAttribution_StatusReshare_Source._(
          0, _omitEnumNames ? '' : 'UNKNOWN');
  static const StatusAttribution_StatusReshare_Source INTERNAL_RESHARE =
      StatusAttribution_StatusReshare_Source._(
          1, _omitEnumNames ? '' : 'INTERNAL_RESHARE');
  static const StatusAttribution_StatusReshare_Source MENTION_RESHARE =
      StatusAttribution_StatusReshare_Source._(
          2, _omitEnumNames ? '' : 'MENTION_RESHARE');
  static const StatusAttribution_StatusReshare_Source CHANNEL_RESHARE =
      StatusAttribution_StatusReshare_Source._(
          3, _omitEnumNames ? '' : 'CHANNEL_RESHARE');
  static const StatusAttribution_StatusReshare_Source FORWARD =
      StatusAttribution_StatusReshare_Source._(
          4, _omitEnumNames ? '' : 'FORWARD');

  static const $core.List<StatusAttribution_StatusReshare_Source> values =
      <StatusAttribution_StatusReshare_Source>[
    UNKNOWN,
    INTERNAL_RESHARE,
    MENTION_RESHARE,
    CHANNEL_RESHARE,
    FORWARD,
  ];

  static final $core.List<StatusAttribution_StatusReshare_Source?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 4);
  static StatusAttribution_StatusReshare_Source? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const StatusAttribution_StatusReshare_Source._(super.value, super.name);
}

const $core.bool _omitEnumNames =
    $core.bool.fromEnvironment('protobuf.omit_enum_names');
