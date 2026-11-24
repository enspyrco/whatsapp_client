// This is a generated file - do not edit.
//
// Generated from WhisperTextProtocol.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

class SignalMessage extends $pb.GeneratedMessage {
  factory SignalMessage({
    $core.List<$core.int>? ratchetKey,
    $core.int? counter,
    $core.int? previousCounter,
    $core.List<$core.int>? ciphertext,
  }) {
    final result = SignalMessage._();
    if (ratchetKey != null) result.ratchetKey = ratchetKey;
    if (counter != null) result.counter = counter;
    if (previousCounter != null) result.previousCounter = previousCounter;
    if (ciphertext != null) result.ciphertext = ciphertext;
    return result;
  }

  SignalMessage._();

  factory SignalMessage.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SignalMessage()..mergeFromBuffer(data, registry);
  factory SignalMessage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SignalMessage()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SignalMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'textsecure'),
      createEmptyInstance: SignalMessage.$_createMessage)
    ..a<$core.List<$core.int>>(
        1, _omitFieldNames ? '' : 'ratchetKey', $pb.PbFieldType.OY,
        protoName: 'ratchetKey')
    ..aI(2, _omitFieldNames ? '' : 'counter', fieldType: $pb.PbFieldType.OU3)
    ..aI(3, _omitFieldNames ? '' : 'previousCounter',
        protoName: 'previousCounter', fieldType: $pb.PbFieldType.OU3)
    ..a<$core.List<$core.int>>(
        4, _omitFieldNames ? '' : 'ciphertext', $pb.PbFieldType.OY)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SignalMessage clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SignalMessage copyWith(void Function(SignalMessage) updates) =>
      super.copyWith((message) => updates(message as SignalMessage))
          as SignalMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use SignalMessage() / SignalMessage.new instead')
  static SignalMessage create() => SignalMessage._();
  static $pb.GeneratedMessage $_createMessage() => SignalMessage._();
  @$core.override
  SignalMessage createEmptyInstance() => SignalMessage._();
  @$core.pragma('dart2js:noInline')
  static SignalMessage getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<SignalMessage>(
          SignalMessage.$_createMessage);
  static SignalMessage? _defaultInstance;

  @$pb.TagNumber(1)
  $core.List<$core.int> get ratchetKey => $_getN(0);
  @$pb.TagNumber(1)
  set ratchetKey($core.List<$core.int> value) => $_setBytes(0, value);
  @$pb.TagNumber(1)
  $core.bool hasRatchetKey() => $_has(0);
  @$pb.TagNumber(1)
  void clearRatchetKey() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get counter => $_getIZ(1);
  @$pb.TagNumber(2)
  set counter($core.int value) => $_setUnsignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasCounter() => $_has(1);
  @$pb.TagNumber(2)
  void clearCounter() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.int get previousCounter => $_getIZ(2);
  @$pb.TagNumber(3)
  set previousCounter($core.int value) => $_setUnsignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasPreviousCounter() => $_has(2);
  @$pb.TagNumber(3)
  void clearPreviousCounter() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.List<$core.int> get ciphertext => $_getN(3);
  @$pb.TagNumber(4)
  set ciphertext($core.List<$core.int> value) => $_setBytes(3, value);
  @$pb.TagNumber(4)
  $core.bool hasCiphertext() => $_has(3);
  @$pb.TagNumber(4)
  void clearCiphertext() => $_clearField(4);
}

class PreKeySignalMessage extends $pb.GeneratedMessage {
  factory PreKeySignalMessage({
    $core.int? preKeyId,
    $core.List<$core.int>? baseKey,
    $core.List<$core.int>? identityKey,
    $core.List<$core.int>? message,
    $core.int? registrationId,
    $core.int? signedPreKeyId,
    $core.int? kyberPreKeyId,
    $core.List<$core.int>? kyberCiphertext,
  }) {
    final result = PreKeySignalMessage._();
    if (preKeyId != null) result.preKeyId = preKeyId;
    if (baseKey != null) result.baseKey = baseKey;
    if (identityKey != null) result.identityKey = identityKey;
    if (message != null) result.message = message;
    if (registrationId != null) result.registrationId = registrationId;
    if (signedPreKeyId != null) result.signedPreKeyId = signedPreKeyId;
    if (kyberPreKeyId != null) result.kyberPreKeyId = kyberPreKeyId;
    if (kyberCiphertext != null) result.kyberCiphertext = kyberCiphertext;
    return result;
  }

