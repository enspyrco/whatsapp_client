// This is a generated file - do not edit.
//
// Generated from waServerSync/WAWebProtobufsServerSync.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:fixnum/fixnum.dart' as $fixnum;
import 'package:protobuf/protobuf.dart' as $pb;

import 'WAWebProtobufsServerSync.pbenum.dart';

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

export 'WAWebProtobufsServerSync.pbenum.dart';

class SyncdMutation extends $pb.GeneratedMessage {
  factory SyncdMutation({
    SyncdMutation_SyncdOperation? operation,
    SyncdRecord? record,
  }) {
    final result = SyncdMutation._();
    if (operation != null) result.operation = operation;
    if (record != null) result.record = record;
    return result;
  }

  SyncdMutation._();

  factory SyncdMutation.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SyncdMutation()..mergeFromBuffer(data, registry);
  factory SyncdMutation.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SyncdMutation()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SyncdMutation',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufsServerSync'),
      createEmptyInstance: SyncdMutation.$_createMessage)
    ..aE<SyncdMutation_SyncdOperation>(1, _omitFieldNames ? '' : 'operation',
        enumValues: SyncdMutation_SyncdOperation.values)
    ..aOM<SyncdRecord>(2, _omitFieldNames ? '' : 'record',
        subBuilder: SyncdRecord.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SyncdMutation clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SyncdMutation copyWith(void Function(SyncdMutation) updates) =>
      super.copyWith((message) => updates(message as SyncdMutation))
          as SyncdMutation;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use SyncdMutation() / SyncdMutation.new instead')
  static SyncdMutation create() => SyncdMutation._();
  static $pb.GeneratedMessage $_createMessage() => SyncdMutation._();
  @$core.override
  SyncdMutation createEmptyInstance() => SyncdMutation._();
  @$core.pragma('dart2js:noInline')
  static SyncdMutation getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<SyncdMutation>(
          SyncdMutation.$_createMessage);
  static SyncdMutation? _defaultInstance;

  @$pb.TagNumber(1)
  SyncdMutation_SyncdOperation get operation => $_getN(0);
  @$pb.TagNumber(1)
  set operation(SyncdMutation_SyncdOperation value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasOperation() => $_has(0);
  @$pb.TagNumber(1)
  void clearOperation() => $_clearField(1);

  @$pb.TagNumber(2)
  SyncdRecord get record => $_getN(1);
  @$pb.TagNumber(2)
  set record(SyncdRecord value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasRecord() => $_has(1);
  @$pb.TagNumber(2)
  void clearRecord() => $_clearField(2);
  @$pb.TagNumber(2)
  SyncdRecord ensureRecord() => $_ensure(1);
}

class SyncdVersion extends $pb.GeneratedMessage {
  factory SyncdVersion({
    $fixnum.Int64? version,
  }) {
    final result = SyncdVersion._();
    if (version != null) result.version = version;
    return result;
  }

  SyncdVersion._();

  factory SyncdVersion.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SyncdVersion()..mergeFromBuffer(data, registry);
  factory SyncdVersion.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SyncdVersion()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SyncdVersion',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufsServerSync'),
      createEmptyInstance: SyncdVersion.$_createMessage)
    ..a<$fixnum.Int64>(1, _omitFieldNames ? '' : 'version', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SyncdVersion clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SyncdVersion copyWith(void Function(SyncdVersion) updates) =>
      super.copyWith((message) => updates(message as SyncdVersion))
          as SyncdVersion;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use SyncdVersion() / SyncdVersion.new instead')
  static SyncdVersion create() => SyncdVersion._();
  static $pb.GeneratedMessage $_createMessage() => SyncdVersion._();
  @$core.override
  SyncdVersion createEmptyInstance() => SyncdVersion._();
  @$core.pragma('dart2js:noInline')
  static SyncdVersion getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<SyncdVersion>(
          SyncdVersion.$_createMessage);
  static SyncdVersion? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get version => $_getI64(0);
  @$pb.TagNumber(1)
  set version($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasVersion() => $_has(0);
  @$pb.TagNumber(1)
  void clearVersion() => $_clearField(1);
}

class ExitCode extends $pb.GeneratedMessage {
  factory ExitCode({
    $fixnum.Int64? code,
    $core.String? text,
  }) {
    final result = ExitCode._();
    if (code != null) result.code = code;
    if (text != null) result.text = text;
    return result;
  }

  ExitCode._();

  factory ExitCode.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ExitCode()..mergeFromBuffer(data, registry);
  factory ExitCode.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ExitCode()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ExitCode',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufsServerSync'),
      createEmptyInstance: ExitCode.$_createMessage)
    ..a<$fixnum.Int64>(1, _omitFieldNames ? '' : 'code', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOS(2, _omitFieldNames ? '' : 'text')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ExitCode clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ExitCode copyWith(void Function(ExitCode) updates) =>
      super.copyWith((message) => updates(message as ExitCode)) as ExitCode;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ExitCode() / ExitCode.new instead')
  static ExitCode create() => ExitCode._();
  static $pb.GeneratedMessage $_createMessage() => ExitCode._();
  @$core.override
  ExitCode createEmptyInstance() => ExitCode._();
  @$core.pragma('dart2js:noInline')
  static ExitCode getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ExitCode>(ExitCode.$_createMessage);
  static ExitCode? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get code => $_getI64(0);
  @$pb.TagNumber(1)
  set code($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasCode() => $_has(0);
  @$pb.TagNumber(1)
  void clearCode() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get text => $_getSZ(1);
  @$pb.TagNumber(2)
  set text($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasText() => $_has(1);
  @$pb.TagNumber(2)
  void clearText() => $_clearField(2);
}

class SyncdIndex extends $pb.GeneratedMessage {
  factory SyncdIndex({
    $core.List<$core.int>? blob,
  }) {
    final result = SyncdIndex._();
    if (blob != null) result.blob = blob;
    return result;
  }

  SyncdIndex._();

  factory SyncdIndex.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SyncdIndex()..mergeFromBuffer(data, registry);
  factory SyncdIndex.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SyncdIndex()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SyncdIndex',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufsServerSync'),
      createEmptyInstance: SyncdIndex.$_createMessage)
    ..a<$core.List<$core.int>>(
        1, _omitFieldNames ? '' : 'blob', $pb.PbFieldType.OY)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SyncdIndex clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SyncdIndex copyWith(void Function(SyncdIndex) updates) =>
      super.copyWith((message) => updates(message as SyncdIndex)) as SyncdIndex;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use SyncdIndex() / SyncdIndex.new instead')
  static SyncdIndex create() => SyncdIndex._();
  static $pb.GeneratedMessage $_createMessage() => SyncdIndex._();
  @$core.override
  SyncdIndex createEmptyInstance() => SyncdIndex._();
  @$core.pragma('dart2js:noInline')
  static SyncdIndex getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SyncdIndex>(SyncdIndex.$_createMessage);
  static SyncdIndex? _defaultInstance;

  @$pb.TagNumber(1)
  $core.List<$core.int> get blob => $_getN(0);
  @$pb.TagNumber(1)
  set blob($core.List<$core.int> value) => $_setBytes(0, value);
  @$pb.TagNumber(1)
  $core.bool hasBlob() => $_has(0);
  @$pb.TagNumber(1)
  void clearBlob() => $_clearField(1);
}

class SyncdValue extends $pb.GeneratedMessage {
  factory SyncdValue({
    $core.List<$core.int>? blob,
  }) {
    final result = SyncdValue._();
    if (blob != null) result.blob = blob;
    return result;
  }

  SyncdValue._();

  factory SyncdValue.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SyncdValue()..mergeFromBuffer(data, registry);
  factory SyncdValue.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SyncdValue()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SyncdValue',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufsServerSync'),
      createEmptyInstance: SyncdValue.$_createMessage)
    ..a<$core.List<$core.int>>(
        1, _omitFieldNames ? '' : 'blob', $pb.PbFieldType.OY)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SyncdValue clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SyncdValue copyWith(void Function(SyncdValue) updates) =>
      super.copyWith((message) => updates(message as SyncdValue)) as SyncdValue;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use SyncdValue() / SyncdValue.new instead')
  static SyncdValue create() => SyncdValue._();
  static $pb.GeneratedMessage $_createMessage() => SyncdValue._();
  @$core.override
  SyncdValue createEmptyInstance() => SyncdValue._();
  @$core.pragma('dart2js:noInline')
  static SyncdValue getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SyncdValue>(SyncdValue.$_createMessage);
  static SyncdValue? _defaultInstance;

  @$pb.TagNumber(1)
  $core.List<$core.int> get blob => $_getN(0);
  @$pb.TagNumber(1)
  set blob($core.List<$core.int> value) => $_setBytes(0, value);
  @$pb.TagNumber(1)
  $core.bool hasBlob() => $_has(0);
  @$pb.TagNumber(1)
  void clearBlob() => $_clearField(1);
}

