// This is a generated file - do not edit.
//
// Generated from waAea/WAWebProtobufsAea.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

import 'WAWebProtobufsAea.pbenum.dart';

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

export 'WAWebProtobufsAea.pbenum.dart';

class NonE2EEAttestation extends $pb.GeneratedMessage {
  factory NonE2EEAttestation({
    NonE2EEAttestation_AccountType? accountType,
  }) {
    final result = NonE2EEAttestation._();
    if (accountType != null) result.accountType = accountType;
    return result;
  }

  NonE2EEAttestation._();

  factory NonE2EEAttestation.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      NonE2EEAttestation()..mergeFromBuffer(data, registry);
  factory NonE2EEAttestation.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      NonE2EEAttestation()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'NonE2EEAttestation',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'WAWebProtobufsAea'),
      createEmptyInstance: NonE2EEAttestation.$_createMessage)
    ..aE<NonE2EEAttestation_AccountType>(
        1, _omitFieldNames ? '' : 'accountType',
        protoName: 'accountType',
        enumValues: NonE2EEAttestation_AccountType.values)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  NonE2EEAttestation clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  NonE2EEAttestation copyWith(void Function(NonE2EEAttestation) updates) =>
      super.copyWith((message) => updates(message as NonE2EEAttestation))
          as NonE2EEAttestation;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use NonE2EEAttestation() / NonE2EEAttestation.new instead')
  static NonE2EEAttestation create() => NonE2EEAttestation._();
  static $pb.GeneratedMessage $_createMessage() => NonE2EEAttestation._();
  @$core.override
  NonE2EEAttestation createEmptyInstance() => NonE2EEAttestation._();
  @$core.pragma('dart2js:noInline')
  static NonE2EEAttestation getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<NonE2EEAttestation>(
          NonE2EEAttestation.$_createMessage);
  static NonE2EEAttestation? _defaultInstance;

  @$pb.TagNumber(1)
  NonE2EEAttestation_AccountType get accountType => $_getN(0);
  @$pb.TagNumber(1)
  set accountType(NonE2EEAttestation_AccountType value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasAccountType() => $_has(0);
  @$pb.TagNumber(1)
  void clearAccountType() => $_clearField(1);
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