  PreKeySignalMessage._();

  factory PreKeySignalMessage.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PreKeySignalMessage()..mergeFromBuffer(data, registry);
  factory PreKeySignalMessage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PreKeySignalMessage()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PreKeySignalMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'textsecure'),
      createEmptyInstance: PreKeySignalMessage.$_createMessage)
    ..aI(1, _omitFieldNames ? '' : 'preKeyId',
        protoName: 'preKeyId', fieldType: $pb.PbFieldType.OU3)
    ..a<$core.List<$core.int>>(
        2, _omitFieldNames ? '' : 'baseKey', $pb.PbFieldType.OY,
        protoName: 'baseKey')
    ..a<$core.List<$core.int>>(
        3, _omitFieldNames ? '' : 'identityKey', $pb.PbFieldType.OY,
        protoName: 'identityKey')
    ..a<$core.List<$core.int>>(
        4, _omitFieldNames ? '' : 'message', $pb.PbFieldType.OY)
    ..aI(5, _omitFieldNames ? '' : 'registrationId',
        protoName: 'registrationId', fieldType: $pb.PbFieldType.OU3)
    ..aI(6, _omitFieldNames ? '' : 'signedPreKeyId',
        protoName: 'signedPreKeyId', fieldType: $pb.PbFieldType.OU3)
    ..aI(7, _omitFieldNames ? '' : 'kyberPreKeyId',
        protoName: 'kyberPreKeyId', fieldType: $pb.PbFieldType.OU3)
    ..a<$core.List<$core.int>>(
        8, _omitFieldNames ? '' : 'kyberCiphertext', $pb.PbFieldType.OY,
        protoName: 'kyberCiphertext')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PreKeySignalMessage clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PreKeySignalMessage copyWith(void Function(PreKeySignalMessage) updates) =>
      super.copyWith((message) => updates(message as PreKeySignalMessage))
          as PreKeySignalMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core
      .Deprecated('Use PreKeySignalMessage() / PreKeySignalMessage.new instead')
  static PreKeySignalMessage create() => PreKeySignalMessage._();
  static $pb.GeneratedMessage $_createMessage() => PreKeySignalMessage._();
  @$core.override
  PreKeySignalMessage createEmptyInstance() => PreKeySignalMessage._();
  @$core.pragma('dart2js:noInline')
  static PreKeySignalMessage getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<PreKeySignalMessage>(
          PreKeySignalMessage.$_createMessage);
  static PreKeySignalMessage? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get preKeyId => $_getIZ(0);
  @$pb.TagNumber(1)
  set preKeyId($core.int value) => $_setUnsignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasPreKeyId() => $_has(0);
  @$pb.TagNumber(1)
  void clearPreKeyId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.List<$core.int> get baseKey => $_getN(1);
  @$pb.TagNumber(2)
  set baseKey($core.List<$core.int> value) => $_setBytes(1, value);
  @$pb.TagNumber(2)
  $core.bool hasBaseKey() => $_has(1);
  @$pb.TagNumber(2)
  void clearBaseKey() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.List<$core.int> get identityKey => $_getN(2);
  @$pb.TagNumber(3)
  set identityKey($core.List<$core.int> value) => $_setBytes(2, value);
  @$pb.TagNumber(3)
  $core.bool hasIdentityKey() => $_has(2);
  @$pb.TagNumber(3)
  void clearIdentityKey() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.List<$core.int> get message => $_getN(3);
  @$pb.TagNumber(4)
  set message($core.List<$core.int> value) => $_setBytes(3, value);
  @$pb.TagNumber(4)
  $core.bool hasMessage() => $_has(3);
  @$pb.TagNumber(4)
  void clearMessage() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.int get registrationId => $_getIZ(4);
  @$pb.TagNumber(5)
  set registrationId($core.int value) => $_setUnsignedInt32(4, value);
  @$pb.TagNumber(5)
  $core.bool hasRegistrationId() => $_has(4);
  @$pb.TagNumber(5)
  void clearRegistrationId() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.int get signedPreKeyId => $_getIZ(5);
  @$pb.TagNumber(6)
  set signedPreKeyId($core.int value) => $_setUnsignedInt32(5, value);
  @$pb.TagNumber(6)
  $core.bool hasSignedPreKeyId() => $_has(5);
  @$pb.TagNumber(6)
  void clearSignedPreKeyId() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.int get kyberPreKeyId => $_getIZ(6);
  @$pb.TagNumber(7)
  set kyberPreKeyId($core.int value) => $_setUnsignedInt32(6, value);
  @$pb.TagNumber(7)
  $core.bool hasKyberPreKeyId() => $_has(6);
  @$pb.TagNumber(7)
  void clearKyberPreKeyId() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.List<$core.int> get kyberCiphertext => $_getN(7);
  @$pb.TagNumber(8)
  set kyberCiphertext($core.List<$core.int> value) => $_setBytes(7, value);
  @$pb.TagNumber(8)
  $core.bool hasKyberCiphertext() => $_has(7);
  @$pb.TagNumber(8)
  void clearKyberCiphertext() => $_clearField(8);
}