class KeyId extends $pb.GeneratedMessage {
  factory KeyId({
    $core.List<$core.int>? iD,
  }) {
    final result = KeyId._();
    if (iD != null) result.iD = iD;
    return result;
  }

  KeyId._();

  factory KeyId.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      KeyId()..mergeFromBuffer(data, registry);
  factory KeyId.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      KeyId()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'KeyId',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufsServerSync'),
      createEmptyInstance: KeyId.$_createMessage)
    ..a<$core.List<$core.int>>(
        1, _omitFieldNames ? '' : 'ID', $pb.PbFieldType.OY,
        protoName: 'ID')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  KeyId clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  KeyId copyWith(void Function(KeyId) updates) =>
      super.copyWith((message) => updates(message as KeyId)) as KeyId;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use KeyId() / KeyId.new instead')
  static KeyId create() => KeyId._();
  static $pb.GeneratedMessage $_createMessage() => KeyId._();
  @$core.override
  KeyId createEmptyInstance() => KeyId._();
  @$core.pragma('dart2js:noInline')
  static KeyId getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<KeyId>(KeyId.$_createMessage);
  static KeyId? _defaultInstance;

  @$pb.TagNumber(1)
  $core.List<$core.int> get iD => $_getN(0);
  @$pb.TagNumber(1)
  set iD($core.List<$core.int> value) => $_setBytes(0, value);
  @$pb.TagNumber(1)
  $core.bool hasID() => $_has(0);
  @$pb.TagNumber(1)
  void clearID() => $_clearField(1);
}

