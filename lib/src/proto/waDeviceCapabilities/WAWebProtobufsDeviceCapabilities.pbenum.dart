// This is a generated file - do not edit.
//
// Generated from waDeviceCapabilities/WAWebProtobufsDeviceCapabilities.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

class DeviceCapabilities_MemberNameTagPrimarySupport extends $pb.ProtobufEnum {
  static const DeviceCapabilities_MemberNameTagPrimarySupport DISABLED =
      DeviceCapabilities_MemberNameTagPrimarySupport._(
          0, _omitEnumNames ? '' : 'DISABLED');
  static const DeviceCapabilities_MemberNameTagPrimarySupport RECEIVER_ENABLED =
      DeviceCapabilities_MemberNameTagPrimarySupport._(
          1, _omitEnumNames ? '' : 'RECEIVER_ENABLED');
  static const DeviceCapabilities_MemberNameTagPrimarySupport SENDER_ENABLED =
      DeviceCapabilities_MemberNameTagPrimarySupport._(
          2, _omitEnumNames ? '' : 'SENDER_ENABLED');

  static const $core.List<DeviceCapabilities_MemberNameTagPrimarySupport>
      values = <DeviceCapabilities_MemberNameTagPrimarySupport>[
    DISABLED,
    RECEIVER_ENABLED,
    SENDER_ENABLED,
  ];

  static final $core.List<DeviceCapabilities_MemberNameTagPrimarySupport?>
      _byValue = $pb.ProtobufEnum.$_initByValueList(values, 2);
  static DeviceCapabilities_MemberNameTagPrimarySupport? valueOf(
          $core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const DeviceCapabilities_MemberNameTagPrimarySupport._(
      super.value, super.name);
}

class DeviceCapabilities_ChatLockSupportLevel extends $pb.ProtobufEnum {
  static const DeviceCapabilities_ChatLockSupportLevel NONE =
      DeviceCapabilities_ChatLockSupportLevel._(
          0, _omitEnumNames ? '' : 'NONE');
  static const DeviceCapabilities_ChatLockSupportLevel MINIMAL =
      DeviceCapabilities_ChatLockSupportLevel._(
          1, _omitEnumNames ? '' : 'MINIMAL');
  static const DeviceCapabilities_ChatLockSupportLevel FULL =
      DeviceCapabilities_ChatLockSupportLevel._(
          2, _omitEnumNames ? '' : 'FULL');

  static const $core.List<DeviceCapabilities_ChatLockSupportLevel> values =
      <DeviceCapabilities_ChatLockSupportLevel>[
    NONE,
    MINIMAL,
    FULL,
  ];

  static final $core.List<DeviceCapabilities_ChatLockSupportLevel?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 2);
  static DeviceCapabilities_ChatLockSupportLevel? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const DeviceCapabilities_ChatLockSupportLevel._(super.value, super.name);
}

class DeviceCapabilities_ReverseHistorySync_Product extends $pb.ProtobufEnum {
  static const DeviceCapabilities_ReverseHistorySync_Product
      PRODUCT_UNSPECIFIED = DeviceCapabilities_ReverseHistorySync_Product._(
          0, _omitEnumNames ? '' : 'PRODUCT_UNSPECIFIED');
  static const DeviceCapabilities_ReverseHistorySync_Product HATCH =
      DeviceCapabilities_ReverseHistorySync_Product._(
          1, _omitEnumNames ? '' : 'HATCH');

  static const $core.List<DeviceCapabilities_ReverseHistorySync_Product>
      values = <DeviceCapabilities_ReverseHistorySync_Product>[
    PRODUCT_UNSPECIFIED,
    HATCH,
  ];

  static final $core.List<DeviceCapabilities_ReverseHistorySync_Product?>
      _byValue = $pb.ProtobufEnum.$_initByValueList(values, 1);
  static DeviceCapabilities_ReverseHistorySync_Product? valueOf(
          $core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const DeviceCapabilities_ReverseHistorySync_Product._(
      super.value, super.name);
}

class DeviceCapabilities_AiThread_SupportLevel extends $pb.ProtobufEnum {
  static const DeviceCapabilities_AiThread_SupportLevel NONE =
      DeviceCapabilities_AiThread_SupportLevel._(
          0, _omitEnumNames ? '' : 'NONE');
  static const DeviceCapabilities_AiThread_SupportLevel INFRA =
      DeviceCapabilities_AiThread_SupportLevel._(
          1, _omitEnumNames ? '' : 'INFRA');
  static const DeviceCapabilities_AiThread_SupportLevel FULL =
      DeviceCapabilities_AiThread_SupportLevel._(
          2, _omitEnumNames ? '' : 'FULL');

  static const $core.List<DeviceCapabilities_AiThread_SupportLevel> values =
      <DeviceCapabilities_AiThread_SupportLevel>[
    NONE,
    INFRA,
    FULL,
  ];

  static final $core.List<DeviceCapabilities_AiThread_SupportLevel?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 2);
  static DeviceCapabilities_AiThread_SupportLevel? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const DeviceCapabilities_AiThread_SupportLevel._(super.value, super.name);
}

const $core.bool _omitEnumNames =
    $core.bool.fromEnvironment('protobuf.omit_enum_names');