class KeyExchangeMessage extends $pb.GeneratedMessage {
  factory KeyExchangeMessage({
    $core.int? id,
    $core.List<$core.int>? baseKey,
    $core.List<$core.int>? ratchetKey,
    $core.List<$core.int>? identityKey,
    $core.List<$core.int>? baseKeySignature,
  }) {
    final result = KeyExchangeMessage._();
    if (id != null) result.id = id;
    if (baseKey != null) result.baseKey = baseKey;
    if (ratchetKey != null) result.ratchetKey = ratchetKey;
    if (identityKey != null) result.identityKey = identityKey;
    if (baseKeySignature != null) result.baseKeySignature = baseKeySignature;
    return result;
  }

  KeyExchangeMessage._();

  factory KeyExchangeMessage.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      KeyExchangeMessage()..mergeFromBuffer(data, registry);
  factory KeyExchangeMessage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      KeyExchangeMessage()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'KeyExchangeMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'textsecure'),
      createEmptyInstance: KeyExchangeMessage.$_createMessage)
    ..aI(1, _omitFieldNames ? '' : 'id', fieldType: $pb.PbFieldType.OU3)
    ..a<$core.List<$core.int>>(
        2, _omitFieldNames ? '' : 'baseKey', $pb.PbFieldType.OY,
        protoName: 'baseKey')
    ..a<$core.List<$core.int>>(
        3, _omitFieldNames ? '' : 'ratchetKey', $pb.PbFieldType.OY,
        protoName: 'ratchetKey')
    ..a<$core.List<$core.int>>(
        4, _omitFieldNames ? '' : 'identityKey', $pb.PbFieldType.OY,
        protoName: 'identityKey')
    ..a<$core.List<$core.int>>(
        5, _omitFieldNames ? '' : 'baseKeySignature', $pb.PbFieldType.OY,
        protoName: 'baseKeySignature')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  KeyExchangeMessage clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  KeyExchangeMessage copyWith(void Function(KeyExchangeMessage) updates) =>
      super.copyWith((message) => updates(message as KeyExchangeMessage))
          as KeyExchangeMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use KeyExchangeMessage() / KeyExchangeMessage.new instead')
  static KeyExchangeMessage create() => KeyExchangeMessage._();
  static $pb.GeneratedMessage $_createMessage() => KeyExchangeMessage._();
  @$core.override
  KeyExchangeMessage createEmptyInstance() => KeyExchangeMessage._();
  @$core.pragma('dart2js:noInline')
  static KeyExchangeMessage getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<KeyExchangeMessage>(
          KeyExchangeMessage.$_createMessage);
  static KeyExchangeMessage? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get id => $_getIZ(0);
  @$pb.TagNumber(1)
  set id($core.int value) => $_setUnsignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.List<$core.int> get baseKey => $_getN(1);
  @$pb.TagNumber(2)
  set baseKey($core.List<$core.int> value) => $_setBytes(1, value);
  @$pb.TagNumber(2)
  $core.bool hasBaseKey() => $_has(1);
  @$pb.TagNumber(2)
  void clearBaseKey() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.List<$core.int> get ratchetKey => $_getN(2);
  @$pb.TagNumber(3)
  set ratchetKey($core.List<$core.int> value) => $_setBytes(2, value);
  @$pb.TagNumber(3)
  $core.bool hasRatchetKey() => $_has(2);
  @$pb.TagNumber(3)
  void clearRatchetKey() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.List<$core.int> get identityKey => $_getN(3);
  @$pb.TagNumber(4)
  set identityKey($core.List<$core.int> value) => $_setBytes(3, value);
  @$pb.TagNumber(4)
  $core.bool hasIdentityKey() => $_has(3);
  @$pb.TagNumber(4)
  void clearIdentityKey() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.List<$core.int> get baseKeySignature => $_getN(4);
  @$pb.TagNumber(5)
  set baseKeySignature($core.List<$core.int> value) => $_setBytes(4, value);
  @$pb.TagNumber(5)
  $core.bool hasBaseKeySignature() => $_has(4);
  @$pb.TagNumber(5)
  void clearBaseKeySignature() => $_clearField(5);
}