class SyncdRecord extends $pb.GeneratedMessage {
  factory SyncdRecord({
    SyncdIndex? index,
    SyncdValue? value,
    KeyId? keyID,
  }) {
    final result = SyncdRecord._();
    if (index != null) result.index = index;
    if (value != null) result.value = value;
    if (keyID != null) result.keyID = keyID;
    return result;
  }

  SyncdRecord._();

  factory SyncdRecord.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SyncdRecord()..mergeFromBuffer(data, registry);
  factory SyncdRecord.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SyncdRecord()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SyncdRecord',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufsServerSync'),
      createEmptyInstance: SyncdRecord.$_createMessage)
    ..aOM<SyncdIndex>(1, _omitFieldNames ? '' : 'index',
        subBuilder: SyncdIndex.$_createMessage)
    ..aOM<SyncdValue>(2, _omitFieldNames ? '' : 'value',
        subBuilder: SyncdValue.$_createMessage)
    ..aOM<KeyId>(3, _omitFieldNames ? '' : 'keyID',
        protoName: 'keyID', subBuilder: KeyId.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SyncdRecord clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SyncdRecord copyWith(void Function(SyncdRecord) updates) =>
      super.copyWith((message) => updates(message as SyncdRecord))
          as SyncdRecord;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use SyncdRecord() / SyncdRecord.new instead')
  static SyncdRecord create() => SyncdRecord._();
  static $pb.GeneratedMessage $_createMessage() => SyncdRecord._();
  @$core.override
  SyncdRecord createEmptyInstance() => SyncdRecord._();
  @$core.pragma('dart2js:noInline')
  static SyncdRecord getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<SyncdRecord>(
          SyncdRecord.$_createMessage);
  static SyncdRecord? _defaultInstance;

  @$pb.TagNumber(1)
  SyncdIndex get index => $_getN(0);
  @$pb.TagNumber(1)
  set index(SyncdIndex value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasIndex() => $_has(0);
  @$pb.TagNumber(1)
  void clearIndex() => $_clearField(1);
  @$pb.TagNumber(1)
  SyncdIndex ensureIndex() => $_ensure(0);

  @$pb.TagNumber(2)
  SyncdValue get value => $_getN(1);
  @$pb.TagNumber(2)
  set value(SyncdValue value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasValue() => $_has(1);
  @$pb.TagNumber(2)
  void clearValue() => $_clearField(2);
  @$pb.TagNumber(2)
  SyncdValue ensureValue() => $_ensure(1);

  @$pb.TagNumber(3)
  KeyId get keyID => $_getN(2);
  @$pb.TagNumber(3)
  set keyID(KeyId value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasKeyID() => $_has(2);
  @$pb.TagNumber(3)
  void clearKeyID() => $_clearField(3);
  @$pb.TagNumber(3)
  KeyId ensureKeyID() => $_ensure(2);
}

class ExternalBlobReference extends $pb.GeneratedMessage {
  factory ExternalBlobReference({
    $core.List<$core.int>? mediaKey,
    $core.String? directPath,
    $core.String? handle,
    $fixnum.Int64? fileSizeBytes,
    $core.List<$core.int>? fileSHA256,
    $core.List<$core.int>? fileEncSHA256,
  }) {
    final result = ExternalBlobReference._();
    if (mediaKey != null) result.mediaKey = mediaKey;
    if (directPath != null) result.directPath = directPath;
    if (handle != null) result.handle = handle;
    if (fileSizeBytes != null) result.fileSizeBytes = fileSizeBytes;
    if (fileSHA256 != null) result.fileSHA256 = fileSHA256;
    if (fileEncSHA256 != null) result.fileEncSHA256 = fileEncSHA256;
    return result;
  }

  ExternalBlobReference._();

  factory ExternalBlobReference.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ExternalBlobReference()..mergeFromBuffer(data, registry);
  factory ExternalBlobReference.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ExternalBlobReference()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ExternalBlobReference',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufsServerSync'),
      createEmptyInstance: ExternalBlobReference.$_createMessage)
    ..a<$core.List<$core.int>>(
        1, _omitFieldNames ? '' : 'mediaKey', $pb.PbFieldType.OY,
        protoName: 'mediaKey')
    ..aOS(2, _omitFieldNames ? '' : 'directPath', protoName: 'directPath')
    ..aOS(3, _omitFieldNames ? '' : 'handle')
    ..a<$fixnum.Int64>(
        4, _omitFieldNames ? '' : 'fileSizeBytes', $pb.PbFieldType.OU6,
        protoName: 'fileSizeBytes', defaultOrMaker: $fixnum.Int64.ZERO)
    ..a<$core.List<$core.int>>(
        5, _omitFieldNames ? '' : 'fileSHA256', $pb.PbFieldType.OY,
        protoName: 'fileSHA256')
    ..a<$core.List<$core.int>>(
        6, _omitFieldNames ? '' : 'fileEncSHA256', $pb.PbFieldType.OY,
        protoName: 'fileEncSHA256')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ExternalBlobReference clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ExternalBlobReference copyWith(
          void Function(ExternalBlobReference) updates) =>
      super.copyWith((message) => updates(message as ExternalBlobReference))
          as ExternalBlobReference;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ExternalBlobReference() / ExternalBlobReference.new instead')
  static ExternalBlobReference create() => ExternalBlobReference._();
  static $pb.GeneratedMessage $_createMessage() => ExternalBlobReference._();
  @$core.override
  ExternalBlobReference createEmptyInstance() => ExternalBlobReference._();
  @$core.pragma('dart2js:noInline')
  static ExternalBlobReference getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ExternalBlobReference>(
          ExternalBlobReference.$_createMessage);
  static ExternalBlobReference? _defaultInstance;

  @$pb.TagNumber(1)
  $core.List<$core.int> get mediaKey => $_getN(0);
  @$pb.TagNumber(1)
  set mediaKey($core.List<$core.int> value) => $_setBytes(0, value);
  @$pb.TagNumber(1)
  $core.bool hasMediaKey() => $_has(0);
  @$pb.TagNumber(1)
  void clearMediaKey() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get directPath => $_getSZ(1);
  @$pb.TagNumber(2)
  set directPath($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasDirectPath() => $_has(1);
  @$pb.TagNumber(2)
  void clearDirectPath() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get handle => $_getSZ(2);
  @$pb.TagNumber(3)
  set handle($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasHandle() => $_has(2);
  @$pb.TagNumber(3)
  void clearHandle() => $_clearField(3);

  @$pb.TagNumber(4)
  $fixnum.Int64 get fileSizeBytes => $_getI64(3);
  @$pb.TagNumber(4)
  set fileSizeBytes($fixnum.Int64 value) => $_setInt64(3, value);
  @$pb.TagNumber(4)
  $core.bool hasFileSizeBytes() => $_has(3);
  @$pb.TagNumber(4)
  void clearFileSizeBytes() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.List<$core.int> get fileSHA256 => $_getN(4);
  @$pb.TagNumber(5)
  set fileSHA256($core.List<$core.int> value) => $_setBytes(4, value);
  @$pb.TagNumber(5)
  $core.bool hasFileSHA256() => $_has(4);
  @$pb.TagNumber(5)
  void clearFileSHA256() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.List<$core.int> get fileEncSHA256 => $_getN(5);
  @$pb.TagNumber(6)
  set fileEncSHA256($core.List<$core.int> value) => $_setBytes(5, value);
  @$pb.TagNumber(6)
  $core.bool hasFileEncSHA256() => $_has(5);
  @$pb.TagNumber(6)
  void clearFileEncSHA256() => $_clearField(6);
}

class SyncdSnapshot extends $pb.GeneratedMessage {
  factory SyncdSnapshot({
    SyncdVersion? version,
    $core.Iterable<SyncdRecord>? records,
    $core.List<$core.int>? mac,
    KeyId? keyID,
  }) {
    final result = SyncdSnapshot._();
    if (version != null) result.version = version;
    if (records != null) result.records.addAll(records);
    if (mac != null) result.mac = mac;
    if (keyID != null) result.keyID = keyID;
    return result;
  }

  SyncdSnapshot._();

  factory SyncdSnapshot.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SyncdSnapshot()..mergeFromBuffer(data, registry);
  factory SyncdSnapshot.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SyncdSnapshot()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SyncdSnapshot',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufsServerSync'),
      createEmptyInstance: SyncdSnapshot.$_createMessage)
    ..aOM<SyncdVersion>(1, _omitFieldNames ? '' : 'version',
        subBuilder: SyncdVersion.$_createMessage)
    ..pPM<SyncdRecord>(2, _omitFieldNames ? '' : 'records',
        subBuilder: SyncdRecord.$_createMessage)
    ..a<$core.List<$core.int>>(
        3, _omitFieldNames ? '' : 'mac', $pb.PbFieldType.OY)
    ..aOM<KeyId>(4, _omitFieldNames ? '' : 'keyID',
        protoName: 'keyID', subBuilder: KeyId.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SyncdSnapshot clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SyncdSnapshot copyWith(void Function(SyncdSnapshot) updates) =>
      super.copyWith((message) => updates(message as SyncdSnapshot))
          as SyncdSnapshot;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use SyncdSnapshot() / SyncdSnapshot.new instead')
  static SyncdSnapshot create() => SyncdSnapshot._();
  static $pb.GeneratedMessage $_createMessage() => SyncdSnapshot._();
  @$core.override
  SyncdSnapshot createEmptyInstance() => SyncdSnapshot._();
  @$core.pragma('dart2js:noInline')
  static SyncdSnapshot getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<SyncdSnapshot>(
          SyncdSnapshot.$_createMessage);
  static SyncdSnapshot? _defaultInstance;

  @$pb.TagNumber(1)
  SyncdVersion get version => $_getN(0);
  @$pb.TagNumber(1)
  set version(SyncdVersion value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasVersion() => $_has(0);
  @$pb.TagNumber(1)
  void clearVersion() => $_clearField(1);
  @$pb.TagNumber(1)
  SyncdVersion ensureVersion() => $_ensure(0);

  @$pb.TagNumber(2)
  $pb.PbList<SyncdRecord> get records => $_getList(1);

  @$pb.TagNumber(3)
  $core.List<$core.int> get mac => $_getN(2);
  @$pb.TagNumber(3)
  set mac($core.List<$core.int> value) => $_setBytes(2, value);
  @$pb.TagNumber(3)
  $core.bool hasMac() => $_has(2);
  @$pb.TagNumber(3)
  void clearMac() => $_clearField(3);

  @$pb.TagNumber(4)
  KeyId get keyID => $_getN(3);
  @$pb.TagNumber(4)
  set keyID(KeyId value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasKeyID() => $_has(3);
  @$pb.TagNumber(4)
  void clearKeyID() => $_clearField(4);
  @$pb.TagNumber(4)
  KeyId ensureKeyID() => $_ensure(3);
}

class SyncdMutations extends $pb.GeneratedMessage {
  factory SyncdMutations({
    $core.Iterable<SyncdMutation>? mutations,
  }) {
    final result = SyncdMutations._();
    if (mutations != null) result.mutations.addAll(mutations);
    return result;
  }

  SyncdMutations._();

  factory SyncdMutations.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SyncdMutations()..mergeFromBuffer(data, registry);
  factory SyncdMutations.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SyncdMutations()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SyncdMutations',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufsServerSync'),
      createEmptyInstance: SyncdMutations.$_createMessage)
    ..pPM<SyncdMutation>(1, _omitFieldNames ? '' : 'mutations',
        subBuilder: SyncdMutation.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SyncdMutations clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SyncdMutations copyWith(void Function(SyncdMutations) updates) =>
      super.copyWith((message) => updates(message as SyncdMutations))
          as SyncdMutations;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use SyncdMutations() / SyncdMutations.new instead')
  static SyncdMutations create() => SyncdMutations._();
  static $pb.GeneratedMessage $_createMessage() => SyncdMutations._();
  @$core.override
  SyncdMutations createEmptyInstance() => SyncdMutations._();
  @$core.pragma('dart2js:noInline')
  static SyncdMutations getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<SyncdMutations>(
          SyncdMutations.$_createMessage);
  static SyncdMutations? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<SyncdMutation> get mutations => $_getList(0);
}

class SyncdPatch extends $pb.GeneratedMessage {
  factory SyncdPatch({
    SyncdVersion? version,
    $core.Iterable<SyncdMutation>? mutations,
    ExternalBlobReference? externalMutations,
    $core.List<$core.int>? snapshotMAC,
    $core.List<$core.int>? patchMAC,
    KeyId? keyID,
    ExitCode? exitCode,
    $core.int? deviceIndex,
    $core.List<$core.int>? clientDebugData,
  }) {
    final result = SyncdPatch._();
    if (version != null) result.version = version;
    if (mutations != null) result.mutations.addAll(mutations);
    if (externalMutations != null) result.externalMutations = externalMutations;
    if (snapshotMAC != null) result.snapshotMAC = snapshotMAC;
    if (patchMAC != null) result.patchMAC = patchMAC;
    if (keyID != null) result.keyID = keyID;
    if (exitCode != null) result.exitCode = exitCode;
    if (deviceIndex != null) result.deviceIndex = deviceIndex;
    if (clientDebugData != null) result.clientDebugData = clientDebugData;
    return result;
  }

  SyncdPatch._();

  factory SyncdPatch.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SyncdPatch()..mergeFromBuffer(data, registry);
  factory SyncdPatch.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SyncdPatch()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SyncdPatch',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufsServerSync'),
      createEmptyInstance: SyncdPatch.$_createMessage)
    ..aOM<SyncdVersion>(1, _omitFieldNames ? '' : 'version',
        subBuilder: SyncdVersion.$_createMessage)
    ..pPM<SyncdMutation>(2, _omitFieldNames ? '' : 'mutations',
        subBuilder: SyncdMutation.$_createMessage)
    ..aOM<ExternalBlobReference>(3, _omitFieldNames ? '' : 'externalMutations',
        protoName: 'externalMutations',
        subBuilder: ExternalBlobReference.$_createMessage)
    ..a<$core.List<$core.int>>(
        4, _omitFieldNames ? '' : 'snapshotMAC', $pb.PbFieldType.OY,
        protoName: 'snapshotMAC')
    ..a<$core.List<$core.int>>(
        5, _omitFieldNames ? '' : 'patchMAC', $pb.PbFieldType.OY,
        protoName: 'patchMAC')
    ..aOM<KeyId>(6, _omitFieldNames ? '' : 'keyID',
        protoName: 'keyID', subBuilder: KeyId.$_createMessage)
    ..aOM<ExitCode>(7, _omitFieldNames ? '' : 'exitCode',
        protoName: 'exitCode', subBuilder: ExitCode.$_createMessage)
    ..aI(8, _omitFieldNames ? '' : 'deviceIndex',
        protoName: 'deviceIndex', fieldType: $pb.PbFieldType.OU3)
    ..a<$core.List<$core.int>>(
        9, _omitFieldNames ? '' : 'clientDebugData', $pb.PbFieldType.OY,
        protoName: 'clientDebugData')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SyncdPatch clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SyncdPatch copyWith(void Function(SyncdPatch) updates) =>
      super.copyWith((message) => updates(message as SyncdPatch)) as SyncdPatch;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use SyncdPatch() / SyncdPatch.new instead')
  static SyncdPatch create() => SyncdPatch._();
  static $pb.GeneratedMessage $_createMessage() => SyncdPatch._();
  @$core.override
  SyncdPatch createEmptyInstance() => SyncdPatch._();
  @$core.pragma('dart2js:noInline')
  static SyncdPatch getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SyncdPatch>(SyncdPatch.$_createMessage);
  static SyncdPatch? _defaultInstance;

  @$pb.TagNumber(1)
  SyncdVersion get version => $_getN(0);
  @$pb.TagNumber(1)
  set version(SyncdVersion value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasVersion() => $_has(0);
  @$pb.TagNumber(1)
  void clearVersion() => $_clearField(1);
  @$pb.TagNumber(1)
  SyncdVersion ensureVersion() => $_ensure(0);

  @$pb.TagNumber(2)
  $pb.PbList<SyncdMutation> get mutations => $_getList(1);

  @$pb.TagNumber(3)
  ExternalBlobReference get externalMutations => $_getN(2);
  @$pb.TagNumber(3)
  set externalMutations(ExternalBlobReference value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasExternalMutations() => $_has(2);
  @$pb.TagNumber(3)
  void clearExternalMutations() => $_clearField(3);
  @$pb.TagNumber(3)
  ExternalBlobReference ensureExternalMutations() => $_ensure(2);

  @$pb.TagNumber(4)
  $core.List<$core.int> get snapshotMAC => $_getN(3);
  @$pb.TagNumber(4)
  set snapshotMAC($core.List<$core.int> value) => $_setBytes(3, value);
  @$pb.TagNumber(4)
  $core.bool hasSnapshotMAC() => $_has(3);
  @$pb.TagNumber(4)
  void clearSnapshotMAC() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.List<$core.int> get patchMAC => $_getN(4);
  @$pb.TagNumber(5)
  set patchMAC($core.List<$core.int> value) => $_setBytes(4, value);
  @$pb.TagNumber(5)
  $core.bool hasPatchMAC() => $_has(4);
  @$pb.TagNumber(5)
  void clearPatchMAC() => $_clearField(5);

  @$pb.TagNumber(6)
  KeyId get keyID => $_getN(5);
  @$pb.TagNumber(6)
  set keyID(KeyId value) => $_setField(6, value);
  @$pb.TagNumber(6)
  $core.bool hasKeyID() => $_has(5);
  @$pb.TagNumber(6)
  void clearKeyID() => $_clearField(6);
  @$pb.TagNumber(6)
  KeyId ensureKeyID() => $_ensure(5);

  @$pb.TagNumber(7)
  ExitCode get exitCode => $_getN(6);
  @$pb.TagNumber(7)
  set exitCode(ExitCode value) => $_setField(7, value);
  @$pb.TagNumber(7)
  $core.bool hasExitCode() => $_has(6);
  @$pb.TagNumber(7)
  void clearExitCode() => $_clearField(7);
  @$pb.TagNumber(7)
  ExitCode ensureExitCode() => $_ensure(6);

  @$pb.TagNumber(8)
  $core.int get deviceIndex => $_getIZ(7);
  @$pb.TagNumber(8)
  set deviceIndex($core.int value) => $_setUnsignedInt32(7, value);
  @$pb.TagNumber(8)
  $core.bool hasDeviceIndex() => $_has(7);
  @$pb.TagNumber(8)
  void clearDeviceIndex() => $_clearField(8);

  @$pb.TagNumber(9)
  $core.List<$core.int> get clientDebugData => $_getN(8);
  @$pb.TagNumber(9)
  set clientDebugData($core.List<$core.int> value) => $_setBytes(8, value);
  @$pb.TagNumber(9)
  $core.bool hasClientDebugData() => $_has(8);
  @$pb.TagNumber(9)
  void clearClientDebugData() => $_clearField(9);
}

class CoexStateSync_CollectionMutations extends $pb.GeneratedMessage {
  factory CoexStateSync_CollectionMutations({
    $core.String? collection,
    $core.Iterable<CoexStateSync_Mutation>? mutations,
  }) {
    final result = CoexStateSync_CollectionMutations._();
    if (collection != null) result.collection = collection;
    if (mutations != null) result.mutations.addAll(mutations);
    return result;
  }

  CoexStateSync_CollectionMutations._();

  factory CoexStateSync_CollectionMutations.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CoexStateSync_CollectionMutations()..mergeFromBuffer(data, registry);
  factory CoexStateSync_CollectionMutations.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CoexStateSync_CollectionMutations()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CoexStateSync.CollectionMutations',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufsServerSync'),
      createEmptyInstance: CoexStateSync_CollectionMutations.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'collection')
    ..pPM<CoexStateSync_Mutation>(2, _omitFieldNames ? '' : 'mutations',
        subBuilder: CoexStateSync_Mutation.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CoexStateSync_CollectionMutations clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CoexStateSync_CollectionMutations copyWith(
          void Function(CoexStateSync_CollectionMutations) updates) =>
      super.copyWith((message) =>
              updates(message as CoexStateSync_CollectionMutations))
          as CoexStateSync_CollectionMutations;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use CoexStateSync_CollectionMutations() / CoexStateSync_CollectionMutations.new instead')
  static CoexStateSync_CollectionMutations create() =>
      CoexStateSync_CollectionMutations._();
  static $pb.GeneratedMessage $_createMessage() =>
      CoexStateSync_CollectionMutations._();
  @$core.override
  CoexStateSync_CollectionMutations createEmptyInstance() =>
      CoexStateSync_CollectionMutations._();
  @$core.pragma('dart2js:noInline')
  static CoexStateSync_CollectionMutations getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<CoexStateSync_CollectionMutations>(
          CoexStateSync_CollectionMutations.$_createMessage);
  static CoexStateSync_CollectionMutations? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get collection => $_getSZ(0);
  @$pb.TagNumber(1)
  set collection($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasCollection() => $_has(0);
  @$pb.TagNumber(1)
  void clearCollection() => $_clearField(1);

  @$pb.TagNumber(2)
  $pb.PbList<CoexStateSync_Mutation> get mutations => $_getList(1);
}

class CoexStateSync_Mutation extends $pb.GeneratedMessage {
  factory CoexStateSync_Mutation({
    SyncdIndex? index,
    SyncdValue? value,
    $fixnum.Int64? dirtyVersion,
    SyncdMutation_SyncdOperation? operation,
  }) {
    final result = CoexStateSync_Mutation._();
    if (index != null) result.index = index;
    if (value != null) result.value = value;
    if (dirtyVersion != null) result.dirtyVersion = dirtyVersion;
    if (operation != null) result.operation = operation;
    return result;
  }

  CoexStateSync_Mutation._();

  factory CoexStateSync_Mutation.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CoexStateSync_Mutation()..mergeFromBuffer(data, registry);
  factory CoexStateSync_Mutation.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CoexStateSync_Mutation()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CoexStateSync.Mutation',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufsServerSync'),
      createEmptyInstance: CoexStateSync_Mutation.$_createMessage)
    ..aOM<SyncdIndex>(1, _omitFieldNames ? '' : 'index',
        subBuilder: SyncdIndex.$_createMessage)
    ..aOM<SyncdValue>(2, _omitFieldNames ? '' : 'value',
        subBuilder: SyncdValue.$_createMessage)
    ..a<$fixnum.Int64>(
        3, _omitFieldNames ? '' : 'dirtyVersion', $pb.PbFieldType.OU6,
        protoName: 'dirtyVersion', defaultOrMaker: $fixnum.Int64.ZERO)
    ..aE<SyncdMutation_SyncdOperation>(4, _omitFieldNames ? '' : 'operation',
        enumValues: SyncdMutation_SyncdOperation.values)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CoexStateSync_Mutation clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CoexStateSync_Mutation copyWith(
          void Function(CoexStateSync_Mutation) updates) =>
      super.copyWith((message) => updates(message as CoexStateSync_Mutation))
          as CoexStateSync_Mutation;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use CoexStateSync_Mutation() / CoexStateSync_Mutation.new instead')
  static CoexStateSync_Mutation create() => CoexStateSync_Mutation._();
  static $pb.GeneratedMessage $_createMessage() => CoexStateSync_Mutation._();
  @$core.override
  CoexStateSync_Mutation createEmptyInstance() => CoexStateSync_Mutation._();
  @$core.pragma('dart2js:noInline')
  static CoexStateSync_Mutation getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<CoexStateSync_Mutation>(
          CoexStateSync_Mutation.$_createMessage);
  static CoexStateSync_Mutation? _defaultInstance;

  @$pb.TagNumber(1)
  SyncdIndex get index => $_getN(0);
  @$pb.TagNumber(1)
  set index(SyncdIndex value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasIndex() => $_has(0);
  @$pb.TagNumber(1)
  void clearIndex() => $_clearField(1);
  @$pb.TagNumber(1)
  SyncdIndex ensureIndex() => $_ensure(0);

  @$pb.TagNumber(2)
  SyncdValue get value => $_getN(1);
  @$pb.TagNumber(2)
  set value(SyncdValue value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasValue() => $_has(1);
  @$pb.TagNumber(2)
  void clearValue() => $_clearField(2);
  @$pb.TagNumber(2)
  SyncdValue ensureValue() => $_ensure(1);

  @$pb.TagNumber(3)
  $fixnum.Int64 get dirtyVersion => $_getI64(2);
  @$pb.TagNumber(3)
  set dirtyVersion($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(3)
  $core.bool hasDirtyVersion() => $_has(2);
  @$pb.TagNumber(3)
  void clearDirtyVersion() => $_clearField(3);

  @$pb.TagNumber(4)
  SyncdMutation_SyncdOperation get operation => $_getN(3);
  @$pb.TagNumber(4)
  set operation(SyncdMutation_SyncdOperation value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasOperation() => $_has(3);
  @$pb.TagNumber(4)
  void clearOperation() => $_clearField(4);
}

class CoexStateSync extends $pb.GeneratedMessage {
  factory CoexStateSync({
    $core.Iterable<CoexStateSync_CollectionMutations>? collectionMutations,
  }) {
    final result = CoexStateSync._();
    if (collectionMutations != null)
      result.collectionMutations.addAll(collectionMutations);
    return result;
  }

  CoexStateSync._();

  factory CoexStateSync.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CoexStateSync()..mergeFromBuffer(data, registry);
  factory CoexStateSync.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CoexStateSync()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CoexStateSync',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufsServerSync'),
      createEmptyInstance: CoexStateSync.$_createMessage)
    ..pPM<CoexStateSync_CollectionMutations>(
        1, _omitFieldNames ? '' : 'collectionMutations',
        protoName: 'collectionMutations',
        subBuilder: CoexStateSync_CollectionMutations.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CoexStateSync clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CoexStateSync copyWith(void Function(CoexStateSync) updates) =>
      super.copyWith((message) => updates(message as CoexStateSync))
          as CoexStateSync;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use CoexStateSync() / CoexStateSync.new instead')
  static CoexStateSync create() => CoexStateSync._();
  static $pb.GeneratedMessage $_createMessage() => CoexStateSync._();
  @$core.override
  CoexStateSync createEmptyInstance() => CoexStateSync._();
  @$core.pragma('dart2js:noInline')
  static CoexStateSync getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<CoexStateSync>(
          CoexStateSync.$_createMessage);
  static CoexStateSync? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<CoexStateSync_CollectionMutations> get collectionMutations =>
      $_getList(0);
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