class SenderKeyMessage extends $pb.GeneratedMessage {
  factory SenderKeyMessage({
    $core.int? id,
    $core.int? iteration,
    $core.List<$core.int>? ciphertext,
  }) {
    final result = SenderKeyMessage._();
    if (id != null) result.id = id;
    if (iteration != null) result.iteration = iteration;
    if (ciphertext != null) result.ciphertext = ciphertext;
    return result;
  }

  SenderKeyMessage._();

  factory SenderKeyMessage.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SenderKeyMessage()..mergeFromBuffer(data, registry);
  factory SenderKeyMessage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SenderKeyMessage()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SenderKeyMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'textsecure'),
      createEmptyInstance: SenderKeyMessage.$_createMessage)
    ..aI(1, _omitFieldNames ? '' : 'id', fieldType: $pb.PbFieldType.OU3)
    ..aI(2, _omitFieldNames ? '' : 'iteration', fieldType: $pb.PbFieldType.OU3)
    ..a<$core.List<$core.int>>(
        3, _omitFieldNames ? '' : 'ciphertext', $pb.PbFieldType.OY)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SenderKeyMessage clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SenderKeyMessage copyWith(void Function(SenderKeyMessage) updates) =>
      super.copyWith((message) => updates(message as SenderKeyMessage))
          as SenderKeyMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use SenderKeyMessage() / SenderKeyMessage.new instead')
  static SenderKeyMessage create() => SenderKeyMessage._();
  static $pb.GeneratedMessage $_createMessage() => SenderKeyMessage._();
  @$core.override
  SenderKeyMessage createEmptyInstance() => SenderKeyMessage._();
  @$core.pragma('dart2js:noInline')
  static SenderKeyMessage getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<SenderKeyMessage>(
          SenderKeyMessage.$_createMessage);
  static SenderKeyMessage? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get id => $_getIZ(0);
  @$pb.TagNumber(1)
  set id($core.int value) => $_setUnsignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get iteration => $_getIZ(1);
  @$pb.TagNumber(2)
  set iteration($core.int value) => $_setUnsignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasIteration() => $_has(1);
  @$pb.TagNumber(2)
  void clearIteration() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.List<$core.int> get ciphertext => $_getN(2);
  @$pb.TagNumber(3)
  set ciphertext($core.List<$core.int> value) => $_setBytes(2, value);
  @$pb.TagNumber(3)
  $core.bool hasCiphertext() => $_has(2);
  @$pb.TagNumber(3)
  void clearCiphertext() => $_clearField(3);
}

class SenderKeyDistributionMessage extends $pb.GeneratedMessage {
  factory SenderKeyDistributionMessage({
    $core.int? id,
    $core.int? iteration,
    $core.List<$core.int>? chainKey,
    $core.List<$core.int>? signingKey,
  }) {
    final result = SenderKeyDistributionMessage._();
    if (id != null) result.id = id;
    if (iteration != null) result.iteration = iteration;
    if (chainKey != null) result.chainKey = chainKey;
    if (signingKey != null) result.signingKey = signingKey;
    return result;
  }

  SenderKeyDistributionMessage._();

  factory SenderKeyDistributionMessage.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SenderKeyDistributionMessage()..mergeFromBuffer(data, registry);
  factory SenderKeyDistributionMessage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SenderKeyDistributionMessage()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SenderKeyDistributionMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'textsecure'),
      createEmptyInstance: SenderKeyDistributionMessage.$_createMessage)
    ..aI(1, _omitFieldNames ? '' : 'id', fieldType: $pb.PbFieldType.OU3)
    ..aI(2, _omitFieldNames ? '' : 'iteration', fieldType: $pb.PbFieldType.OU3)
    ..a<$core.List<$core.int>>(
        3, _omitFieldNames ? '' : 'chainKey', $pb.PbFieldType.OY,
        protoName: 'chainKey')
    ..a<$core.List<$core.int>>(
        4, _omitFieldNames ? '' : 'signingKey', $pb.PbFieldType.OY,
        protoName: 'signingKey')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SenderKeyDistributionMessage clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SenderKeyDistributionMessage copyWith(
          void Function(SenderKeyDistributionMessage) updates) =>
      super.copyWith(
              (message) => updates(message as SenderKeyDistributionMessage))
          as SenderKeyDistributionMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use SenderKeyDistributionMessage() / SenderKeyDistributionMessage.new instead')
  static SenderKeyDistributionMessage create() =>
      SenderKeyDistributionMessage._();
  static $pb.GeneratedMessage $_createMessage() =>
      SenderKeyDistributionMessage._();
  @$core.override
  SenderKeyDistributionMessage createEmptyInstance() =>
      SenderKeyDistributionMessage._();
  @$core.pragma('dart2js:noInline')
  static SenderKeyDistributionMessage getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SenderKeyDistributionMessage>(
          SenderKeyDistributionMessage.$_createMessage);
  static SenderKeyDistributionMessage? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get id => $_getIZ(0);
  @$pb.TagNumber(1)
  set id($core.int value) => $_setUnsignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get iteration => $_getIZ(1);
  @$pb.TagNumber(2)
  set iteration($core.int value) => $_setUnsignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasIteration() => $_has(1);
  @$pb.TagNumber(2)
  void clearIteration() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.List<$core.int> get chainKey => $_getN(2);
  @$pb.TagNumber(3)
  set chainKey($core.List<$core.int> value) => $_setBytes(2, value);
  @$pb.TagNumber(3)
  $core.bool hasChainKey() => $_has(2);
  @$pb.TagNumber(3)
  void clearChainKey() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.List<$core.int> get signingKey => $_getN(3);
  @$pb.TagNumber(4)
  set signingKey($core.List<$core.int> value) => $_setBytes(3, value);
  @$pb.TagNumber(4)
  $core.bool hasSigningKey() => $_has(3);
  @$pb.TagNumber(4)
  void clearSigningKey() => $_clearField(4);
}

class DeviceConsistencyCodeMessage extends $pb.GeneratedMessage {
  factory DeviceConsistencyCodeMessage({
    $core.int? generation,
    $core.List<$core.int>? signature,
  }) {
    final result = DeviceConsistencyCodeMessage._();
    if (generation != null) result.generation = generation;
    if (signature != null) result.signature = signature;
    return result;
  }

  DeviceConsistencyCodeMessage._();

  factory DeviceConsistencyCodeMessage.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeviceConsistencyCodeMessage()..mergeFromBuffer(data, registry);
  factory DeviceConsistencyCodeMessage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeviceConsistencyCodeMessage()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DeviceConsistencyCodeMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'textsecure'),
      createEmptyInstance: DeviceConsistencyCodeMessage.$_createMessage)
    ..aI(1, _omitFieldNames ? '' : 'generation', fieldType: $pb.PbFieldType.OU3)
    ..a<$core.List<$core.int>>(
        2, _omitFieldNames ? '' : 'signature', $pb.PbFieldType.OY)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeviceConsistencyCodeMessage clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeviceConsistencyCodeMessage copyWith(
          void Function(DeviceConsistencyCodeMessage) updates) =>
      super.copyWith(
              (message) => updates(message as DeviceConsistencyCodeMessage))
          as DeviceConsistencyCodeMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use DeviceConsistencyCodeMessage() / DeviceConsistencyCodeMessage.new instead')
  static DeviceConsistencyCodeMessage create() =>
      DeviceConsistencyCodeMessage._();
  static $pb.GeneratedMessage $_createMessage() =>
      DeviceConsistencyCodeMessage._();
  @$core.override
  DeviceConsistencyCodeMessage createEmptyInstance() =>
      DeviceConsistencyCodeMessage._();
  @$core.pragma('dart2js:noInline')
  static DeviceConsistencyCodeMessage getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<DeviceConsistencyCodeMessage>(
          DeviceConsistencyCodeMessage.$_createMessage);
  static DeviceConsistencyCodeMessage? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get generation => $_getIZ(0);
  @$pb.TagNumber(1)
  set generation($core.int value) => $_setUnsignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasGeneration() => $_has(0);
  @$pb.TagNumber(1)
  void clearGeneration() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.List<$core.int> get signature => $_getN(1);
  @$pb.TagNumber(2)
  set signature($core.List<$core.int> value) => $_setBytes(1, value);
  @$pb.TagNumber(2)
  $core.bool hasSignature() => $_has(1);
  @$pb.TagNumber(2)
  void clearSignature() => $_clearField(2);
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
