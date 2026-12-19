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

import 'package:fixnum/fixnum.dart' as $fixnum;
import 'package:protobuf/protobuf.dart' as $pb;

import '../waCommon/WACommon.pb.dart' as $0;
import 'WAWebProtobufsAICommon.pbenum.dart';

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

export 'WAWebProtobufsAICommon.pbenum.dart';

class BotPluginMetadata extends $pb.GeneratedMessage {
  factory BotPluginMetadata({
    BotPluginMetadata_SearchProvider? provider,
    BotPluginMetadata_PluginType? pluginType,
    $core.String? thumbnailCDNURL,
    $core.String? profilePhotoCDNURL,
    $core.String? searchProviderURL,
    $core.int? referenceIndex,
    $core.int? expectedLinksCount,
    $core.String? searchQuery,
    $0.MessageKey? parentPluginMessageKey,
    BotPluginMetadata_PluginType? deprecatedField,
    BotPluginMetadata_PluginType? parentPluginType,
    $core.String? faviconCDNURL,
  }) {
    final result = BotPluginMetadata._();
    if (provider != null) result.provider = provider;
    if (pluginType != null) result.pluginType = pluginType;
    if (thumbnailCDNURL != null) result.thumbnailCDNURL = thumbnailCDNURL;
    if (profilePhotoCDNURL != null)
      result.profilePhotoCDNURL = profilePhotoCDNURL;
    if (searchProviderURL != null) result.searchProviderURL = searchProviderURL;
    if (referenceIndex != null) result.referenceIndex = referenceIndex;
    if (expectedLinksCount != null)
      result.expectedLinksCount = expectedLinksCount;
    if (searchQuery != null) result.searchQuery = searchQuery;
    if (parentPluginMessageKey != null)
      result.parentPluginMessageKey = parentPluginMessageKey;
    if (deprecatedField != null) result.deprecatedField = deprecatedField;
    if (parentPluginType != null) result.parentPluginType = parentPluginType;
    if (faviconCDNURL != null) result.faviconCDNURL = faviconCDNURL;
    return result;
  }

  BotPluginMetadata._();

  factory BotPluginMetadata.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BotPluginMetadata()..mergeFromBuffer(data, registry);
  factory BotPluginMetadata.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BotPluginMetadata()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'BotPluginMetadata',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufsAICommon'),
      createEmptyInstance: BotPluginMetadata.$_createMessage)
    ..aE<BotPluginMetadata_SearchProvider>(1, _omitFieldNames ? '' : 'provider',
        enumValues: BotPluginMetadata_SearchProvider.values)
    ..aE<BotPluginMetadata_PluginType>(2, _omitFieldNames ? '' : 'pluginType',
        protoName: 'pluginType',
        enumValues: BotPluginMetadata_PluginType.values)
    ..aOS(3, _omitFieldNames ? '' : 'thumbnailCDNURL',
        protoName: 'thumbnailCDNURL')
    ..aOS(4, _omitFieldNames ? '' : 'profilePhotoCDNURL',
        protoName: 'profilePhotoCDNURL')
    ..aOS(5, _omitFieldNames ? '' : 'searchProviderURL',
        protoName: 'searchProviderURL')
    ..aI(6, _omitFieldNames ? '' : 'referenceIndex',
        protoName: 'referenceIndex', fieldType: $pb.PbFieldType.OU3)
    ..aI(7, _omitFieldNames ? '' : 'expectedLinksCount',
        protoName: 'expectedLinksCount', fieldType: $pb.PbFieldType.OU3)
    ..aOS(9, _omitFieldNames ? '' : 'searchQuery', protoName: 'searchQuery')
    ..aOM<$0.MessageKey>(10, _omitFieldNames ? '' : 'parentPluginMessageKey',
        protoName: 'parentPluginMessageKey',
        subBuilder: $0.MessageKey.$_createMessage)
    ..aE<BotPluginMetadata_PluginType>(
        11, _omitFieldNames ? '' : 'deprecatedField',
        protoName: 'deprecatedField',
        enumValues: BotPluginMetadata_PluginType.values)
    ..aE<BotPluginMetadata_PluginType>(
        12, _omitFieldNames ? '' : 'parentPluginType',
        protoName: 'parentPluginType',
        enumValues: BotPluginMetadata_PluginType.values)
    ..aOS(13, _omitFieldNames ? '' : 'faviconCDNURL',
        protoName: 'faviconCDNURL')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BotPluginMetadata clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BotPluginMetadata copyWith(void Function(BotPluginMetadata) updates) =>
      super.copyWith((message) => updates(message as BotPluginMetadata))
          as BotPluginMetadata;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use BotPluginMetadata() / BotPluginMetadata.new instead')
  static BotPluginMetadata create() => BotPluginMetadata._();
  static $pb.GeneratedMessage $_createMessage() => BotPluginMetadata._();
  @$core.override
  BotPluginMetadata createEmptyInstance() => BotPluginMetadata._();
  @$core.pragma('dart2js:noInline')
  static BotPluginMetadata getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<BotPluginMetadata>(
          BotPluginMetadata.$_createMessage);
  static BotPluginMetadata? _defaultInstance;

  @$pb.TagNumber(1)
  BotPluginMetadata_SearchProvider get provider => $_getN(0);
  @$pb.TagNumber(1)
  set provider(BotPluginMetadata_SearchProvider value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasProvider() => $_has(0);
  @$pb.TagNumber(1)
  void clearProvider() => $_clearField(1);

  @$pb.TagNumber(2)
  BotPluginMetadata_PluginType get pluginType => $_getN(1);
  @$pb.TagNumber(2)
  set pluginType(BotPluginMetadata_PluginType value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasPluginType() => $_has(1);
  @$pb.TagNumber(2)
  void clearPluginType() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get thumbnailCDNURL => $_getSZ(2);
  @$pb.TagNumber(3)
  set thumbnailCDNURL($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasThumbnailCDNURL() => $_has(2);
  @$pb.TagNumber(3)
  void clearThumbnailCDNURL() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get profilePhotoCDNURL => $_getSZ(3);
  @$pb.TagNumber(4)
  set profilePhotoCDNURL($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasProfilePhotoCDNURL() => $_has(3);
  @$pb.TagNumber(4)
  void clearProfilePhotoCDNURL() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get searchProviderURL => $_getSZ(4);
  @$pb.TagNumber(5)
  set searchProviderURL($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasSearchProviderURL() => $_has(4);
  @$pb.TagNumber(5)
  void clearSearchProviderURL() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.int get referenceIndex => $_getIZ(5);
  @$pb.TagNumber(6)
  set referenceIndex($core.int value) => $_setUnsignedInt32(5, value);
  @$pb.TagNumber(6)
  $core.bool hasReferenceIndex() => $_has(5);
  @$pb.TagNumber(6)
  void clearReferenceIndex() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.int get expectedLinksCount => $_getIZ(6);
  @$pb.TagNumber(7)
  set expectedLinksCount($core.int value) => $_setUnsignedInt32(6, value);
  @$pb.TagNumber(7)
  $core.bool hasExpectedLinksCount() => $_has(6);
  @$pb.TagNumber(7)
  void clearExpectedLinksCount() => $_clearField(7);

  @$pb.TagNumber(9)
  $core.String get searchQuery => $_getSZ(7);
  @$pb.TagNumber(9)
  set searchQuery($core.String value) => $_setString(7, value);
  @$pb.TagNumber(9)
  $core.bool hasSearchQuery() => $_has(7);
  @$pb.TagNumber(9)
  void clearSearchQuery() => $_clearField(9);

  @$pb.TagNumber(10)
  $0.MessageKey get parentPluginMessageKey => $_getN(8);
  @$pb.TagNumber(10)
  set parentPluginMessageKey($0.MessageKey value) => $_setField(10, value);
  @$pb.TagNumber(10)
  $core.bool hasParentPluginMessageKey() => $_has(8);
  @$pb.TagNumber(10)
  void clearParentPluginMessageKey() => $_clearField(10);
  @$pb.TagNumber(10)
  $0.MessageKey ensureParentPluginMessageKey() => $_ensure(8);

  @$pb.TagNumber(11)
  BotPluginMetadata_PluginType get deprecatedField => $_getN(9);
  @$pb.TagNumber(11)
  set deprecatedField(BotPluginMetadata_PluginType value) =>
      $_setField(11, value);
  @$pb.TagNumber(11)
  $core.bool hasDeprecatedField() => $_has(9);
  @$pb.TagNumber(11)
  void clearDeprecatedField() => $_clearField(11);

  @$pb.TagNumber(12)
  BotPluginMetadata_PluginType get parentPluginType => $_getN(10);
  @$pb.TagNumber(12)
  set parentPluginType(BotPluginMetadata_PluginType value) =>
      $_setField(12, value);
  @$pb.TagNumber(12)
  $core.bool hasParentPluginType() => $_has(10);
  @$pb.TagNumber(12)
  void clearParentPluginType() => $_clearField(12);

  @$pb.TagNumber(13)
  $core.String get faviconCDNURL => $_getSZ(11);
  @$pb.TagNumber(13)
  set faviconCDNURL($core.String value) => $_setString(11, value);
  @$pb.TagNumber(13)
  $core.bool hasFaviconCDNURL() => $_has(11);
  @$pb.TagNumber(13)
  void clearFaviconCDNURL() => $_clearField(13);
}

class BotLinkedAccount extends $pb.GeneratedMessage {
  factory BotLinkedAccount({
    BotLinkedAccount_BotLinkedAccountType? type,
  }) {
    final result = BotLinkedAccount._();
    if (type != null) result.type = type;
    return result;
  }

  BotLinkedAccount._();

  factory BotLinkedAccount.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BotLinkedAccount()..mergeFromBuffer(data, registry);
  factory BotLinkedAccount.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BotLinkedAccount()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'BotLinkedAccount',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufsAICommon'),
      createEmptyInstance: BotLinkedAccount.$_createMessage)
    ..aE<BotLinkedAccount_BotLinkedAccountType>(
        1, _omitFieldNames ? '' : 'type',
        enumValues: BotLinkedAccount_BotLinkedAccountType.values)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BotLinkedAccount clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BotLinkedAccount copyWith(void Function(BotLinkedAccount) updates) =>
      super.copyWith((message) => updates(message as BotLinkedAccount))
          as BotLinkedAccount;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use BotLinkedAccount() / BotLinkedAccount.new instead')
  static BotLinkedAccount create() => BotLinkedAccount._();
  static $pb.GeneratedMessage $_createMessage() => BotLinkedAccount._();
  @$core.override
  BotLinkedAccount createEmptyInstance() => BotLinkedAccount._();
  @$core.pragma('dart2js:noInline')
  static BotLinkedAccount getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<BotLinkedAccount>(
          BotLinkedAccount.$_createMessage);
  static BotLinkedAccount? _defaultInstance;

  @$pb.TagNumber(1)
  BotLinkedAccount_BotLinkedAccountType get type => $_getN(0);
  @$pb.TagNumber(1)
  set type(BotLinkedAccount_BotLinkedAccountType value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasType() => $_has(0);
  @$pb.TagNumber(1)
  void clearType() => $_clearField(1);
}

class BotSignatureVerificationUseCaseProof_CertificateSKI
    extends $pb.GeneratedMessage {
  factory BotSignatureVerificationUseCaseProof_CertificateSKI({
    BotSignatureVerificationUseCaseProof_BotSignatureUseCase? useCase,
    $core.List<$core.int>? ski,
  }) {
    final result = BotSignatureVerificationUseCaseProof_CertificateSKI._();
    if (useCase != null) result.useCase = useCase;
    if (ski != null) result.ski = ski;
    return result;
  }

  BotSignatureVerificationUseCaseProof_CertificateSKI._();

  factory BotSignatureVerificationUseCaseProof_CertificateSKI.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BotSignatureVerificationUseCaseProof_CertificateSKI()
        ..mergeFromBuffer(data, registry);
  factory BotSignatureVerificationUseCaseProof_CertificateSKI.fromJson(
          $core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BotSignatureVerificationUseCaseProof_CertificateSKI()
        ..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames
          ? ''
          : 'BotSignatureVerificationUseCaseProof.CertificateSKI',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufsAICommon'),
      createEmptyInstance:
          BotSignatureVerificationUseCaseProof_CertificateSKI.$_createMessage)
    ..aE<BotSignatureVerificationUseCaseProof_BotSignatureUseCase>(
        1, _omitFieldNames ? '' : 'useCase',
        protoName: 'useCase',
        enumValues:
            BotSignatureVerificationUseCaseProof_BotSignatureUseCase.values)
    ..a<$core.List<$core.int>>(
        2, _omitFieldNames ? '' : 'ski', $pb.PbFieldType.OY)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BotSignatureVerificationUseCaseProof_CertificateSKI clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BotSignatureVerificationUseCaseProof_CertificateSKI copyWith(
          void Function(BotSignatureVerificationUseCaseProof_CertificateSKI)
              updates) =>
      super.copyWith((message) => updates(
              message as BotSignatureVerificationUseCaseProof_CertificateSKI))
          as BotSignatureVerificationUseCaseProof_CertificateSKI;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use BotSignatureVerificationUseCaseProof_CertificateSKI() / BotSignatureVerificationUseCaseProof_CertificateSKI.new instead')
  static BotSignatureVerificationUseCaseProof_CertificateSKI create() =>
      BotSignatureVerificationUseCaseProof_CertificateSKI._();
  static $pb.GeneratedMessage $_createMessage() =>
      BotSignatureVerificationUseCaseProof_CertificateSKI._();
  @$core.override
  BotSignatureVerificationUseCaseProof_CertificateSKI createEmptyInstance() =>
      BotSignatureVerificationUseCaseProof_CertificateSKI._();
  @$core.pragma('dart2js:noInline')
  static BotSignatureVerificationUseCaseProof_CertificateSKI getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<
              BotSignatureVerificationUseCaseProof_CertificateSKI>(
          BotSignatureVerificationUseCaseProof_CertificateSKI.$_createMessage);
  static BotSignatureVerificationUseCaseProof_CertificateSKI? _defaultInstance;

  @$pb.TagNumber(1)
  BotSignatureVerificationUseCaseProof_BotSignatureUseCase get useCase =>
      $_getN(0);
  @$pb.TagNumber(1)
  set useCase(BotSignatureVerificationUseCaseProof_BotSignatureUseCase value) =>
      $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasUseCase() => $_has(0);
  @$pb.TagNumber(1)
  void clearUseCase() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.List<$core.int> get ski => $_getN(1);
  @$pb.TagNumber(2)
  set ski($core.List<$core.int> value) => $_setBytes(1, value);
  @$pb.TagNumber(2)
  $core.bool hasSki() => $_has(1);
  @$pb.TagNumber(2)
  void clearSki() => $_clearField(2);
}

class BotSignatureVerificationUseCaseProof extends $pb.GeneratedMessage {
  factory BotSignatureVerificationUseCaseProof({
    $core.int? version,
    BotSignatureVerificationUseCaseProof_BotSignatureUseCase? useCase,
    $core.List<$core.int>? signature,
    $core.Iterable<$core.List<$core.int>>? certificateChain,
    $core.Iterable<BotSignatureVerificationUseCaseProof_CertificateSKI>?
        certificateChainSki,
  }) {
    final result = BotSignatureVerificationUseCaseProof._();
    if (version != null) result.version = version;
    if (useCase != null) result.useCase = useCase;
    if (signature != null) result.signature = signature;
    if (certificateChain != null)
      result.certificateChain.addAll(certificateChain);
    if (certificateChainSki != null)
      result.certificateChainSki.addAll(certificateChainSki);
    return result;
  }

  BotSignatureVerificationUseCaseProof._();

  factory BotSignatureVerificationUseCaseProof.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BotSignatureVerificationUseCaseProof()..mergeFromBuffer(data, registry);
  factory BotSignatureVerificationUseCaseProof.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BotSignatureVerificationUseCaseProof()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'BotSignatureVerificationUseCaseProof',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufsAICommon'),
      createEmptyInstance: BotSignatureVerificationUseCaseProof.$_createMessage)
    ..aI(1, _omitFieldNames ? '' : 'version')
    ..aE<BotSignatureVerificationUseCaseProof_BotSignatureUseCase>(
        2, _omitFieldNames ? '' : 'useCase',
        protoName: 'useCase',
        enumValues:
            BotSignatureVerificationUseCaseProof_BotSignatureUseCase.values)
    ..a<$core.List<$core.int>>(
        3, _omitFieldNames ? '' : 'signature', $pb.PbFieldType.OY)
    ..p<$core.List<$core.int>>(
        4, _omitFieldNames ? '' : 'certificateChain', $pb.PbFieldType.PY,
        protoName: 'certificateChain')
    ..pPM<BotSignatureVerificationUseCaseProof_CertificateSKI>(
        5, _omitFieldNames ? '' : 'certificateChainSki',
        protoName: 'certificateChainSki',
        subBuilder:
            BotSignatureVerificationUseCaseProof_CertificateSKI.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BotSignatureVerificationUseCaseProof clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BotSignatureVerificationUseCaseProof copyWith(
          void Function(BotSignatureVerificationUseCaseProof) updates) =>
      super.copyWith((message) =>
              updates(message as BotSignatureVerificationUseCaseProof))
          as BotSignatureVerificationUseCaseProof;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use BotSignatureVerificationUseCaseProof() / BotSignatureVerificationUseCaseProof.new instead')
  static BotSignatureVerificationUseCaseProof create() =>
      BotSignatureVerificationUseCaseProof._();
  static $pb.GeneratedMessage $_createMessage() =>
      BotSignatureVerificationUseCaseProof._();
  @$core.override
  BotSignatureVerificationUseCaseProof createEmptyInstance() =>
      BotSignatureVerificationUseCaseProof._();
  @$core.pragma('dart2js:noInline')
  static BotSignatureVerificationUseCaseProof getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<
              BotSignatureVerificationUseCaseProof>(
          BotSignatureVerificationUseCaseProof.$_createMessage);
  static BotSignatureVerificationUseCaseProof? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get version => $_getIZ(0);
  @$pb.TagNumber(1)
  set version($core.int value) => $_setSignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasVersion() => $_has(0);
  @$pb.TagNumber(1)
  void clearVersion() => $_clearField(1);

  @$pb.TagNumber(2)
  BotSignatureVerificationUseCaseProof_BotSignatureUseCase get useCase =>
      $_getN(1);
  @$pb.TagNumber(2)
  set useCase(BotSignatureVerificationUseCaseProof_BotSignatureUseCase value) =>
      $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasUseCase() => $_has(1);
  @$pb.TagNumber(2)
  void clearUseCase() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.List<$core.int> get signature => $_getN(2);
  @$pb.TagNumber(3)
  set signature($core.List<$core.int> value) => $_setBytes(2, value);
  @$pb.TagNumber(3)
  $core.bool hasSignature() => $_has(2);
  @$pb.TagNumber(3)
  void clearSignature() => $_clearField(3);

  @$pb.TagNumber(4)
  $pb.PbList<$core.List<$core.int>> get certificateChain => $_getList(3);

  @$pb.TagNumber(5)
  $pb.PbList<BotSignatureVerificationUseCaseProof_CertificateSKI>
      get certificateChainSki => $_getList(4);
}

class BotPromotionMessageMetadata extends $pb.GeneratedMessage {
  factory BotPromotionMessageMetadata({
    BotPromotionMessageMetadata_BotPromotionType? promotionType,
    $core.String? buttonTitle,
  }) {
    final result = BotPromotionMessageMetadata._();
    if (promotionType != null) result.promotionType = promotionType;
    if (buttonTitle != null) result.buttonTitle = buttonTitle;
    return result;
  }

  BotPromotionMessageMetadata._();

  factory BotPromotionMessageMetadata.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BotPromotionMessageMetadata()..mergeFromBuffer(data, registry);
  factory BotPromotionMessageMetadata.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BotPromotionMessageMetadata()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'BotPromotionMessageMetadata',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufsAICommon'),
      createEmptyInstance: BotPromotionMessageMetadata.$_createMessage)
    ..aE<BotPromotionMessageMetadata_BotPromotionType>(
        1, _omitFieldNames ? '' : 'promotionType',
        protoName: 'promotionType',
        enumValues: BotPromotionMessageMetadata_BotPromotionType.values)
    ..aOS(2, _omitFieldNames ? '' : 'buttonTitle', protoName: 'buttonTitle')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BotPromotionMessageMetadata clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BotPromotionMessageMetadata copyWith(
          void Function(BotPromotionMessageMetadata) updates) =>
      super.copyWith(
              (message) => updates(message as BotPromotionMessageMetadata))
          as BotPromotionMessageMetadata;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use BotPromotionMessageMetadata() / BotPromotionMessageMetadata.new instead')
  static BotPromotionMessageMetadata create() =>
      BotPromotionMessageMetadata._();
  static $pb.GeneratedMessage $_createMessage() =>
      BotPromotionMessageMetadata._();
  @$core.override
  BotPromotionMessageMetadata createEmptyInstance() =>
      BotPromotionMessageMetadata._();
  @$core.pragma('dart2js:noInline')
  static BotPromotionMessageMetadata getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<BotPromotionMessageMetadata>(
          BotPromotionMessageMetadata.$_createMessage);
  static BotPromotionMessageMetadata? _defaultInstance;

  @$pb.TagNumber(1)
  BotPromotionMessageMetadata_BotPromotionType get promotionType => $_getN(0);
  @$pb.TagNumber(1)
  set promotionType(BotPromotionMessageMetadata_BotPromotionType value) =>
      $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasPromotionType() => $_has(0);
  @$pb.TagNumber(1)
  void clearPromotionType() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get buttonTitle => $_getSZ(1);
  @$pb.TagNumber(2)
  set buttonTitle($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasButtonTitle() => $_has(1);
  @$pb.TagNumber(2)
  void clearButtonTitle() => $_clearField(2);
}

class BotMediaMetadata extends $pb.GeneratedMessage {
  factory BotMediaMetadata({
    $core.String? fileSHA256,
    $core.String? mediaKey,
    $core.String? fileEncSHA256,
    $core.String? directPath,
    $fixnum.Int64? mediaKeyTimestamp,
    $core.String? mimetype,
    BotMediaMetadata_OrientationType? orientationType,
  }) {
    final result = BotMediaMetadata._();
    if (fileSHA256 != null) result.fileSHA256 = fileSHA256;
    if (mediaKey != null) result.mediaKey = mediaKey;
    if (fileEncSHA256 != null) result.fileEncSHA256 = fileEncSHA256;
    if (directPath != null) result.directPath = directPath;
    if (mediaKeyTimestamp != null) result.mediaKeyTimestamp = mediaKeyTimestamp;
    if (mimetype != null) result.mimetype = mimetype;
    if (orientationType != null) result.orientationType = orientationType;
    return result;
  }

  BotMediaMetadata._();

  factory BotMediaMetadata.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BotMediaMetadata()..mergeFromBuffer(data, registry);
  factory BotMediaMetadata.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BotMediaMetadata()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'BotMediaMetadata',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufsAICommon'),
      createEmptyInstance: BotMediaMetadata.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'fileSHA256', protoName: 'fileSHA256')
    ..aOS(2, _omitFieldNames ? '' : 'mediaKey', protoName: 'mediaKey')
    ..aOS(3, _omitFieldNames ? '' : 'fileEncSHA256', protoName: 'fileEncSHA256')
    ..aOS(4, _omitFieldNames ? '' : 'directPath', protoName: 'directPath')
    ..aInt64(5, _omitFieldNames ? '' : 'mediaKeyTimestamp',
        protoName: 'mediaKeyTimestamp')
    ..aOS(6, _omitFieldNames ? '' : 'mimetype')
    ..aE<BotMediaMetadata_OrientationType>(
        7, _omitFieldNames ? '' : 'orientationType',
        protoName: 'orientationType',
        enumValues: BotMediaMetadata_OrientationType.values)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BotMediaMetadata clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BotMediaMetadata copyWith(void Function(BotMediaMetadata) updates) =>
      super.copyWith((message) => updates(message as BotMediaMetadata))
          as BotMediaMetadata;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use BotMediaMetadata() / BotMediaMetadata.new instead')
  static BotMediaMetadata create() => BotMediaMetadata._();
  static $pb.GeneratedMessage $_createMessage() => BotMediaMetadata._();
  @$core.override
  BotMediaMetadata createEmptyInstance() => BotMediaMetadata._();
  @$core.pragma('dart2js:noInline')
  static BotMediaMetadata getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<BotMediaMetadata>(
          BotMediaMetadata.$_createMessage);
  static BotMediaMetadata? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get fileSHA256 => $_getSZ(0);
  @$pb.TagNumber(1)
  set fileSHA256($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasFileSHA256() => $_has(0);
  @$pb.TagNumber(1)
  void clearFileSHA256() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get mediaKey => $_getSZ(1);
  @$pb.TagNumber(2)
  set mediaKey($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasMediaKey() => $_has(1);
  @$pb.TagNumber(2)
  void clearMediaKey() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get fileEncSHA256 => $_getSZ(2);
  @$pb.TagNumber(3)
  set fileEncSHA256($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasFileEncSHA256() => $_has(2);
  @$pb.TagNumber(3)
  void clearFileEncSHA256() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get directPath => $_getSZ(3);
  @$pb.TagNumber(4)
  set directPath($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasDirectPath() => $_has(3);
  @$pb.TagNumber(4)
  void clearDirectPath() => $_clearField(4);

  @$pb.TagNumber(5)
  $fixnum.Int64 get mediaKeyTimestamp => $_getI64(4);
  @$pb.TagNumber(5)
  set mediaKeyTimestamp($fixnum.Int64 value) => $_setInt64(4, value);
  @$pb.TagNumber(5)
  $core.bool hasMediaKeyTimestamp() => $_has(4);
  @$pb.TagNumber(5)
  void clearMediaKeyTimestamp() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get mimetype => $_getSZ(5);
  @$pb.TagNumber(6)
  set mimetype($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasMimetype() => $_has(5);
  @$pb.TagNumber(6)
  void clearMimetype() => $_clearField(6);

  @$pb.TagNumber(7)
  BotMediaMetadata_OrientationType get orientationType => $_getN(6);
  @$pb.TagNumber(7)
  set orientationType(BotMediaMetadata_OrientationType value) =>
      $_setField(7, value);
  @$pb.TagNumber(7)
  $core.bool hasOrientationType() => $_has(6);
  @$pb.TagNumber(7)
  void clearOrientationType() => $_clearField(7);
}

class BotReminderMetadata extends $pb.GeneratedMessage {
  factory BotReminderMetadata({
    $0.MessageKey? requestMessageKey,
    BotReminderMetadata_ReminderAction? action,
    $core.String? name,
    $fixnum.Int64? nextTriggerTimestamp,
    BotReminderMetadata_ReminderFrequency? frequency,
  }) {
    final result = BotReminderMetadata._();
    if (requestMessageKey != null) result.requestMessageKey = requestMessageKey;
    if (action != null) result.action = action;
    if (name != null) result.name = name;
    if (nextTriggerTimestamp != null)
      result.nextTriggerTimestamp = nextTriggerTimestamp;
    if (frequency != null) result.frequency = frequency;
    return result;
  }

  BotReminderMetadata._();

  factory BotReminderMetadata.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BotReminderMetadata()..mergeFromBuffer(data, registry);
  factory BotReminderMetadata.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BotReminderMetadata()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'BotReminderMetadata',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufsAICommon'),
      createEmptyInstance: BotReminderMetadata.$_createMessage)
    ..aOM<$0.MessageKey>(1, _omitFieldNames ? '' : 'requestMessageKey',
        protoName: 'requestMessageKey',
        subBuilder: $0.MessageKey.$_createMessage)
    ..aE<BotReminderMetadata_ReminderAction>(2, _omitFieldNames ? '' : 'action',
        enumValues: BotReminderMetadata_ReminderAction.values)
    ..aOS(3, _omitFieldNames ? '' : 'name')
    ..a<$fixnum.Int64>(
        4, _omitFieldNames ? '' : 'nextTriggerTimestamp', $pb.PbFieldType.OU6,
        protoName: 'nextTriggerTimestamp', defaultOrMaker: $fixnum.Int64.ZERO)
    ..aE<BotReminderMetadata_ReminderFrequency>(
        5, _omitFieldNames ? '' : 'frequency',
        enumValues: BotReminderMetadata_ReminderFrequency.values)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BotReminderMetadata clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BotReminderMetadata copyWith(void Function(BotReminderMetadata) updates) =>
      super.copyWith((message) => updates(message as BotReminderMetadata))
          as BotReminderMetadata;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core
      .Deprecated('Use BotReminderMetadata() / BotReminderMetadata.new instead')
  static BotReminderMetadata create() => BotReminderMetadata._();
  static $pb.GeneratedMessage $_createMessage() => BotReminderMetadata._();
  @$core.override
  BotReminderMetadata createEmptyInstance() => BotReminderMetadata._();
  @$core.pragma('dart2js:noInline')
  static BotReminderMetadata getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<BotReminderMetadata>(
          BotReminderMetadata.$_createMessage);
  static BotReminderMetadata? _defaultInstance;

  @$pb.TagNumber(1)
  $0.MessageKey get requestMessageKey => $_getN(0);
  @$pb.TagNumber(1)
  set requestMessageKey($0.MessageKey value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasRequestMessageKey() => $_has(0);
  @$pb.TagNumber(1)
  void clearRequestMessageKey() => $_clearField(1);
  @$pb.TagNumber(1)
  $0.MessageKey ensureRequestMessageKey() => $_ensure(0);

  @$pb.TagNumber(2)
  BotReminderMetadata_ReminderAction get action => $_getN(1);
  @$pb.TagNumber(2)
  set action(BotReminderMetadata_ReminderAction value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasAction() => $_has(1);
  @$pb.TagNumber(2)
  void clearAction() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get name => $_getSZ(2);
  @$pb.TagNumber(3)
  set name($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasName() => $_has(2);
  @$pb.TagNumber(3)
  void clearName() => $_clearField(3);

  @$pb.TagNumber(4)
  $fixnum.Int64 get nextTriggerTimestamp => $_getI64(3);
  @$pb.TagNumber(4)
  set nextTriggerTimestamp($fixnum.Int64 value) => $_setInt64(3, value);
  @$pb.TagNumber(4)
  $core.bool hasNextTriggerTimestamp() => $_has(3);
  @$pb.TagNumber(4)
  void clearNextTriggerTimestamp() => $_clearField(4);

  @$pb.TagNumber(5)
  BotReminderMetadata_ReminderFrequency get frequency => $_getN(4);
  @$pb.TagNumber(5)
  set frequency(BotReminderMetadata_ReminderFrequency value) =>
      $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasFrequency() => $_has(4);
  @$pb.TagNumber(5)
  void clearFrequency() => $_clearField(5);
}

class BotModelMetadata extends $pb.GeneratedMessage {
  factory BotModelMetadata({
    BotModelMetadata_ModelType? modelType,
    BotModelMetadata_PremiumModelStatus? premiumModelStatus,
    $core.String? modelNameOverride,
  }) {
    final result = BotModelMetadata._();
    if (modelType != null) result.modelType = modelType;
    if (premiumModelStatus != null)
      result.premiumModelStatus = premiumModelStatus;
    if (modelNameOverride != null) result.modelNameOverride = modelNameOverride;
    return result;
  }

  BotModelMetadata._();

  factory BotModelMetadata.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BotModelMetadata()..mergeFromBuffer(data, registry);
  factory BotModelMetadata.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BotModelMetadata()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'BotModelMetadata',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufsAICommon'),
      createEmptyInstance: BotModelMetadata.$_createMessage)
    ..aE<BotModelMetadata_ModelType>(1, _omitFieldNames ? '' : 'modelType',
        protoName: 'modelType', enumValues: BotModelMetadata_ModelType.values)
    ..aE<BotModelMetadata_PremiumModelStatus>(
        2, _omitFieldNames ? '' : 'premiumModelStatus',
        protoName: 'premiumModelStatus',
        enumValues: BotModelMetadata_PremiumModelStatus.values)
    ..aOS(3, _omitFieldNames ? '' : 'modelNameOverride',
        protoName: 'modelNameOverride')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BotModelMetadata clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BotModelMetadata copyWith(void Function(BotModelMetadata) updates) =>
      super.copyWith((message) => updates(message as BotModelMetadata))
          as BotModelMetadata;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use BotModelMetadata() / BotModelMetadata.new instead')
  static BotModelMetadata create() => BotModelMetadata._();
  static $pb.GeneratedMessage $_createMessage() => BotModelMetadata._();
  @$core.override
  BotModelMetadata createEmptyInstance() => BotModelMetadata._();
  @$core.pragma('dart2js:noInline')
  static BotModelMetadata getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<BotModelMetadata>(
          BotModelMetadata.$_createMessage);
  static BotModelMetadata? _defaultInstance;

  @$pb.TagNumber(1)
  BotModelMetadata_ModelType get modelType => $_getN(0);
  @$pb.TagNumber(1)
  set modelType(BotModelMetadata_ModelType value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasModelType() => $_has(0);
  @$pb.TagNumber(1)
  void clearModelType() => $_clearField(1);

  @$pb.TagNumber(2)
  BotModelMetadata_PremiumModelStatus get premiumModelStatus => $_getN(1);
  @$pb.TagNumber(2)
  set premiumModelStatus(BotModelMetadata_PremiumModelStatus value) =>
      $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasPremiumModelStatus() => $_has(1);
  @$pb.TagNumber(2)
  void clearPremiumModelStatus() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get modelNameOverride => $_getSZ(2);
  @$pb.TagNumber(3)
  set modelNameOverride($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasModelNameOverride() => $_has(2);
  @$pb.TagNumber(3)
  void clearModelNameOverride() => $_clearField(3);
}

class BotProgressIndicatorMetadata_BotPlanningStepMetadata_BotPlanningSearchSourcesMetadata
    extends $pb.GeneratedMessage {
  factory BotProgressIndicatorMetadata_BotPlanningStepMetadata_BotPlanningSearchSourcesMetadata({
    $core.String? sourceTitle,
    BotProgressIndicatorMetadata_BotPlanningStepMetadata_BotPlanningSearchSourcesMetadata_BotPlanningSearchSourceProvider?
        provider,
    $core.String? sourceURL,
  }) {
    final result =
        BotProgressIndicatorMetadata_BotPlanningStepMetadata_BotPlanningSearchSourcesMetadata
            ._();
    if (sourceTitle != null) result.sourceTitle = sourceTitle;
    if (provider != null) result.provider = provider;
    if (sourceURL != null) result.sourceURL = sourceURL;
    return result;
  }

  BotProgressIndicatorMetadata_BotPlanningStepMetadata_BotPlanningSearchSourcesMetadata._();

  factory BotProgressIndicatorMetadata_BotPlanningStepMetadata_BotPlanningSearchSourcesMetadata.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BotProgressIndicatorMetadata_BotPlanningStepMetadata_BotPlanningSearchSourcesMetadata()
        ..mergeFromBuffer(data, registry);
  factory BotProgressIndicatorMetadata_BotPlanningStepMetadata_BotPlanningSearchSourcesMetadata.fromJson(
          $core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BotProgressIndicatorMetadata_BotPlanningStepMetadata_BotPlanningSearchSourcesMetadata()
        ..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames
          ? ''
          : 'BotProgressIndicatorMetadata.BotPlanningStepMetadata.BotPlanningSearchSourcesMetadata',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufsAICommon'),
      createEmptyInstance:
          BotProgressIndicatorMetadata_BotPlanningStepMetadata_BotPlanningSearchSourcesMetadata
              .$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'sourceTitle', protoName: 'sourceTitle')
    ..aE<BotProgressIndicatorMetadata_BotPlanningStepMetadata_BotPlanningSearchSourcesMetadata_BotPlanningSearchSourceProvider>(
        2, _omitFieldNames ? '' : 'provider',
        enumValues:
            BotProgressIndicatorMetadata_BotPlanningStepMetadata_BotPlanningSearchSourcesMetadata_BotPlanningSearchSourceProvider
                .values)
    ..aOS(3, _omitFieldNames ? '' : 'sourceURL', protoName: 'sourceURL')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BotProgressIndicatorMetadata_BotPlanningStepMetadata_BotPlanningSearchSourcesMetadata
      clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BotProgressIndicatorMetadata_BotPlanningStepMetadata_BotPlanningSearchSourcesMetadata copyWith(
          void Function(
                  BotProgressIndicatorMetadata_BotPlanningStepMetadata_BotPlanningSearchSourcesMetadata)
              updates) =>
      super.copyWith((message) => updates(message
              as BotProgressIndicatorMetadata_BotPlanningStepMetadata_BotPlanningSearchSourcesMetadata))
          as BotProgressIndicatorMetadata_BotPlanningStepMetadata_BotPlanningSearchSourcesMetadata;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use BotProgressIndicatorMetadata_BotPlanningStepMetadata_BotPlanningSearchSourcesMetadata() / BotProgressIndicatorMetadata_BotPlanningStepMetadata_BotPlanningSearchSourcesMetadata.new instead')
  static BotProgressIndicatorMetadata_BotPlanningStepMetadata_BotPlanningSearchSourcesMetadata
      create() =>
          BotProgressIndicatorMetadata_BotPlanningStepMetadata_BotPlanningSearchSourcesMetadata
              ._();
  static $pb.GeneratedMessage $_createMessage() =>
      BotProgressIndicatorMetadata_BotPlanningStepMetadata_BotPlanningSearchSourcesMetadata
          ._();
  @$core.override
  BotProgressIndicatorMetadata_BotPlanningStepMetadata_BotPlanningSearchSourcesMetadata
      createEmptyInstance() =>
          BotProgressIndicatorMetadata_BotPlanningStepMetadata_BotPlanningSearchSourcesMetadata
              ._();
  @$core.pragma('dart2js:noInline')
  static BotProgressIndicatorMetadata_BotPlanningStepMetadata_BotPlanningSearchSourcesMetadata
      getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<
              BotProgressIndicatorMetadata_BotPlanningStepMetadata_BotPlanningSearchSourcesMetadata>(
          BotProgressIndicatorMetadata_BotPlanningStepMetadata_BotPlanningSearchSourcesMetadata
              .$_createMessage);
  static BotProgressIndicatorMetadata_BotPlanningStepMetadata_BotPlanningSearchSourcesMetadata?
      _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get sourceTitle => $_getSZ(0);
  @$pb.TagNumber(1)
  set sourceTitle($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSourceTitle() => $_has(0);
  @$pb.TagNumber(1)
  void clearSourceTitle() => $_clearField(1);

  @$pb.TagNumber(2)
  BotProgressIndicatorMetadata_BotPlanningStepMetadata_BotPlanningSearchSourcesMetadata_BotPlanningSearchSourceProvider
      get provider => $_getN(1);
  @$pb.TagNumber(2)
  set provider(
          BotProgressIndicatorMetadata_BotPlanningStepMetadata_BotPlanningSearchSourcesMetadata_BotPlanningSearchSourceProvider
              value) =>
      $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasProvider() => $_has(1);
  @$pb.TagNumber(2)
  void clearProvider() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get sourceURL => $_getSZ(2);
  @$pb.TagNumber(3)
  set sourceURL($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasSourceURL() => $_has(2);
  @$pb.TagNumber(3)
  void clearSourceURL() => $_clearField(3);
}

class BotProgressIndicatorMetadata_BotPlanningStepMetadata_BotPlanningStepSectionMetadata
    extends $pb.GeneratedMessage {
  factory BotProgressIndicatorMetadata_BotPlanningStepMetadata_BotPlanningStepSectionMetadata({
    $core.String? sectionTitle,
    $core.String? sectionBody,
    $core.Iterable<
            BotProgressIndicatorMetadata_BotPlanningStepMetadata_BotPlanningSearchSourceMetadata>?
        sourcesMetadata,
  }) {
    final result =
        BotProgressIndicatorMetadata_BotPlanningStepMetadata_BotPlanningStepSectionMetadata
            ._();
    if (sectionTitle != null) result.sectionTitle = sectionTitle;
    if (sectionBody != null) result.sectionBody = sectionBody;
    if (sourcesMetadata != null) result.sourcesMetadata.addAll(sourcesMetadata);
    return result;
  }

  BotProgressIndicatorMetadata_BotPlanningStepMetadata_BotPlanningStepSectionMetadata._();

  factory BotProgressIndicatorMetadata_BotPlanningStepMetadata_BotPlanningStepSectionMetadata.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BotProgressIndicatorMetadata_BotPlanningStepMetadata_BotPlanningStepSectionMetadata()
        ..mergeFromBuffer(data, registry);
  factory BotProgressIndicatorMetadata_BotPlanningStepMetadata_BotPlanningStepSectionMetadata.fromJson(
          $core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BotProgressIndicatorMetadata_BotPlanningStepMetadata_BotPlanningStepSectionMetadata()
        ..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames
          ? ''
          : 'BotProgressIndicatorMetadata.BotPlanningStepMetadata.BotPlanningStepSectionMetadata',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufsAICommon'),
      createEmptyInstance:
          BotProgressIndicatorMetadata_BotPlanningStepMetadata_BotPlanningStepSectionMetadata
              .$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'sectionTitle', protoName: 'sectionTitle')
    ..aOS(2, _omitFieldNames ? '' : 'sectionBody', protoName: 'sectionBody')
    ..pPM<BotProgressIndicatorMetadata_BotPlanningStepMetadata_BotPlanningSearchSourceMetadata>(
        3, _omitFieldNames ? '' : 'sourcesMetadata',
        protoName: 'sourcesMetadata',
        subBuilder:
            BotProgressIndicatorMetadata_BotPlanningStepMetadata_BotPlanningSearchSourceMetadata
                .$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BotProgressIndicatorMetadata_BotPlanningStepMetadata_BotPlanningStepSectionMetadata
      clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BotProgressIndicatorMetadata_BotPlanningStepMetadata_BotPlanningStepSectionMetadata copyWith(
          void Function(
                  BotProgressIndicatorMetadata_BotPlanningStepMetadata_BotPlanningStepSectionMetadata)
              updates) =>
      super.copyWith((message) => updates(message
              as BotProgressIndicatorMetadata_BotPlanningStepMetadata_BotPlanningStepSectionMetadata))
          as BotProgressIndicatorMetadata_BotPlanningStepMetadata_BotPlanningStepSectionMetadata;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use BotProgressIndicatorMetadata_BotPlanningStepMetadata_BotPlanningStepSectionMetadata() / BotProgressIndicatorMetadata_BotPlanningStepMetadata_BotPlanningStepSectionMetadata.new instead')
  static BotProgressIndicatorMetadata_BotPlanningStepMetadata_BotPlanningStepSectionMetadata
      create() =>
          BotProgressIndicatorMetadata_BotPlanningStepMetadata_BotPlanningStepSectionMetadata
              ._();
  static $pb.GeneratedMessage $_createMessage() =>
      BotProgressIndicatorMetadata_BotPlanningStepMetadata_BotPlanningStepSectionMetadata
          ._();
  @$core.override
  BotProgressIndicatorMetadata_BotPlanningStepMetadata_BotPlanningStepSectionMetadata
      createEmptyInstance() =>
          BotProgressIndicatorMetadata_BotPlanningStepMetadata_BotPlanningStepSectionMetadata
              ._();
  @$core.pragma('dart2js:noInline')
  static BotProgressIndicatorMetadata_BotPlanningStepMetadata_BotPlanningStepSectionMetadata
      getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<
              BotProgressIndicatorMetadata_BotPlanningStepMetadata_BotPlanningStepSectionMetadata>(
          BotProgressIndicatorMetadata_BotPlanningStepMetadata_BotPlanningStepSectionMetadata
              .$_createMessage);
  static BotProgressIndicatorMetadata_BotPlanningStepMetadata_BotPlanningStepSectionMetadata?
      _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get sectionTitle => $_getSZ(0);
  @$pb.TagNumber(1)
  set sectionTitle($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSectionTitle() => $_has(0);
  @$pb.TagNumber(1)
  void clearSectionTitle() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get sectionBody => $_getSZ(1);
  @$pb.TagNumber(2)
  set sectionBody($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasSectionBody() => $_has(1);
  @$pb.TagNumber(2)
  void clearSectionBody() => $_clearField(2);

  @$pb.TagNumber(3)
  $pb.PbList<
          BotProgressIndicatorMetadata_BotPlanningStepMetadata_BotPlanningSearchSourceMetadata>
      get sourcesMetadata => $_getList(2);
}

class BotProgressIndicatorMetadata_BotPlanningStepMetadata_BotPlanningSearchSourceMetadata
    extends $pb.GeneratedMessage {
  factory BotProgressIndicatorMetadata_BotPlanningStepMetadata_BotPlanningSearchSourceMetadata({
    $core.String? title,
    BotProgressIndicatorMetadata_BotPlanningStepMetadata_BotSearchSourceProvider?
        provider,
    $core.String? sourceURL,
    $core.String? favIconURL,
  }) {
    final result =
        BotProgressIndicatorMetadata_BotPlanningStepMetadata_BotPlanningSearchSourceMetadata
            ._();
    if (title != null) result.title = title;
    if (provider != null) result.provider = provider;
    if (sourceURL != null) result.sourceURL = sourceURL;
    if (favIconURL != null) result.favIconURL = favIconURL;
    return result;
  }

  BotProgressIndicatorMetadata_BotPlanningStepMetadata_BotPlanningSearchSourceMetadata._();

  factory BotProgressIndicatorMetadata_BotPlanningStepMetadata_BotPlanningSearchSourceMetadata.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BotProgressIndicatorMetadata_BotPlanningStepMetadata_BotPlanningSearchSourceMetadata()
        ..mergeFromBuffer(data, registry);
  factory BotProgressIndicatorMetadata_BotPlanningStepMetadata_BotPlanningSearchSourceMetadata.fromJson(
          $core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BotProgressIndicatorMetadata_BotPlanningStepMetadata_BotPlanningSearchSourceMetadata()
        ..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames
          ? ''
          : 'BotProgressIndicatorMetadata.BotPlanningStepMetadata.BotPlanningSearchSourceMetadata',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufsAICommon'),
      createEmptyInstance:
          BotProgressIndicatorMetadata_BotPlanningStepMetadata_BotPlanningSearchSourceMetadata
              .$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'title')
    ..aE<BotProgressIndicatorMetadata_BotPlanningStepMetadata_BotSearchSourceProvider>(
        2, _omitFieldNames ? '' : 'provider',
        enumValues:
            BotProgressIndicatorMetadata_BotPlanningStepMetadata_BotSearchSourceProvider
                .values)
    ..aOS(3, _omitFieldNames ? '' : 'sourceURL', protoName: 'sourceURL')
    ..aOS(4, _omitFieldNames ? '' : 'favIconURL', protoName: 'favIconURL')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BotProgressIndicatorMetadata_BotPlanningStepMetadata_BotPlanningSearchSourceMetadata
      clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BotProgressIndicatorMetadata_BotPlanningStepMetadata_BotPlanningSearchSourceMetadata copyWith(
          void Function(
                  BotProgressIndicatorMetadata_BotPlanningStepMetadata_BotPlanningSearchSourceMetadata)
              updates) =>
      super.copyWith((message) => updates(message
              as BotProgressIndicatorMetadata_BotPlanningStepMetadata_BotPlanningSearchSourceMetadata))
          as BotProgressIndicatorMetadata_BotPlanningStepMetadata_BotPlanningSearchSourceMetadata;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use BotProgressIndicatorMetadata_BotPlanningStepMetadata_BotPlanningSearchSourceMetadata() / BotProgressIndicatorMetadata_BotPlanningStepMetadata_BotPlanningSearchSourceMetadata.new instead')
  static BotProgressIndicatorMetadata_BotPlanningStepMetadata_BotPlanningSearchSourceMetadata
      create() =>
          BotProgressIndicatorMetadata_BotPlanningStepMetadata_BotPlanningSearchSourceMetadata
              ._();
  static $pb.GeneratedMessage $_createMessage() =>
      BotProgressIndicatorMetadata_BotPlanningStepMetadata_BotPlanningSearchSourceMetadata
          ._();
  @$core.override
  BotProgressIndicatorMetadata_BotPlanningStepMetadata_BotPlanningSearchSourceMetadata
      createEmptyInstance() =>
          BotProgressIndicatorMetadata_BotPlanningStepMetadata_BotPlanningSearchSourceMetadata
              ._();
  @$core.pragma('dart2js:noInline')
  static BotProgressIndicatorMetadata_BotPlanningStepMetadata_BotPlanningSearchSourceMetadata
      getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<
              BotProgressIndicatorMetadata_BotPlanningStepMetadata_BotPlanningSearchSourceMetadata>(
          BotProgressIndicatorMetadata_BotPlanningStepMetadata_BotPlanningSearchSourceMetadata
              .$_createMessage);
  static BotProgressIndicatorMetadata_BotPlanningStepMetadata_BotPlanningSearchSourceMetadata?
      _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get title => $_getSZ(0);
  @$pb.TagNumber(1)
  set title($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasTitle() => $_has(0);
  @$pb.TagNumber(1)
  void clearTitle() => $_clearField(1);

  @$pb.TagNumber(2)
  BotProgressIndicatorMetadata_BotPlanningStepMetadata_BotSearchSourceProvider
      get provider => $_getN(1);
  @$pb.TagNumber(2)
  set provider(
          BotProgressIndicatorMetadata_BotPlanningStepMetadata_BotSearchSourceProvider
              value) =>
      $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasProvider() => $_has(1);
  @$pb.TagNumber(2)
  void clearProvider() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get sourceURL => $_getSZ(2);
  @$pb.TagNumber(3)
  set sourceURL($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasSourceURL() => $_has(2);
  @$pb.TagNumber(3)
  void clearSourceURL() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get favIconURL => $_getSZ(3);
  @$pb.TagNumber(4)
  set favIconURL($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasFavIconURL() => $_has(3);
  @$pb.TagNumber(4)
  void clearFavIconURL() => $_clearField(4);
}

class BotProgressIndicatorMetadata_BotPlanningStepMetadata
    extends $pb.GeneratedMessage {
  factory BotProgressIndicatorMetadata_BotPlanningStepMetadata({
    $core.String? statusTitle,
    $core.String? statusBody,
    $core.Iterable<
            BotProgressIndicatorMetadata_BotPlanningStepMetadata_BotPlanningSearchSourcesMetadata>?
        sourcesMetadata,
    BotProgressIndicatorMetadata_BotPlanningStepMetadata_PlanningStepStatus?
        status,
    $core.bool? isReasoning,
    $core.bool? isEnhancedSearch,
    $core.Iterable<
            BotProgressIndicatorMetadata_BotPlanningStepMetadata_BotPlanningStepSectionMetadata>?
        sections,
  }) {
    final result = BotProgressIndicatorMetadata_BotPlanningStepMetadata._();
    if (statusTitle != null) result.statusTitle = statusTitle;
    if (statusBody != null) result.statusBody = statusBody;
    if (sourcesMetadata != null) result.sourcesMetadata.addAll(sourcesMetadata);
    if (status != null) result.status = status;
    if (isReasoning != null) result.isReasoning = isReasoning;
    if (isEnhancedSearch != null) result.isEnhancedSearch = isEnhancedSearch;
    if (sections != null) result.sections.addAll(sections);
    return result;
  }

  BotProgressIndicatorMetadata_BotPlanningStepMetadata._();

  factory BotProgressIndicatorMetadata_BotPlanningStepMetadata.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BotProgressIndicatorMetadata_BotPlanningStepMetadata()
        ..mergeFromBuffer(data, registry);
  factory BotProgressIndicatorMetadata_BotPlanningStepMetadata.fromJson(
          $core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BotProgressIndicatorMetadata_BotPlanningStepMetadata()
        ..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames
          ? ''
          : 'BotProgressIndicatorMetadata.BotPlanningStepMetadata',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufsAICommon'),
      createEmptyInstance:
          BotProgressIndicatorMetadata_BotPlanningStepMetadata.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'statusTitle', protoName: 'statusTitle')
    ..aOS(2, _omitFieldNames ? '' : 'statusBody', protoName: 'statusBody')
    ..pPM<BotProgressIndicatorMetadata_BotPlanningStepMetadata_BotPlanningSearchSourcesMetadata>(
        3, _omitFieldNames ? '' : 'sourcesMetadata',
        protoName: 'sourcesMetadata',
        subBuilder:
            BotProgressIndicatorMetadata_BotPlanningStepMetadata_BotPlanningSearchSourcesMetadata
                .$_createMessage)
    ..aE<BotProgressIndicatorMetadata_BotPlanningStepMetadata_PlanningStepStatus>(
        4, _omitFieldNames ? '' : 'status',
        enumValues:
            BotProgressIndicatorMetadata_BotPlanningStepMetadata_PlanningStepStatus
                .values)
    ..aOB(5, _omitFieldNames ? '' : 'isReasoning', protoName: 'isReasoning')
    ..aOB(6, _omitFieldNames ? '' : 'isEnhancedSearch',
        protoName: 'isEnhancedSearch')
    ..pPM<BotProgressIndicatorMetadata_BotPlanningStepMetadata_BotPlanningStepSectionMetadata>(
        7, _omitFieldNames ? '' : 'sections',
        subBuilder:
            BotProgressIndicatorMetadata_BotPlanningStepMetadata_BotPlanningStepSectionMetadata
                .$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BotProgressIndicatorMetadata_BotPlanningStepMetadata clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BotProgressIndicatorMetadata_BotPlanningStepMetadata copyWith(
          void Function(BotProgressIndicatorMetadata_BotPlanningStepMetadata)
              updates) =>
      super.copyWith((message) => updates(
              message as BotProgressIndicatorMetadata_BotPlanningStepMetadata))
          as BotProgressIndicatorMetadata_BotPlanningStepMetadata;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use BotProgressIndicatorMetadata_BotPlanningStepMetadata() / BotProgressIndicatorMetadata_BotPlanningStepMetadata.new instead')
  static BotProgressIndicatorMetadata_BotPlanningStepMetadata create() =>
      BotProgressIndicatorMetadata_BotPlanningStepMetadata._();
  static $pb.GeneratedMessage $_createMessage() =>
      BotProgressIndicatorMetadata_BotPlanningStepMetadata._();
  @$core.override
  BotProgressIndicatorMetadata_BotPlanningStepMetadata createEmptyInstance() =>
      BotProgressIndicatorMetadata_BotPlanningStepMetadata._();
  @$core.pragma('dart2js:noInline')
  static BotProgressIndicatorMetadata_BotPlanningStepMetadata getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<
              BotProgressIndicatorMetadata_BotPlanningStepMetadata>(
          BotProgressIndicatorMetadata_BotPlanningStepMetadata.$_createMessage);
  static BotProgressIndicatorMetadata_BotPlanningStepMetadata? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get statusTitle => $_getSZ(0);
  @$pb.TagNumber(1)
  set statusTitle($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasStatusTitle() => $_has(0);
  @$pb.TagNumber(1)
  void clearStatusTitle() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get statusBody => $_getSZ(1);
  @$pb.TagNumber(2)
  set statusBody($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasStatusBody() => $_has(1);
  @$pb.TagNumber(2)
  void clearStatusBody() => $_clearField(2);

  @$pb.TagNumber(3)
  $pb.PbList<
          BotProgressIndicatorMetadata_BotPlanningStepMetadata_BotPlanningSearchSourcesMetadata>
      get sourcesMetadata => $_getList(2);

  @$pb.TagNumber(4)
  BotProgressIndicatorMetadata_BotPlanningStepMetadata_PlanningStepStatus
      get status => $_getN(3);
  @$pb.TagNumber(4)
  set status(
          BotProgressIndicatorMetadata_BotPlanningStepMetadata_PlanningStepStatus
              value) =>
      $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasStatus() => $_has(3);
  @$pb.TagNumber(4)
  void clearStatus() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.bool get isReasoning => $_getBF(4);
  @$pb.TagNumber(5)
  set isReasoning($core.bool value) => $_setBool(4, value);
  @$pb.TagNumber(5)
  $core.bool hasIsReasoning() => $_has(4);
  @$pb.TagNumber(5)
  void clearIsReasoning() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.bool get isEnhancedSearch => $_getBF(5);
  @$pb.TagNumber(6)
  set isEnhancedSearch($core.bool value) => $_setBool(5, value);
  @$pb.TagNumber(6)
  $core.bool hasIsEnhancedSearch() => $_has(5);
  @$pb.TagNumber(6)
  void clearIsEnhancedSearch() => $_clearField(6);

  @$pb.TagNumber(7)
  $pb.PbList<
          BotProgressIndicatorMetadata_BotPlanningStepMetadata_BotPlanningStepSectionMetadata>
      get sections => $_getList(6);
}

class BotProgressIndicatorMetadata extends $pb.GeneratedMessage {
  factory BotProgressIndicatorMetadata({
    $core.String? progressDescription,
    $core.Iterable<BotProgressIndicatorMetadata_BotPlanningStepMetadata>?
        stepsMetadata,
    $fixnum.Int64? estimatedCompletionTime,
  }) {
    final result = BotProgressIndicatorMetadata._();
    if (progressDescription != null)
      result.progressDescription = progressDescription;
    if (stepsMetadata != null) result.stepsMetadata.addAll(stepsMetadata);
    if (estimatedCompletionTime != null)
      result.estimatedCompletionTime = estimatedCompletionTime;
    return result;
  }

  BotProgressIndicatorMetadata._();

  factory BotProgressIndicatorMetadata.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BotProgressIndicatorMetadata()..mergeFromBuffer(data, registry);
  factory BotProgressIndicatorMetadata.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BotProgressIndicatorMetadata()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'BotProgressIndicatorMetadata',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufsAICommon'),
      createEmptyInstance: BotProgressIndicatorMetadata.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'progressDescription',
        protoName: 'progressDescription')
    ..pPM<BotProgressIndicatorMetadata_BotPlanningStepMetadata>(
        2, _omitFieldNames ? '' : 'stepsMetadata',
        protoName: 'stepsMetadata',
        subBuilder: BotProgressIndicatorMetadata_BotPlanningStepMetadata
            .$_createMessage)
    ..aInt64(3, _omitFieldNames ? '' : 'estimatedCompletionTime',
        protoName: 'estimatedCompletionTime')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BotProgressIndicatorMetadata clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BotProgressIndicatorMetadata copyWith(
          void Function(BotProgressIndicatorMetadata) updates) =>
      super.copyWith(
              (message) => updates(message as BotProgressIndicatorMetadata))
          as BotProgressIndicatorMetadata;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use BotProgressIndicatorMetadata() / BotProgressIndicatorMetadata.new instead')
  static BotProgressIndicatorMetadata create() =>
      BotProgressIndicatorMetadata._();
  static $pb.GeneratedMessage $_createMessage() =>
      BotProgressIndicatorMetadata._();
  @$core.override
  BotProgressIndicatorMetadata createEmptyInstance() =>
      BotProgressIndicatorMetadata._();
  @$core.pragma('dart2js:noInline')
  static BotProgressIndicatorMetadata getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<BotProgressIndicatorMetadata>(
          BotProgressIndicatorMetadata.$_createMessage);
  static BotProgressIndicatorMetadata? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get progressDescription => $_getSZ(0);
  @$pb.TagNumber(1)
  set progressDescription($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasProgressDescription() => $_has(0);
  @$pb.TagNumber(1)
  void clearProgressDescription() => $_clearField(1);

  @$pb.TagNumber(2)
  $pb.PbList<BotProgressIndicatorMetadata_BotPlanningStepMetadata>
      get stepsMetadata => $_getList(1);

  @$pb.TagNumber(3)
  $fixnum.Int64 get estimatedCompletionTime => $_getI64(2);
  @$pb.TagNumber(3)
  set estimatedCompletionTime($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(3)
  $core.bool hasEstimatedCompletionTime() => $_has(2);
  @$pb.TagNumber(3)
  void clearEstimatedCompletionTime() => $_clearField(3);
}

class BotCapabilityMetadata extends $pb.GeneratedMessage {
  factory BotCapabilityMetadata({
    $core.Iterable<BotCapabilityMetadata_BotCapabilityType>? capabilities,
  }) {
    final result = BotCapabilityMetadata._();
    if (capabilities != null) result.capabilities.addAll(capabilities);
    return result;
  }

  BotCapabilityMetadata._();

  factory BotCapabilityMetadata.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BotCapabilityMetadata()..mergeFromBuffer(data, registry);
  factory BotCapabilityMetadata.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BotCapabilityMetadata()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'BotCapabilityMetadata',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufsAICommon'),
      createEmptyInstance: BotCapabilityMetadata.$_createMessage)
    ..pPE<BotCapabilityMetadata_BotCapabilityType>(
        1, _omitFieldNames ? '' : 'capabilities',
        enumValues: BotCapabilityMetadata_BotCapabilityType.values)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BotCapabilityMetadata clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BotCapabilityMetadata copyWith(
          void Function(BotCapabilityMetadata) updates) =>
      super.copyWith((message) => updates(message as BotCapabilityMetadata))
          as BotCapabilityMetadata;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use BotCapabilityMetadata() / BotCapabilityMetadata.new instead')
  static BotCapabilityMetadata create() => BotCapabilityMetadata._();
  static $pb.GeneratedMessage $_createMessage() => BotCapabilityMetadata._();
  @$core.override
  BotCapabilityMetadata createEmptyInstance() => BotCapabilityMetadata._();
  @$core.pragma('dart2js:noInline')
  static BotCapabilityMetadata getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<BotCapabilityMetadata>(
          BotCapabilityMetadata.$_createMessage);
  static BotCapabilityMetadata? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<BotCapabilityMetadata_BotCapabilityType> get capabilities =>
      $_getList(0);
}

class BotModeSelectionMetadata extends $pb.GeneratedMessage {
  factory BotModeSelectionMetadata({
    $core.Iterable<BotModeSelectionMetadata_BotUserSelectionMode>? mode,
    $core.Iterable<$core.int>? overrideMode,
  }) {
    final result = BotModeSelectionMetadata._();
    if (mode != null) result.mode.addAll(mode);
    if (overrideMode != null) result.overrideMode.addAll(overrideMode);
    return result;
  }

  BotModeSelectionMetadata._();

  factory BotModeSelectionMetadata.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BotModeSelectionMetadata()..mergeFromBuffer(data, registry);
  factory BotModeSelectionMetadata.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BotModeSelectionMetadata()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'BotModeSelectionMetadata',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufsAICommon'),
      createEmptyInstance: BotModeSelectionMetadata.$_createMessage)
    ..pPE<BotModeSelectionMetadata_BotUserSelectionMode>(
        1, _omitFieldNames ? '' : 'mode',
        enumValues: BotModeSelectionMetadata_BotUserSelectionMode.values)
    ..p<$core.int>(
        2, _omitFieldNames ? '' : 'overrideMode', $pb.PbFieldType.PU3,
        protoName: 'overrideMode')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BotModeSelectionMetadata clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BotModeSelectionMetadata copyWith(
          void Function(BotModeSelectionMetadata) updates) =>
      super.copyWith((message) => updates(message as BotModeSelectionMetadata))
          as BotModeSelectionMetadata;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use BotModeSelectionMetadata() / BotModeSelectionMetadata.new instead')
  static BotModeSelectionMetadata create() => BotModeSelectionMetadata._();
  static $pb.GeneratedMessage $_createMessage() => BotModeSelectionMetadata._();
  @$core.override
  BotModeSelectionMetadata createEmptyInstance() =>
      BotModeSelectionMetadata._();
  @$core.pragma('dart2js:noInline')
  static BotModeSelectionMetadata getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<BotModeSelectionMetadata>(
          BotModeSelectionMetadata.$_createMessage);
  static BotModeSelectionMetadata? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<BotModeSelectionMetadata_BotUserSelectionMode> get mode =>
      $_getList(0);

  @$pb.TagNumber(2)
  $pb.PbList<$core.int> get overrideMode => $_getList(1);
}

class BotQuotaMetadata_BotFeatureQuotaMetadata extends $pb.GeneratedMessage {
  factory BotQuotaMetadata_BotFeatureQuotaMetadata({
    BotQuotaMetadata_BotFeatureQuotaMetadata_BotFeatureType? featureType,
    $core.int? remainingQuota,
    $fixnum.Int64? expirationTimestamp,
  }) {
    final result = BotQuotaMetadata_BotFeatureQuotaMetadata._();
    if (featureType != null) result.featureType = featureType;
    if (remainingQuota != null) result.remainingQuota = remainingQuota;
    if (expirationTimestamp != null)
      result.expirationTimestamp = expirationTimestamp;
    return result;
  }

  BotQuotaMetadata_BotFeatureQuotaMetadata._();

  factory BotQuotaMetadata_BotFeatureQuotaMetadata.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BotQuotaMetadata_BotFeatureQuotaMetadata()
        ..mergeFromBuffer(data, registry);
  factory BotQuotaMetadata_BotFeatureQuotaMetadata.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BotQuotaMetadata_BotFeatureQuotaMetadata()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'BotQuotaMetadata.BotFeatureQuotaMetadata',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufsAICommon'),
      createEmptyInstance:
          BotQuotaMetadata_BotFeatureQuotaMetadata.$_createMessage)
    ..aE<BotQuotaMetadata_BotFeatureQuotaMetadata_BotFeatureType>(
        1, _omitFieldNames ? '' : 'featureType',
        protoName: 'featureType',
        enumValues:
            BotQuotaMetadata_BotFeatureQuotaMetadata_BotFeatureType.values)
    ..aI(2, _omitFieldNames ? '' : 'remainingQuota',
        protoName: 'remainingQuota', fieldType: $pb.PbFieldType.OU3)
    ..a<$fixnum.Int64>(
        3, _omitFieldNames ? '' : 'expirationTimestamp', $pb.PbFieldType.OU6,
        protoName: 'expirationTimestamp', defaultOrMaker: $fixnum.Int64.ZERO)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BotQuotaMetadata_BotFeatureQuotaMetadata clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BotQuotaMetadata_BotFeatureQuotaMetadata copyWith(
          void Function(BotQuotaMetadata_BotFeatureQuotaMetadata) updates) =>
      super.copyWith((message) =>
              updates(message as BotQuotaMetadata_BotFeatureQuotaMetadata))
          as BotQuotaMetadata_BotFeatureQuotaMetadata;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use BotQuotaMetadata_BotFeatureQuotaMetadata() / BotQuotaMetadata_BotFeatureQuotaMetadata.new instead')
  static BotQuotaMetadata_BotFeatureQuotaMetadata create() =>
      BotQuotaMetadata_BotFeatureQuotaMetadata._();
  static $pb.GeneratedMessage $_createMessage() =>
      BotQuotaMetadata_BotFeatureQuotaMetadata._();
  @$core.override
  BotQuotaMetadata_BotFeatureQuotaMetadata createEmptyInstance() =>
      BotQuotaMetadata_BotFeatureQuotaMetadata._();
  @$core.pragma('dart2js:noInline')
  static BotQuotaMetadata_BotFeatureQuotaMetadata getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<
              BotQuotaMetadata_BotFeatureQuotaMetadata>(
          BotQuotaMetadata_BotFeatureQuotaMetadata.$_createMessage);
  static BotQuotaMetadata_BotFeatureQuotaMetadata? _defaultInstance;

  @$pb.TagNumber(1)
  BotQuotaMetadata_BotFeatureQuotaMetadata_BotFeatureType get featureType =>
      $_getN(0);
  @$pb.TagNumber(1)
  set featureType(
          BotQuotaMetadata_BotFeatureQuotaMetadata_BotFeatureType value) =>
      $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasFeatureType() => $_has(0);
  @$pb.TagNumber(1)
  void clearFeatureType() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get remainingQuota => $_getIZ(1);
  @$pb.TagNumber(2)
  set remainingQuota($core.int value) => $_setUnsignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasRemainingQuota() => $_has(1);
  @$pb.TagNumber(2)
  void clearRemainingQuota() => $_clearField(2);

  @$pb.TagNumber(3)
  $fixnum.Int64 get expirationTimestamp => $_getI64(2);
  @$pb.TagNumber(3)
  set expirationTimestamp($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(3)
  $core.bool hasExpirationTimestamp() => $_has(2);
  @$pb.TagNumber(3)
  void clearExpirationTimestamp() => $_clearField(3);
}

class BotQuotaMetadata extends $pb.GeneratedMessage {
  factory BotQuotaMetadata({
    $core.Iterable<BotQuotaMetadata_BotFeatureQuotaMetadata>?
        botFeatureQuotaMetadata,
  }) {
    final result = BotQuotaMetadata._();
    if (botFeatureQuotaMetadata != null)
      result.botFeatureQuotaMetadata.addAll(botFeatureQuotaMetadata);
    return result;
  }

  BotQuotaMetadata._();

  factory BotQuotaMetadata.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BotQuotaMetadata()..mergeFromBuffer(data, registry);
  factory BotQuotaMetadata.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BotQuotaMetadata()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'BotQuotaMetadata',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufsAICommon'),
      createEmptyInstance: BotQuotaMetadata.$_createMessage)
    ..pPM<BotQuotaMetadata_BotFeatureQuotaMetadata>(
        1, _omitFieldNames ? '' : 'botFeatureQuotaMetadata',
        protoName: 'botFeatureQuotaMetadata',
        subBuilder: BotQuotaMetadata_BotFeatureQuotaMetadata.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BotQuotaMetadata clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BotQuotaMetadata copyWith(void Function(BotQuotaMetadata) updates) =>
      super.copyWith((message) => updates(message as BotQuotaMetadata))
          as BotQuotaMetadata;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use BotQuotaMetadata() / BotQuotaMetadata.new instead')
  static BotQuotaMetadata create() => BotQuotaMetadata._();
  static $pb.GeneratedMessage $_createMessage() => BotQuotaMetadata._();
  @$core.override
  BotQuotaMetadata createEmptyInstance() => BotQuotaMetadata._();
  @$core.pragma('dart2js:noInline')
  static BotQuotaMetadata getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<BotQuotaMetadata>(
          BotQuotaMetadata.$_createMessage);
  static BotQuotaMetadata? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<BotQuotaMetadata_BotFeatureQuotaMetadata>
      get botFeatureQuotaMetadata => $_getList(0);
}

class BotImagineMetadata extends $pb.GeneratedMessage {
  factory BotImagineMetadata({
    BotImagineMetadata_ImagineType? imagineType,
    $core.String? shortPrompt,
  }) {
    final result = BotImagineMetadata._();
    if (imagineType != null) result.imagineType = imagineType;
    if (shortPrompt != null) result.shortPrompt = shortPrompt;
    return result;
  }

  BotImagineMetadata._();

  factory BotImagineMetadata.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BotImagineMetadata()..mergeFromBuffer(data, registry);
  factory BotImagineMetadata.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BotImagineMetadata()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'BotImagineMetadata',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufsAICommon'),
      createEmptyInstance: BotImagineMetadata.$_createMessage)
    ..aE<BotImagineMetadata_ImagineType>(
        1, _omitFieldNames ? '' : 'imagineType',
        protoName: 'imagineType',
        enumValues: BotImagineMetadata_ImagineType.values)
    ..aOS(2, _omitFieldNames ? '' : 'shortPrompt', protoName: 'shortPrompt')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BotImagineMetadata clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BotImagineMetadata copyWith(void Function(BotImagineMetadata) updates) =>
      super.copyWith((message) => updates(message as BotImagineMetadata))
          as BotImagineMetadata;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use BotImagineMetadata() / BotImagineMetadata.new instead')
  static BotImagineMetadata create() => BotImagineMetadata._();
  static $pb.GeneratedMessage $_createMessage() => BotImagineMetadata._();
  @$core.override
  BotImagineMetadata createEmptyInstance() => BotImagineMetadata._();
  @$core.pragma('dart2js:noInline')
  static BotImagineMetadata getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<BotImagineMetadata>(
          BotImagineMetadata.$_createMessage);
  static BotImagineMetadata? _defaultInstance;

  @$pb.TagNumber(1)
  BotImagineMetadata_ImagineType get imagineType => $_getN(0);
  @$pb.TagNumber(1)
  set imagineType(BotImagineMetadata_ImagineType value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasImagineType() => $_has(0);
  @$pb.TagNumber(1)
  void clearImagineType() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get shortPrompt => $_getSZ(1);
  @$pb.TagNumber(2)
  set shortPrompt($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasShortPrompt() => $_has(1);
  @$pb.TagNumber(2)
  void clearShortPrompt() => $_clearField(2);
}

class BotAgeCollectionMetadata extends $pb.GeneratedMessage {
  factory BotAgeCollectionMetadata({
    $core.bool? ageCollectionEligible,
    $core.bool? shouldTriggerAgeCollectionOnClient,
    BotAgeCollectionMetadata_AgeCollectionType? ageCollectionType,
  }) {
    final result = BotAgeCollectionMetadata._();
    if (ageCollectionEligible != null)
      result.ageCollectionEligible = ageCollectionEligible;
    if (shouldTriggerAgeCollectionOnClient != null)
      result.shouldTriggerAgeCollectionOnClient =
          shouldTriggerAgeCollectionOnClient;
    if (ageCollectionType != null) result.ageCollectionType = ageCollectionType;
    return result;
  }

  BotAgeCollectionMetadata._();

  factory BotAgeCollectionMetadata.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BotAgeCollectionMetadata()..mergeFromBuffer(data, registry);
  factory BotAgeCollectionMetadata.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BotAgeCollectionMetadata()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'BotAgeCollectionMetadata',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufsAICommon'),
      createEmptyInstance: BotAgeCollectionMetadata.$_createMessage)
    ..aOB(1, _omitFieldNames ? '' : 'ageCollectionEligible',
        protoName: 'ageCollectionEligible')
    ..aOB(2, _omitFieldNames ? '' : 'shouldTriggerAgeCollectionOnClient',
        protoName: 'shouldTriggerAgeCollectionOnClient')
    ..aE<BotAgeCollectionMetadata_AgeCollectionType>(
        3, _omitFieldNames ? '' : 'ageCollectionType',
        protoName: 'ageCollectionType',
        enumValues: BotAgeCollectionMetadata_AgeCollectionType.values)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BotAgeCollectionMetadata clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BotAgeCollectionMetadata copyWith(
          void Function(BotAgeCollectionMetadata) updates) =>
      super.copyWith((message) => updates(message as BotAgeCollectionMetadata))
          as BotAgeCollectionMetadata;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use BotAgeCollectionMetadata() / BotAgeCollectionMetadata.new instead')
  static BotAgeCollectionMetadata create() => BotAgeCollectionMetadata._();
  static $pb.GeneratedMessage $_createMessage() => BotAgeCollectionMetadata._();
  @$core.override
  BotAgeCollectionMetadata createEmptyInstance() =>
      BotAgeCollectionMetadata._();
  @$core.pragma('dart2js:noInline')
  static BotAgeCollectionMetadata getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<BotAgeCollectionMetadata>(
          BotAgeCollectionMetadata.$_createMessage);
  static BotAgeCollectionMetadata? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get ageCollectionEligible => $_getBF(0);
  @$pb.TagNumber(1)
  set ageCollectionEligible($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasAgeCollectionEligible() => $_has(0);
  @$pb.TagNumber(1)
  void clearAgeCollectionEligible() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.bool get shouldTriggerAgeCollectionOnClient => $_getBF(1);
  @$pb.TagNumber(2)
  set shouldTriggerAgeCollectionOnClient($core.bool value) =>
      $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasShouldTriggerAgeCollectionOnClient() => $_has(1);
  @$pb.TagNumber(2)
  void clearShouldTriggerAgeCollectionOnClient() => $_clearField(2);

  @$pb.TagNumber(3)
  BotAgeCollectionMetadata_AgeCollectionType get ageCollectionType => $_getN(2);
  @$pb.TagNumber(3)
  set ageCollectionType(BotAgeCollectionMetadata_AgeCollectionType value) =>
      $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasAgeCollectionType() => $_has(2);
  @$pb.TagNumber(3)
  void clearAgeCollectionType() => $_clearField(3);
}

class BotSourcesMetadata_BotSourceItem extends $pb.GeneratedMessage {
  factory BotSourcesMetadata_BotSourceItem({
    BotSourcesMetadata_BotSourceItem_SourceProvider? provider,
    $core.String? thumbnailCDNURL,
    $core.String? sourceProviderURL,
    $core.String? sourceQuery,
    $core.String? faviconCDNURL,
    $core.int? citationNumber,
    $core.String? sourceTitle,
  }) {
    final result = BotSourcesMetadata_BotSourceItem._();
    if (provider != null) result.provider = provider;
    if (thumbnailCDNURL != null) result.thumbnailCDNURL = thumbnailCDNURL;
    if (sourceProviderURL != null) result.sourceProviderURL = sourceProviderURL;
    if (sourceQuery != null) result.sourceQuery = sourceQuery;
    if (faviconCDNURL != null) result.faviconCDNURL = faviconCDNURL;
    if (citationNumber != null) result.citationNumber = citationNumber;
    if (sourceTitle != null) result.sourceTitle = sourceTitle;
    return result;
  }

  BotSourcesMetadata_BotSourceItem._();

  factory BotSourcesMetadata_BotSourceItem.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BotSourcesMetadata_BotSourceItem()..mergeFromBuffer(data, registry);
  factory BotSourcesMetadata_BotSourceItem.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BotSourcesMetadata_BotSourceItem()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'BotSourcesMetadata.BotSourceItem',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufsAICommon'),
      createEmptyInstance: BotSourcesMetadata_BotSourceItem.$_createMessage)
    ..aE<BotSourcesMetadata_BotSourceItem_SourceProvider>(
        1, _omitFieldNames ? '' : 'provider',
        enumValues: BotSourcesMetadata_BotSourceItem_SourceProvider.values)
    ..aOS(2, _omitFieldNames ? '' : 'thumbnailCDNURL',
        protoName: 'thumbnailCDNURL')
    ..aOS(3, _omitFieldNames ? '' : 'sourceProviderURL',
        protoName: 'sourceProviderURL')
    ..aOS(4, _omitFieldNames ? '' : 'sourceQuery', protoName: 'sourceQuery')
    ..aOS(5, _omitFieldNames ? '' : 'faviconCDNURL', protoName: 'faviconCDNURL')
    ..aI(6, _omitFieldNames ? '' : 'citationNumber',
        protoName: 'citationNumber', fieldType: $pb.PbFieldType.OU3)
    ..aOS(7, _omitFieldNames ? '' : 'sourceTitle', protoName: 'sourceTitle')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BotSourcesMetadata_BotSourceItem clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BotSourcesMetadata_BotSourceItem copyWith(
          void Function(BotSourcesMetadata_BotSourceItem) updates) =>
      super.copyWith(
              (message) => updates(message as BotSourcesMetadata_BotSourceItem))
          as BotSourcesMetadata_BotSourceItem;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use BotSourcesMetadata_BotSourceItem() / BotSourcesMetadata_BotSourceItem.new instead')
  static BotSourcesMetadata_BotSourceItem create() =>
      BotSourcesMetadata_BotSourceItem._();
  static $pb.GeneratedMessage $_createMessage() =>
      BotSourcesMetadata_BotSourceItem._();
  @$core.override
  BotSourcesMetadata_BotSourceItem createEmptyInstance() =>
      BotSourcesMetadata_BotSourceItem._();
  @$core.pragma('dart2js:noInline')
  static BotSourcesMetadata_BotSourceItem getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<BotSourcesMetadata_BotSourceItem>(
          BotSourcesMetadata_BotSourceItem.$_createMessage);
  static BotSourcesMetadata_BotSourceItem? _defaultInstance;

  @$pb.TagNumber(1)
  BotSourcesMetadata_BotSourceItem_SourceProvider get provider => $_getN(0);
  @$pb.TagNumber(1)
  set provider(BotSourcesMetadata_BotSourceItem_SourceProvider value) =>
      $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasProvider() => $_has(0);
  @$pb.TagNumber(1)
  void clearProvider() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get thumbnailCDNURL => $_getSZ(1);
  @$pb.TagNumber(2)
  set thumbnailCDNURL($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasThumbnailCDNURL() => $_has(1);
  @$pb.TagNumber(2)
  void clearThumbnailCDNURL() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get sourceProviderURL => $_getSZ(2);
  @$pb.TagNumber(3)
  set sourceProviderURL($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasSourceProviderURL() => $_has(2);
  @$pb.TagNumber(3)
  void clearSourceProviderURL() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get sourceQuery => $_getSZ(3);
  @$pb.TagNumber(4)
  set sourceQuery($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasSourceQuery() => $_has(3);
  @$pb.TagNumber(4)
  void clearSourceQuery() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get faviconCDNURL => $_getSZ(4);
  @$pb.TagNumber(5)
  set faviconCDNURL($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasFaviconCDNURL() => $_has(4);
  @$pb.TagNumber(5)
  void clearFaviconCDNURL() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.int get citationNumber => $_getIZ(5);
  @$pb.TagNumber(6)
  set citationNumber($core.int value) => $_setUnsignedInt32(5, value);
  @$pb.TagNumber(6)
  $core.bool hasCitationNumber() => $_has(5);
  @$pb.TagNumber(6)
  void clearCitationNumber() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.String get sourceTitle => $_getSZ(6);
  @$pb.TagNumber(7)
  set sourceTitle($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasSourceTitle() => $_has(6);
  @$pb.TagNumber(7)
  void clearSourceTitle() => $_clearField(7);
}

class BotSourcesMetadata extends $pb.GeneratedMessage {
  factory BotSourcesMetadata({
    $core.Iterable<BotSourcesMetadata_BotSourceItem>? sources,
  }) {
    final result = BotSourcesMetadata._();
    if (sources != null) result.sources.addAll(sources);
    return result;
  }

  BotSourcesMetadata._();

  factory BotSourcesMetadata.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BotSourcesMetadata()..mergeFromBuffer(data, registry);
  factory BotSourcesMetadata.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BotSourcesMetadata()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'BotSourcesMetadata',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufsAICommon'),
      createEmptyInstance: BotSourcesMetadata.$_createMessage)
    ..pPM<BotSourcesMetadata_BotSourceItem>(1, _omitFieldNames ? '' : 'sources',
        subBuilder: BotSourcesMetadata_BotSourceItem.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BotSourcesMetadata clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BotSourcesMetadata copyWith(void Function(BotSourcesMetadata) updates) =>
      super.copyWith((message) => updates(message as BotSourcesMetadata))
          as BotSourcesMetadata;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use BotSourcesMetadata() / BotSourcesMetadata.new instead')
  static BotSourcesMetadata create() => BotSourcesMetadata._();
  static $pb.GeneratedMessage $_createMessage() => BotSourcesMetadata._();
  @$core.override
  BotSourcesMetadata createEmptyInstance() => BotSourcesMetadata._();
  @$core.pragma('dart2js:noInline')
  static BotSourcesMetadata getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<BotSourcesMetadata>(
          BotSourcesMetadata.$_createMessage);
  static BotSourcesMetadata? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<BotSourcesMetadata_BotSourceItem> get sources => $_getList(0);
}

class BotMessageOrigin extends $pb.GeneratedMessage {
  factory BotMessageOrigin({
    BotMessageOrigin_BotMessageOriginType? type,
    $core.String? proactiveMessageCampaignID,
  }) {
    final result = BotMessageOrigin._();
    if (type != null) result.type = type;
    if (proactiveMessageCampaignID != null)
      result.proactiveMessageCampaignID = proactiveMessageCampaignID;
    return result;
  }

  BotMessageOrigin._();

  factory BotMessageOrigin.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BotMessageOrigin()..mergeFromBuffer(data, registry);
  factory BotMessageOrigin.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BotMessageOrigin()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'BotMessageOrigin',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufsAICommon'),
      createEmptyInstance: BotMessageOrigin.$_createMessage)
    ..aE<BotMessageOrigin_BotMessageOriginType>(
        1, _omitFieldNames ? '' : 'type',
        enumValues: BotMessageOrigin_BotMessageOriginType.values)
    ..aOS(2, _omitFieldNames ? '' : 'proactiveMessageCampaignID',
        protoName: 'proactiveMessageCampaignID')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BotMessageOrigin clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BotMessageOrigin copyWith(void Function(BotMessageOrigin) updates) =>
      super.copyWith((message) => updates(message as BotMessageOrigin))
          as BotMessageOrigin;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use BotMessageOrigin() / BotMessageOrigin.new instead')
  static BotMessageOrigin create() => BotMessageOrigin._();
  static $pb.GeneratedMessage $_createMessage() => BotMessageOrigin._();
  @$core.override
  BotMessageOrigin createEmptyInstance() => BotMessageOrigin._();
  @$core.pragma('dart2js:noInline')
  static BotMessageOrigin getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<BotMessageOrigin>(
          BotMessageOrigin.$_createMessage);
  static BotMessageOrigin? _defaultInstance;

  @$pb.TagNumber(1)
  BotMessageOrigin_BotMessageOriginType get type => $_getN(0);
  @$pb.TagNumber(1)
  set type(BotMessageOrigin_BotMessageOriginType value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasType() => $_has(0);
  @$pb.TagNumber(1)
  void clearType() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get proactiveMessageCampaignID => $_getSZ(1);
  @$pb.TagNumber(2)
  set proactiveMessageCampaignID($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasProactiveMessageCampaignID() => $_has(1);
  @$pb.TagNumber(2)
  void clearProactiveMessageCampaignID() => $_clearField(2);
}

class AIThreadInfo_AIThreadClientInfo extends $pb.GeneratedMessage {
  factory AIThreadInfo_AIThreadClientInfo({
    AIThreadInfo_AIThreadClientInfo_AIThreadType? type,
    $core.String? sourceChatJID,
  }) {
    final result = AIThreadInfo_AIThreadClientInfo._();
    if (type != null) result.type = type;
    if (sourceChatJID != null) result.sourceChatJID = sourceChatJID;
    return result;
  }

  AIThreadInfo_AIThreadClientInfo._();

  factory AIThreadInfo_AIThreadClientInfo.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AIThreadInfo_AIThreadClientInfo()..mergeFromBuffer(data, registry);
  factory AIThreadInfo_AIThreadClientInfo.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AIThreadInfo_AIThreadClientInfo()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'AIThreadInfo.AIThreadClientInfo',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufsAICommon'),
      createEmptyInstance: AIThreadInfo_AIThreadClientInfo.$_createMessage)
    ..aE<AIThreadInfo_AIThreadClientInfo_AIThreadType>(
        1, _omitFieldNames ? '' : 'type',
        enumValues: AIThreadInfo_AIThreadClientInfo_AIThreadType.values)
    ..aOS(2, _omitFieldNames ? '' : 'sourceChatJID', protoName: 'sourceChatJID')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AIThreadInfo_AIThreadClientInfo clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AIThreadInfo_AIThreadClientInfo copyWith(
          void Function(AIThreadInfo_AIThreadClientInfo) updates) =>
      super.copyWith(
              (message) => updates(message as AIThreadInfo_AIThreadClientInfo))
          as AIThreadInfo_AIThreadClientInfo;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use AIThreadInfo_AIThreadClientInfo() / AIThreadInfo_AIThreadClientInfo.new instead')
  static AIThreadInfo_AIThreadClientInfo create() =>
      AIThreadInfo_AIThreadClientInfo._();
  static $pb.GeneratedMessage $_createMessage() =>
      AIThreadInfo_AIThreadClientInfo._();
  @$core.override
  AIThreadInfo_AIThreadClientInfo createEmptyInstance() =>
      AIThreadInfo_AIThreadClientInfo._();
  @$core.pragma('dart2js:noInline')
  static AIThreadInfo_AIThreadClientInfo getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<AIThreadInfo_AIThreadClientInfo>(
          AIThreadInfo_AIThreadClientInfo.$_createMessage);
  static AIThreadInfo_AIThreadClientInfo? _defaultInstance;

  @$pb.TagNumber(1)
  AIThreadInfo_AIThreadClientInfo_AIThreadType get type => $_getN(0);
  @$pb.TagNumber(1)
  set type(AIThreadInfo_AIThreadClientInfo_AIThreadType value) =>
      $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasType() => $_has(0);
  @$pb.TagNumber(1)
  void clearType() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get sourceChatJID => $_getSZ(1);
  @$pb.TagNumber(2)
  set sourceChatJID($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasSourceChatJID() => $_has(1);
  @$pb.TagNumber(2)
  void clearSourceChatJID() => $_clearField(2);
}

class AIThreadInfo_AIThreadServerInfo extends $pb.GeneratedMessage {
  factory AIThreadInfo_AIThreadServerInfo({
    $core.String? title,
  }) {
    final result = AIThreadInfo_AIThreadServerInfo._();
    if (title != null) result.title = title;
    return result;
  }

  AIThreadInfo_AIThreadServerInfo._();

  factory AIThreadInfo_AIThreadServerInfo.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AIThreadInfo_AIThreadServerInfo()..mergeFromBuffer(data, registry);
  factory AIThreadInfo_AIThreadServerInfo.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AIThreadInfo_AIThreadServerInfo()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'AIThreadInfo.AIThreadServerInfo',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufsAICommon'),
      createEmptyInstance: AIThreadInfo_AIThreadServerInfo.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'title')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AIThreadInfo_AIThreadServerInfo clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AIThreadInfo_AIThreadServerInfo copyWith(
          void Function(AIThreadInfo_AIThreadServerInfo) updates) =>
      super.copyWith(
              (message) => updates(message as AIThreadInfo_AIThreadServerInfo))
          as AIThreadInfo_AIThreadServerInfo;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use AIThreadInfo_AIThreadServerInfo() / AIThreadInfo_AIThreadServerInfo.new instead')
  static AIThreadInfo_AIThreadServerInfo create() =>
      AIThreadInfo_AIThreadServerInfo._();
  static $pb.GeneratedMessage $_createMessage() =>
      AIThreadInfo_AIThreadServerInfo._();
  @$core.override
  AIThreadInfo_AIThreadServerInfo createEmptyInstance() =>
      AIThreadInfo_AIThreadServerInfo._();
  @$core.pragma('dart2js:noInline')
  static AIThreadInfo_AIThreadServerInfo getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<AIThreadInfo_AIThreadServerInfo>(
          AIThreadInfo_AIThreadServerInfo.$_createMessage);
  static AIThreadInfo_AIThreadServerInfo? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get title => $_getSZ(0);
  @$pb.TagNumber(1)
  set title($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasTitle() => $_has(0);
  @$pb.TagNumber(1)
  void clearTitle() => $_clearField(1);
}

class AIThreadInfo extends $pb.GeneratedMessage {
  factory AIThreadInfo({
    AIThreadInfo_AIThreadServerInfo? serverInfo,
    AIThreadInfo_AIThreadClientInfo? clientInfo,
  }) {
    final result = AIThreadInfo._();
    if (serverInfo != null) result.serverInfo = serverInfo;
    if (clientInfo != null) result.clientInfo = clientInfo;
    return result;
  }

  AIThreadInfo._();

  factory AIThreadInfo.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AIThreadInfo()..mergeFromBuffer(data, registry);
  factory AIThreadInfo.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AIThreadInfo()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'AIThreadInfo',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufsAICommon'),
      createEmptyInstance: AIThreadInfo.$_createMessage)
    ..aOM<AIThreadInfo_AIThreadServerInfo>(
        1, _omitFieldNames ? '' : 'serverInfo',
        protoName: 'serverInfo',
        subBuilder: AIThreadInfo_AIThreadServerInfo.$_createMessage)
    ..aOM<AIThreadInfo_AIThreadClientInfo>(
        2, _omitFieldNames ? '' : 'clientInfo',
        protoName: 'clientInfo',
        subBuilder: AIThreadInfo_AIThreadClientInfo.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AIThreadInfo clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AIThreadInfo copyWith(void Function(AIThreadInfo) updates) =>
      super.copyWith((message) => updates(message as AIThreadInfo))
          as AIThreadInfo;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use AIThreadInfo() / AIThreadInfo.new instead')
  static AIThreadInfo create() => AIThreadInfo._();
  static $pb.GeneratedMessage $_createMessage() => AIThreadInfo._();
  @$core.override
  AIThreadInfo createEmptyInstance() => AIThreadInfo._();
  @$core.pragma('dart2js:noInline')
  static AIThreadInfo getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<AIThreadInfo>(
          AIThreadInfo.$_createMessage);
  static AIThreadInfo? _defaultInstance;

  @$pb.TagNumber(1)
  AIThreadInfo_AIThreadServerInfo get serverInfo => $_getN(0);
  @$pb.TagNumber(1)
  set serverInfo(AIThreadInfo_AIThreadServerInfo value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasServerInfo() => $_has(0);
  @$pb.TagNumber(1)
  void clearServerInfo() => $_clearField(1);
  @$pb.TagNumber(1)
  AIThreadInfo_AIThreadServerInfo ensureServerInfo() => $_ensure(0);

  @$pb.TagNumber(2)
  AIThreadInfo_AIThreadClientInfo get clientInfo => $_getN(1);
  @$pb.TagNumber(2)
  set clientInfo(AIThreadInfo_AIThreadClientInfo value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasClientInfo() => $_has(1);
  @$pb.TagNumber(2)
  void clearClientInfo() => $_clearField(2);
  @$pb.TagNumber(2)
  AIThreadInfo_AIThreadClientInfo ensureClientInfo() => $_ensure(1);
}

class BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData_SideBySideSurveyAbandonEventData
    extends $pb.GeneratedMessage {
  factory BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData_SideBySideSurveyAbandonEventData({
    $core.String? abandonDwellTimeMSString,
  }) {
    final result =
        BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData_SideBySideSurveyAbandonEventData
            ._();
    if (abandonDwellTimeMSString != null)
      result.abandonDwellTimeMSString = abandonDwellTimeMSString;
    return result;
  }

  BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData_SideBySideSurveyAbandonEventData._();

  factory BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData_SideBySideSurveyAbandonEventData.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData_SideBySideSurveyAbandonEventData()
        ..mergeFromBuffer(data, registry);
  factory BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData_SideBySideSurveyAbandonEventData.fromJson(
          $core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData_SideBySideSurveyAbandonEventData()
        ..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames
          ? ''
          : 'BotFeedbackMessage.SideBySideSurveyMetadata.SidebySideSurveyMetaAiAnalyticsData.SideBySideSurveyAbandonEventData',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufsAICommon'),
      createEmptyInstance:
          BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData_SideBySideSurveyAbandonEventData
              .$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'abandonDwellTimeMSString',
        protoName: 'abandonDwellTimeMSString')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData_SideBySideSurveyAbandonEventData
      clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData_SideBySideSurveyAbandonEventData copyWith(
          void Function(
                  BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData_SideBySideSurveyAbandonEventData)
              updates) =>
      super.copyWith((message) => updates(message
              as BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData_SideBySideSurveyAbandonEventData))
          as BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData_SideBySideSurveyAbandonEventData;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData_SideBySideSurveyAbandonEventData() / BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData_SideBySideSurveyAbandonEventData.new instead')
  static BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData_SideBySideSurveyAbandonEventData
      create() =>
          BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData_SideBySideSurveyAbandonEventData
              ._();
  static $pb.GeneratedMessage $_createMessage() =>
      BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData_SideBySideSurveyAbandonEventData
          ._();
  @$core.override
  BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData_SideBySideSurveyAbandonEventData
      createEmptyInstance() =>
          BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData_SideBySideSurveyAbandonEventData
              ._();
  @$core.pragma('dart2js:noInline')
  static BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData_SideBySideSurveyAbandonEventData
      getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<
              BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData_SideBySideSurveyAbandonEventData>(
          BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData_SideBySideSurveyAbandonEventData
              .$_createMessage);
  static BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData_SideBySideSurveyAbandonEventData?
      _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get abandonDwellTimeMSString => $_getSZ(0);
  @$pb.TagNumber(1)
  set abandonDwellTimeMSString($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasAbandonDwellTimeMSString() => $_has(0);
  @$pb.TagNumber(1)
  void clearAbandonDwellTimeMSString() => $_clearField(1);
}

class BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData_SideBySideSurveyResponseEventData
    extends $pb.GeneratedMessage {
  factory BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData_SideBySideSurveyResponseEventData({
    $core.String? responseDwellTimeMSString,
    $core.String? selectedResponseID,
  }) {
    final result =
        BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData_SideBySideSurveyResponseEventData
            ._();
    if (responseDwellTimeMSString != null)
      result.responseDwellTimeMSString = responseDwellTimeMSString;
    if (selectedResponseID != null)
      result.selectedResponseID = selectedResponseID;
    return result;
  }

  BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData_SideBySideSurveyResponseEventData._();

  factory BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData_SideBySideSurveyResponseEventData.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData_SideBySideSurveyResponseEventData()
        ..mergeFromBuffer(data, registry);
  factory BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData_SideBySideSurveyResponseEventData.fromJson(
          $core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData_SideBySideSurveyResponseEventData()
        ..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames
          ? ''
          : 'BotFeedbackMessage.SideBySideSurveyMetadata.SidebySideSurveyMetaAiAnalyticsData.SideBySideSurveyResponseEventData',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufsAICommon'),
      createEmptyInstance:
          BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData_SideBySideSurveyResponseEventData
              .$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'responseDwellTimeMSString',
        protoName: 'responseDwellTimeMSString')
    ..aOS(2, _omitFieldNames ? '' : 'selectedResponseID',
        protoName: 'selectedResponseID')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData_SideBySideSurveyResponseEventData
      clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData_SideBySideSurveyResponseEventData copyWith(
          void Function(
                  BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData_SideBySideSurveyResponseEventData)
              updates) =>
      super.copyWith((message) => updates(message
              as BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData_SideBySideSurveyResponseEventData))
          as BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData_SideBySideSurveyResponseEventData;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData_SideBySideSurveyResponseEventData() / BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData_SideBySideSurveyResponseEventData.new instead')
  static BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData_SideBySideSurveyResponseEventData
      create() =>
          BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData_SideBySideSurveyResponseEventData
              ._();
  static $pb.GeneratedMessage $_createMessage() =>
      BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData_SideBySideSurveyResponseEventData
          ._();
  @$core.override
  BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData_SideBySideSurveyResponseEventData
      createEmptyInstance() =>
          BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData_SideBySideSurveyResponseEventData
              ._();
  @$core.pragma('dart2js:noInline')
  static BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData_SideBySideSurveyResponseEventData
      getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<
              BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData_SideBySideSurveyResponseEventData>(
          BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData_SideBySideSurveyResponseEventData
              .$_createMessage);
  static BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData_SideBySideSurveyResponseEventData?
      _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get responseDwellTimeMSString => $_getSZ(0);
  @$pb.TagNumber(1)
  set responseDwellTimeMSString($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasResponseDwellTimeMSString() => $_has(0);
  @$pb.TagNumber(1)
  void clearResponseDwellTimeMSString() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get selectedResponseID => $_getSZ(1);
  @$pb.TagNumber(2)
  set selectedResponseID($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasSelectedResponseID() => $_has(1);
  @$pb.TagNumber(2)
  void clearSelectedResponseID() => $_clearField(2);
}

class BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData_SideBySideSurveyCardImpressionEventData
    extends $pb.GeneratedMessage {
  factory BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData_SideBySideSurveyCardImpressionEventData() =>
      BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData_SideBySideSurveyCardImpressionEventData
          ._();

  BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData_SideBySideSurveyCardImpressionEventData._();

  factory BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData_SideBySideSurveyCardImpressionEventData.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData_SideBySideSurveyCardImpressionEventData()
        ..mergeFromBuffer(data, registry);
  factory BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData_SideBySideSurveyCardImpressionEventData.fromJson(
          $core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData_SideBySideSurveyCardImpressionEventData()
        ..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames
          ? ''
          : 'BotFeedbackMessage.SideBySideSurveyMetadata.SidebySideSurveyMetaAiAnalyticsData.SideBySideSurveyCardImpressionEventData',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufsAICommon'),
      createEmptyInstance:
          BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData_SideBySideSurveyCardImpressionEventData
              .$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData_SideBySideSurveyCardImpressionEventData
      clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData_SideBySideSurveyCardImpressionEventData copyWith(
          void Function(
                  BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData_SideBySideSurveyCardImpressionEventData)
              updates) =>
      super.copyWith((message) => updates(message
              as BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData_SideBySideSurveyCardImpressionEventData))
          as BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData_SideBySideSurveyCardImpressionEventData;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData_SideBySideSurveyCardImpressionEventData() / BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData_SideBySideSurveyCardImpressionEventData.new instead')
  static BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData_SideBySideSurveyCardImpressionEventData
      create() =>
          BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData_SideBySideSurveyCardImpressionEventData
              ._();
  static $pb.GeneratedMessage $_createMessage() =>
      BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData_SideBySideSurveyCardImpressionEventData
          ._();
  @$core.override
  BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData_SideBySideSurveyCardImpressionEventData
      createEmptyInstance() =>
          BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData_SideBySideSurveyCardImpressionEventData
              ._();
  @$core.pragma('dart2js:noInline')
  static BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData_SideBySideSurveyCardImpressionEventData
      getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<
              BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData_SideBySideSurveyCardImpressionEventData>(
          BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData_SideBySideSurveyCardImpressionEventData
              .$_createMessage);
  static BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData_SideBySideSurveyCardImpressionEventData?
      _defaultInstance;
}

class BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData_SideBySideSurveyCTAClickEventData
    extends $pb.GeneratedMessage {
  factory BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData_SideBySideSurveyCTAClickEventData({
    $core.bool? isSurveyExpired,
    $core.String? clickDwellTimeMSString,
  }) {
    final result =
        BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData_SideBySideSurveyCTAClickEventData
            ._();
    if (isSurveyExpired != null) result.isSurveyExpired = isSurveyExpired;
    if (clickDwellTimeMSString != null)
      result.clickDwellTimeMSString = clickDwellTimeMSString;
    return result;
  }

  BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData_SideBySideSurveyCTAClickEventData._();

  factory BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData_SideBySideSurveyCTAClickEventData.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData_SideBySideSurveyCTAClickEventData()
        ..mergeFromBuffer(data, registry);
  factory BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData_SideBySideSurveyCTAClickEventData.fromJson(
          $core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData_SideBySideSurveyCTAClickEventData()
        ..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames
          ? ''
          : 'BotFeedbackMessage.SideBySideSurveyMetadata.SidebySideSurveyMetaAiAnalyticsData.SideBySideSurveyCTAClickEventData',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufsAICommon'),
      createEmptyInstance:
          BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData_SideBySideSurveyCTAClickEventData
              .$_createMessage)
    ..aOB(1, _omitFieldNames ? '' : 'isSurveyExpired',
        protoName: 'isSurveyExpired')
    ..aOS(2, _omitFieldNames ? '' : 'clickDwellTimeMSString',
        protoName: 'clickDwellTimeMSString')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData_SideBySideSurveyCTAClickEventData
      clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData_SideBySideSurveyCTAClickEventData copyWith(
          void Function(
                  BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData_SideBySideSurveyCTAClickEventData)
              updates) =>
      super.copyWith((message) => updates(message
              as BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData_SideBySideSurveyCTAClickEventData))
          as BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData_SideBySideSurveyCTAClickEventData;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData_SideBySideSurveyCTAClickEventData() / BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData_SideBySideSurveyCTAClickEventData.new instead')
  static BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData_SideBySideSurveyCTAClickEventData
      create() =>
          BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData_SideBySideSurveyCTAClickEventData
              ._();
  static $pb.GeneratedMessage $_createMessage() =>
      BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData_SideBySideSurveyCTAClickEventData
          ._();
  @$core.override
  BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData_SideBySideSurveyCTAClickEventData
      createEmptyInstance() =>
          BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData_SideBySideSurveyCTAClickEventData
              ._();
  @$core.pragma('dart2js:noInline')
  static BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData_SideBySideSurveyCTAClickEventData
      getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<
              BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData_SideBySideSurveyCTAClickEventData>(
          BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData_SideBySideSurveyCTAClickEventData
              .$_createMessage);
  static BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData_SideBySideSurveyCTAClickEventData?
      _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get isSurveyExpired => $_getBF(0);
  @$pb.TagNumber(1)
  set isSurveyExpired($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasIsSurveyExpired() => $_has(0);
  @$pb.TagNumber(1)
  void clearIsSurveyExpired() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get clickDwellTimeMSString => $_getSZ(1);
  @$pb.TagNumber(2)
  set clickDwellTimeMSString($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasClickDwellTimeMSString() => $_has(1);
  @$pb.TagNumber(2)
  void clearClickDwellTimeMSString() => $_clearField(2);
}

class BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData_SideBySideSurveyCTAImpressionEventData
    extends $pb.GeneratedMessage {
  factory BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData_SideBySideSurveyCTAImpressionEventData({
    $core.bool? isSurveyExpired,
  }) {
    final result =
        BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData_SideBySideSurveyCTAImpressionEventData
            ._();
    if (isSurveyExpired != null) result.isSurveyExpired = isSurveyExpired;
    return result;
  }

  BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData_SideBySideSurveyCTAImpressionEventData._();

  factory BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData_SideBySideSurveyCTAImpressionEventData.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData_SideBySideSurveyCTAImpressionEventData()
        ..mergeFromBuffer(data, registry);
  factory BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData_SideBySideSurveyCTAImpressionEventData.fromJson(
          $core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData_SideBySideSurveyCTAImpressionEventData()
        ..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames
          ? ''
          : 'BotFeedbackMessage.SideBySideSurveyMetadata.SidebySideSurveyMetaAiAnalyticsData.SideBySideSurveyCTAImpressionEventData',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufsAICommon'),
      createEmptyInstance:
          BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData_SideBySideSurveyCTAImpressionEventData
              .$_createMessage)
    ..aOB(1, _omitFieldNames ? '' : 'isSurveyExpired',
        protoName: 'isSurveyExpired')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData_SideBySideSurveyCTAImpressionEventData
      clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData_SideBySideSurveyCTAImpressionEventData copyWith(
          void Function(
                  BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData_SideBySideSurveyCTAImpressionEventData)
              updates) =>
      super.copyWith((message) => updates(message
              as BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData_SideBySideSurveyCTAImpressionEventData))
          as BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData_SideBySideSurveyCTAImpressionEventData;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData_SideBySideSurveyCTAImpressionEventData() / BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData_SideBySideSurveyCTAImpressionEventData.new instead')
  static BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData_SideBySideSurveyCTAImpressionEventData
      create() =>
          BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData_SideBySideSurveyCTAImpressionEventData
              ._();
  static $pb.GeneratedMessage $_createMessage() =>
      BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData_SideBySideSurveyCTAImpressionEventData
          ._();
  @$core.override
  BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData_SideBySideSurveyCTAImpressionEventData
      createEmptyInstance() =>
          BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData_SideBySideSurveyCTAImpressionEventData
              ._();
  @$core.pragma('dart2js:noInline')
  static BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData_SideBySideSurveyCTAImpressionEventData
      getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<
              BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData_SideBySideSurveyCTAImpressionEventData>(
          BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData_SideBySideSurveyCTAImpressionEventData
              .$_createMessage);
  static BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData_SideBySideSurveyCTAImpressionEventData?
      _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get isSurveyExpired => $_getBF(0);
  @$pb.TagNumber(1)
  set isSurveyExpired($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasIsSurveyExpired() => $_has(0);
  @$pb.TagNumber(1)
  void clearIsSurveyExpired() => $_clearField(1);
}

class BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData
    extends $pb.GeneratedMessage {
  factory BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData({
    $core.int? surveyID,
    $core.String? primaryResponseID,
    $core.String? testArmName,
    $core.String? timestampMSString,
    BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData_SideBySideSurveyCTAImpressionEventData?
        ctaImpressionEvent,
    BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData_SideBySideSurveyCTAClickEventData?
        ctaClickEvent,
    BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData_SideBySideSurveyCardImpressionEventData?
        cardImpressionEvent,
    BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData_SideBySideSurveyResponseEventData?
        responseEvent,
    BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData_SideBySideSurveyAbandonEventData?
        abandonEvent,
  }) {
    final result =
        BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData
            ._();
    if (surveyID != null) result.surveyID = surveyID;
    if (primaryResponseID != null) result.primaryResponseID = primaryResponseID;
    if (testArmName != null) result.testArmName = testArmName;
    if (timestampMSString != null) result.timestampMSString = timestampMSString;
    if (ctaImpressionEvent != null)
      result.ctaImpressionEvent = ctaImpressionEvent;
    if (ctaClickEvent != null) result.ctaClickEvent = ctaClickEvent;
    if (cardImpressionEvent != null)
      result.cardImpressionEvent = cardImpressionEvent;
    if (responseEvent != null) result.responseEvent = responseEvent;
    if (abandonEvent != null) result.abandonEvent = abandonEvent;
    return result;
  }

  BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData._();

  factory BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData()
        ..mergeFromBuffer(data, registry);
  factory BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData.fromJson(
          $core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData()
        ..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames
          ? ''
          : 'BotFeedbackMessage.SideBySideSurveyMetadata.SidebySideSurveyMetaAiAnalyticsData',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufsAICommon'),
      createEmptyInstance:
          BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData
              .$_createMessage)
    ..aI(1, _omitFieldNames ? '' : 'surveyID',
        protoName: 'surveyID', fieldType: $pb.PbFieldType.OU3)
    ..aOS(2, _omitFieldNames ? '' : 'primaryResponseID',
        protoName: 'primaryResponseID')
    ..aOS(3, _omitFieldNames ? '' : 'testArmName', protoName: 'testArmName')
    ..aOS(4, _omitFieldNames ? '' : 'timestampMSString',
        protoName: 'timestampMSString')
    ..aOM<BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData_SideBySideSurveyCTAImpressionEventData>(
        5, _omitFieldNames ? '' : 'ctaImpressionEvent',
        protoName: 'ctaImpressionEvent',
        subBuilder:
            BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData_SideBySideSurveyCTAImpressionEventData
                .$_createMessage)
    ..aOM<BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData_SideBySideSurveyCTAClickEventData>(
        6, _omitFieldNames ? '' : 'ctaClickEvent',
        protoName: 'ctaClickEvent',
        subBuilder:
            BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData_SideBySideSurveyCTAClickEventData
                .$_createMessage)
    ..aOM<BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData_SideBySideSurveyCardImpressionEventData>(
        7, _omitFieldNames ? '' : 'cardImpressionEvent',
        protoName: 'cardImpressionEvent',
        subBuilder:
            BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData_SideBySideSurveyCardImpressionEventData
                .$_createMessage)
    ..aOM<BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData_SideBySideSurveyResponseEventData>(
        8, _omitFieldNames ? '' : 'responseEvent',
        protoName: 'responseEvent',
        subBuilder:
            BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData_SideBySideSurveyResponseEventData
                .$_createMessage)
    ..aOM<BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData_SideBySideSurveyAbandonEventData>(
        9, _omitFieldNames ? '' : 'abandonEvent',
        protoName: 'abandonEvent',
        subBuilder:
            BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData_SideBySideSurveyAbandonEventData
                .$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData
      clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData copyWith(
          void Function(
                  BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData)
              updates) =>
      super.copyWith((message) => updates(message
              as BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData))
          as BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData() / BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData.new instead')
  static BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData
      create() =>
          BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData
              ._();
  static $pb.GeneratedMessage $_createMessage() =>
      BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData
          ._();
  @$core.override
  BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData
      createEmptyInstance() =>
          BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData
              ._();
  @$core.pragma('dart2js:noInline')
  static BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData
      getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<
              BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData>(
          BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData
              .$_createMessage);
  static BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData?
      _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get surveyID => $_getIZ(0);
  @$pb.TagNumber(1)
  set surveyID($core.int value) => $_setUnsignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSurveyID() => $_has(0);
  @$pb.TagNumber(1)
  void clearSurveyID() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get primaryResponseID => $_getSZ(1);
  @$pb.TagNumber(2)
  set primaryResponseID($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasPrimaryResponseID() => $_has(1);
  @$pb.TagNumber(2)
  void clearPrimaryResponseID() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get testArmName => $_getSZ(2);
  @$pb.TagNumber(3)
  set testArmName($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasTestArmName() => $_has(2);
  @$pb.TagNumber(3)
  void clearTestArmName() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get timestampMSString => $_getSZ(3);
  @$pb.TagNumber(4)
  set timestampMSString($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasTimestampMSString() => $_has(3);
  @$pb.TagNumber(4)
  void clearTimestampMSString() => $_clearField(4);

  @$pb.TagNumber(5)
  BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData_SideBySideSurveyCTAImpressionEventData
      get ctaImpressionEvent => $_getN(4);
  @$pb.TagNumber(5)
  set ctaImpressionEvent(
          BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData_SideBySideSurveyCTAImpressionEventData
              value) =>
      $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasCtaImpressionEvent() => $_has(4);
  @$pb.TagNumber(5)
  void clearCtaImpressionEvent() => $_clearField(5);
  @$pb.TagNumber(5)
  BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData_SideBySideSurveyCTAImpressionEventData
      ensureCtaImpressionEvent() => $_ensure(4);

  @$pb.TagNumber(6)
  BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData_SideBySideSurveyCTAClickEventData
      get ctaClickEvent => $_getN(5);
  @$pb.TagNumber(6)
  set ctaClickEvent(
          BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData_SideBySideSurveyCTAClickEventData
              value) =>
      $_setField(6, value);
  @$pb.TagNumber(6)
  $core.bool hasCtaClickEvent() => $_has(5);
  @$pb.TagNumber(6)
  void clearCtaClickEvent() => $_clearField(6);
  @$pb.TagNumber(6)
  BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData_SideBySideSurveyCTAClickEventData
      ensureCtaClickEvent() => $_ensure(5);

  @$pb.TagNumber(7)
  BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData_SideBySideSurveyCardImpressionEventData
      get cardImpressionEvent => $_getN(6);
  @$pb.TagNumber(7)
  set cardImpressionEvent(
          BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData_SideBySideSurveyCardImpressionEventData
              value) =>
      $_setField(7, value);
  @$pb.TagNumber(7)
  $core.bool hasCardImpressionEvent() => $_has(6);
  @$pb.TagNumber(7)
  void clearCardImpressionEvent() => $_clearField(7);
  @$pb.TagNumber(7)
  BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData_SideBySideSurveyCardImpressionEventData
      ensureCardImpressionEvent() => $_ensure(6);

  @$pb.TagNumber(8)
  BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData_SideBySideSurveyResponseEventData
      get responseEvent => $_getN(7);
  @$pb.TagNumber(8)
  set responseEvent(
          BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData_SideBySideSurveyResponseEventData
              value) =>
      $_setField(8, value);
  @$pb.TagNumber(8)
  $core.bool hasResponseEvent() => $_has(7);
  @$pb.TagNumber(8)
  void clearResponseEvent() => $_clearField(8);
  @$pb.TagNumber(8)
  BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData_SideBySideSurveyResponseEventData
      ensureResponseEvent() => $_ensure(7);

  @$pb.TagNumber(9)
  BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData_SideBySideSurveyAbandonEventData
      get abandonEvent => $_getN(8);
  @$pb.TagNumber(9)
  set abandonEvent(
          BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData_SideBySideSurveyAbandonEventData
              value) =>
      $_setField(9, value);
  @$pb.TagNumber(9)
  $core.bool hasAbandonEvent() => $_has(8);
  @$pb.TagNumber(9)
  void clearAbandonEvent() => $_clearField(9);
  @$pb.TagNumber(9)
  BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData_SideBySideSurveyAbandonEventData
      ensureAbandonEvent() => $_ensure(8);
}

class BotFeedbackMessage_SideBySideSurveyMetadata_SideBySideSurveyAnalyticsData
    extends $pb.GeneratedMessage {
  factory BotFeedbackMessage_SideBySideSurveyMetadata_SideBySideSurveyAnalyticsData({
    $core.String? tessaEvent,
    $core.String? tessaSessionFbid,
    $core.String? simonSessionFbid,
  }) {
    final result =
        BotFeedbackMessage_SideBySideSurveyMetadata_SideBySideSurveyAnalyticsData
            ._();
    if (tessaEvent != null) result.tessaEvent = tessaEvent;
    if (tessaSessionFbid != null) result.tessaSessionFbid = tessaSessionFbid;
    if (simonSessionFbid != null) result.simonSessionFbid = simonSessionFbid;
    return result;
  }

  BotFeedbackMessage_SideBySideSurveyMetadata_SideBySideSurveyAnalyticsData._();

  factory BotFeedbackMessage_SideBySideSurveyMetadata_SideBySideSurveyAnalyticsData.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BotFeedbackMessage_SideBySideSurveyMetadata_SideBySideSurveyAnalyticsData()
        ..mergeFromBuffer(data, registry);
  factory BotFeedbackMessage_SideBySideSurveyMetadata_SideBySideSurveyAnalyticsData.fromJson(
          $core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BotFeedbackMessage_SideBySideSurveyMetadata_SideBySideSurveyAnalyticsData()
        ..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames
          ? ''
          : 'BotFeedbackMessage.SideBySideSurveyMetadata.SideBySideSurveyAnalyticsData',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufsAICommon'),
      createEmptyInstance:
          BotFeedbackMessage_SideBySideSurveyMetadata_SideBySideSurveyAnalyticsData
              .$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'tessaEvent', protoName: 'tessaEvent')
    ..aOS(2, _omitFieldNames ? '' : 'tessaSessionFbid',
        protoName: 'tessaSessionFbid')
    ..aOS(3, _omitFieldNames ? '' : 'simonSessionFbid',
        protoName: 'simonSessionFbid')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BotFeedbackMessage_SideBySideSurveyMetadata_SideBySideSurveyAnalyticsData
      clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BotFeedbackMessage_SideBySideSurveyMetadata_SideBySideSurveyAnalyticsData copyWith(
          void Function(
                  BotFeedbackMessage_SideBySideSurveyMetadata_SideBySideSurveyAnalyticsData)
              updates) =>
      super.copyWith((message) => updates(message
              as BotFeedbackMessage_SideBySideSurveyMetadata_SideBySideSurveyAnalyticsData))
          as BotFeedbackMessage_SideBySideSurveyMetadata_SideBySideSurveyAnalyticsData;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use BotFeedbackMessage_SideBySideSurveyMetadata_SideBySideSurveyAnalyticsData() / BotFeedbackMessage_SideBySideSurveyMetadata_SideBySideSurveyAnalyticsData.new instead')
  static BotFeedbackMessage_SideBySideSurveyMetadata_SideBySideSurveyAnalyticsData
      create() =>
          BotFeedbackMessage_SideBySideSurveyMetadata_SideBySideSurveyAnalyticsData
              ._();
  static $pb.GeneratedMessage $_createMessage() =>
      BotFeedbackMessage_SideBySideSurveyMetadata_SideBySideSurveyAnalyticsData
          ._();
  @$core.override
  BotFeedbackMessage_SideBySideSurveyMetadata_SideBySideSurveyAnalyticsData
      createEmptyInstance() =>
          BotFeedbackMessage_SideBySideSurveyMetadata_SideBySideSurveyAnalyticsData
              ._();
  @$core.pragma('dart2js:noInline')
  static BotFeedbackMessage_SideBySideSurveyMetadata_SideBySideSurveyAnalyticsData
      getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<
              BotFeedbackMessage_SideBySideSurveyMetadata_SideBySideSurveyAnalyticsData>(
          BotFeedbackMessage_SideBySideSurveyMetadata_SideBySideSurveyAnalyticsData
              .$_createMessage);
  static BotFeedbackMessage_SideBySideSurveyMetadata_SideBySideSurveyAnalyticsData?
      _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get tessaEvent => $_getSZ(0);
  @$pb.TagNumber(1)
  set tessaEvent($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasTessaEvent() => $_has(0);
  @$pb.TagNumber(1)
  void clearTessaEvent() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get tessaSessionFbid => $_getSZ(1);
  @$pb.TagNumber(2)
  set tessaSessionFbid($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasTessaSessionFbid() => $_has(1);
  @$pb.TagNumber(2)
  void clearTessaSessionFbid() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get simonSessionFbid => $_getSZ(2);
  @$pb.TagNumber(3)
  set simonSessionFbid($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasSimonSessionFbid() => $_has(2);
  @$pb.TagNumber(3)
  void clearSimonSessionFbid() => $_clearField(3);
}

class BotFeedbackMessage_SideBySideSurveyMetadata extends $pb.GeneratedMessage {
  factory BotFeedbackMessage_SideBySideSurveyMetadata({
    $core.String? selectedRequestID,
    $core.int? surveyID,
    $core.String? simonSessionFbid,
    $core.String? responseOtid,
    $core.String? responseTimestampMSString,
    $core.bool? isSelectedResponsePrimary,
    $core.String? messageIDToEdit,
    BotFeedbackMessage_SideBySideSurveyMetadata_SideBySideSurveyAnalyticsData?
        analyticsData,
    BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData?
        metaAiAnalyticsData,
  }) {
    final result = BotFeedbackMessage_SideBySideSurveyMetadata._();
    if (selectedRequestID != null) result.selectedRequestID = selectedRequestID;
    if (surveyID != null) result.surveyID = surveyID;
    if (simonSessionFbid != null) result.simonSessionFbid = simonSessionFbid;
    if (responseOtid != null) result.responseOtid = responseOtid;
    if (responseTimestampMSString != null)
      result.responseTimestampMSString = responseTimestampMSString;
    if (isSelectedResponsePrimary != null)
      result.isSelectedResponsePrimary = isSelectedResponsePrimary;
    if (messageIDToEdit != null) result.messageIDToEdit = messageIDToEdit;
    if (analyticsData != null) result.analyticsData = analyticsData;
    if (metaAiAnalyticsData != null)
      result.metaAiAnalyticsData = metaAiAnalyticsData;
    return result;
  }

  BotFeedbackMessage_SideBySideSurveyMetadata._();

  factory BotFeedbackMessage_SideBySideSurveyMetadata.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BotFeedbackMessage_SideBySideSurveyMetadata()
        ..mergeFromBuffer(data, registry);
  factory BotFeedbackMessage_SideBySideSurveyMetadata.fromJson(
          $core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BotFeedbackMessage_SideBySideSurveyMetadata()
        ..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'BotFeedbackMessage.SideBySideSurveyMetadata',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufsAICommon'),
      createEmptyInstance:
          BotFeedbackMessage_SideBySideSurveyMetadata.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'selectedRequestID',
        protoName: 'selectedRequestID')
    ..aI(2, _omitFieldNames ? '' : 'surveyID',
        protoName: 'surveyID', fieldType: $pb.PbFieldType.OU3)
    ..aOS(3, _omitFieldNames ? '' : 'simonSessionFbid',
        protoName: 'simonSessionFbid')
    ..aOS(4, _omitFieldNames ? '' : 'responseOtid', protoName: 'responseOtid')
    ..aOS(5, _omitFieldNames ? '' : 'responseTimestampMSString',
        protoName: 'responseTimestampMSString')
    ..aOB(6, _omitFieldNames ? '' : 'isSelectedResponsePrimary',
        protoName: 'isSelectedResponsePrimary')
    ..aOS(7, _omitFieldNames ? '' : 'messageIDToEdit',
        protoName: 'messageIDToEdit')
    ..aOM<BotFeedbackMessage_SideBySideSurveyMetadata_SideBySideSurveyAnalyticsData>(
        8, _omitFieldNames ? '' : 'analyticsData',
        protoName: 'analyticsData',
        subBuilder:
            BotFeedbackMessage_SideBySideSurveyMetadata_SideBySideSurveyAnalyticsData
                .$_createMessage)
    ..aOM<BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData>(
        9, _omitFieldNames ? '' : 'metaAiAnalyticsData',
        protoName: 'metaAiAnalyticsData',
        subBuilder:
            BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData
                .$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BotFeedbackMessage_SideBySideSurveyMetadata clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BotFeedbackMessage_SideBySideSurveyMetadata copyWith(
          void Function(BotFeedbackMessage_SideBySideSurveyMetadata) updates) =>
      super.copyWith((message) =>
              updates(message as BotFeedbackMessage_SideBySideSurveyMetadata))
          as BotFeedbackMessage_SideBySideSurveyMetadata;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use BotFeedbackMessage_SideBySideSurveyMetadata() / BotFeedbackMessage_SideBySideSurveyMetadata.new instead')
  static BotFeedbackMessage_SideBySideSurveyMetadata create() =>
      BotFeedbackMessage_SideBySideSurveyMetadata._();
  static $pb.GeneratedMessage $_createMessage() =>
      BotFeedbackMessage_SideBySideSurveyMetadata._();
  @$core.override
  BotFeedbackMessage_SideBySideSurveyMetadata createEmptyInstance() =>
      BotFeedbackMessage_SideBySideSurveyMetadata._();
  @$core.pragma('dart2js:noInline')
  static BotFeedbackMessage_SideBySideSurveyMetadata getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<
              BotFeedbackMessage_SideBySideSurveyMetadata>(
          BotFeedbackMessage_SideBySideSurveyMetadata.$_createMessage);
  static BotFeedbackMessage_SideBySideSurveyMetadata? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get selectedRequestID => $_getSZ(0);
  @$pb.TagNumber(1)
  set selectedRequestID($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSelectedRequestID() => $_has(0);
  @$pb.TagNumber(1)
  void clearSelectedRequestID() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get surveyID => $_getIZ(1);
  @$pb.TagNumber(2)
  set surveyID($core.int value) => $_setUnsignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasSurveyID() => $_has(1);
  @$pb.TagNumber(2)
  void clearSurveyID() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get simonSessionFbid => $_getSZ(2);
  @$pb.TagNumber(3)
  set simonSessionFbid($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasSimonSessionFbid() => $_has(2);
  @$pb.TagNumber(3)
  void clearSimonSessionFbid() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get responseOtid => $_getSZ(3);
  @$pb.TagNumber(4)
  set responseOtid($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasResponseOtid() => $_has(3);
  @$pb.TagNumber(4)
  void clearResponseOtid() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get responseTimestampMSString => $_getSZ(4);
  @$pb.TagNumber(5)
  set responseTimestampMSString($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasResponseTimestampMSString() => $_has(4);
  @$pb.TagNumber(5)
  void clearResponseTimestampMSString() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.bool get isSelectedResponsePrimary => $_getBF(5);
  @$pb.TagNumber(6)
  set isSelectedResponsePrimary($core.bool value) => $_setBool(5, value);
  @$pb.TagNumber(6)
  $core.bool hasIsSelectedResponsePrimary() => $_has(5);
  @$pb.TagNumber(6)
  void clearIsSelectedResponsePrimary() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.String get messageIDToEdit => $_getSZ(6);
  @$pb.TagNumber(7)
  set messageIDToEdit($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasMessageIDToEdit() => $_has(6);
  @$pb.TagNumber(7)
  void clearMessageIDToEdit() => $_clearField(7);

  @$pb.TagNumber(8)
  BotFeedbackMessage_SideBySideSurveyMetadata_SideBySideSurveyAnalyticsData
      get analyticsData => $_getN(7);
  @$pb.TagNumber(8)
  set analyticsData(
          BotFeedbackMessage_SideBySideSurveyMetadata_SideBySideSurveyAnalyticsData
              value) =>
      $_setField(8, value);
  @$pb.TagNumber(8)
  $core.bool hasAnalyticsData() => $_has(7);
  @$pb.TagNumber(8)
  void clearAnalyticsData() => $_clearField(8);
  @$pb.TagNumber(8)
  BotFeedbackMessage_SideBySideSurveyMetadata_SideBySideSurveyAnalyticsData
      ensureAnalyticsData() => $_ensure(7);

  @$pb.TagNumber(9)
  BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData
      get metaAiAnalyticsData => $_getN(8);
  @$pb.TagNumber(9)
  set metaAiAnalyticsData(
          BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData
              value) =>
      $_setField(9, value);
  @$pb.TagNumber(9)
  $core.bool hasMetaAiAnalyticsData() => $_has(8);
  @$pb.TagNumber(9)
  void clearMetaAiAnalyticsData() => $_clearField(9);
  @$pb.TagNumber(9)
  BotFeedbackMessage_SideBySideSurveyMetadata_SidebySideSurveyMetaAiAnalyticsData
      ensureMetaAiAnalyticsData() => $_ensure(8);
}

class BotFeedbackMessage extends $pb.GeneratedMessage {
  factory BotFeedbackMessage({
    $0.MessageKey? messageKey,
    BotFeedbackMessage_BotFeedbackKind? kind,
    $core.String? text,
    $fixnum.Int64? kindNegative,
    $fixnum.Int64? kindPositive,
    BotFeedbackMessage_ReportKind? kindReport,
    BotFeedbackMessage_SideBySideSurveyMetadata? sideBySideSurveyMetadata,
  }) {
    final result = BotFeedbackMessage._();
    if (messageKey != null) result.messageKey = messageKey;
    if (kind != null) result.kind = kind;
    if (text != null) result.text = text;
    if (kindNegative != null) result.kindNegative = kindNegative;
    if (kindPositive != null) result.kindPositive = kindPositive;
    if (kindReport != null) result.kindReport = kindReport;
    if (sideBySideSurveyMetadata != null)
      result.sideBySideSurveyMetadata = sideBySideSurveyMetadata;
    return result;
  }

  BotFeedbackMessage._();

  factory BotFeedbackMessage.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BotFeedbackMessage()..mergeFromBuffer(data, registry);
  factory BotFeedbackMessage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BotFeedbackMessage()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'BotFeedbackMessage',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufsAICommon'),
      createEmptyInstance: BotFeedbackMessage.$_createMessage)
    ..aOM<$0.MessageKey>(1, _omitFieldNames ? '' : 'messageKey',
        protoName: 'messageKey', subBuilder: $0.MessageKey.$_createMessage)
    ..aE<BotFeedbackMessage_BotFeedbackKind>(2, _omitFieldNames ? '' : 'kind',
        enumValues: BotFeedbackMessage_BotFeedbackKind.values)
    ..aOS(3, _omitFieldNames ? '' : 'text')
    ..a<$fixnum.Int64>(
        4, _omitFieldNames ? '' : 'kindNegative', $pb.PbFieldType.OU6,
        protoName: 'kindNegative', defaultOrMaker: $fixnum.Int64.ZERO)
    ..a<$fixnum.Int64>(
        5, _omitFieldNames ? '' : 'kindPositive', $pb.PbFieldType.OU6,
        protoName: 'kindPositive', defaultOrMaker: $fixnum.Int64.ZERO)
    ..aE<BotFeedbackMessage_ReportKind>(6, _omitFieldNames ? '' : 'kindReport',
        protoName: 'kindReport',
        enumValues: BotFeedbackMessage_ReportKind.values)
    ..aOM<BotFeedbackMessage_SideBySideSurveyMetadata>(
        7, _omitFieldNames ? '' : 'sideBySideSurveyMetadata',
        protoName: 'sideBySideSurveyMetadata',
        subBuilder: BotFeedbackMessage_SideBySideSurveyMetadata.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BotFeedbackMessage clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BotFeedbackMessage copyWith(void Function(BotFeedbackMessage) updates) =>
      super.copyWith((message) => updates(message as BotFeedbackMessage))
          as BotFeedbackMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use BotFeedbackMessage() / BotFeedbackMessage.new instead')
  static BotFeedbackMessage create() => BotFeedbackMessage._();
  static $pb.GeneratedMessage $_createMessage() => BotFeedbackMessage._();
  @$core.override
  BotFeedbackMessage createEmptyInstance() => BotFeedbackMessage._();
  @$core.pragma('dart2js:noInline')
  static BotFeedbackMessage getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<BotFeedbackMessage>(
          BotFeedbackMessage.$_createMessage);
  static BotFeedbackMessage? _defaultInstance;

  @$pb.TagNumber(1)
  $0.MessageKey get messageKey => $_getN(0);
  @$pb.TagNumber(1)
  set messageKey($0.MessageKey value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasMessageKey() => $_has(0);
  @$pb.TagNumber(1)
  void clearMessageKey() => $_clearField(1);
  @$pb.TagNumber(1)
  $0.MessageKey ensureMessageKey() => $_ensure(0);

  @$pb.TagNumber(2)
  BotFeedbackMessage_BotFeedbackKind get kind => $_getN(1);
  @$pb.TagNumber(2)
  set kind(BotFeedbackMessage_BotFeedbackKind value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasKind() => $_has(1);
  @$pb.TagNumber(2)
  void clearKind() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get text => $_getSZ(2);
  @$pb.TagNumber(3)
  set text($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasText() => $_has(2);
  @$pb.TagNumber(3)
  void clearText() => $_clearField(3);

  @$pb.TagNumber(4)
  $fixnum.Int64 get kindNegative => $_getI64(3);
  @$pb.TagNumber(4)
  set kindNegative($fixnum.Int64 value) => $_setInt64(3, value);
  @$pb.TagNumber(4)
  $core.bool hasKindNegative() => $_has(3);
  @$pb.TagNumber(4)
  void clearKindNegative() => $_clearField(4);

  @$pb.TagNumber(5)
  $fixnum.Int64 get kindPositive => $_getI64(4);
  @$pb.TagNumber(5)
  set kindPositive($fixnum.Int64 value) => $_setInt64(4, value);
  @$pb.TagNumber(5)
  $core.bool hasKindPositive() => $_has(4);
  @$pb.TagNumber(5)
  void clearKindPositive() => $_clearField(5);

  @$pb.TagNumber(6)
  BotFeedbackMessage_ReportKind get kindReport => $_getN(5);
  @$pb.TagNumber(6)
  set kindReport(BotFeedbackMessage_ReportKind value) => $_setField(6, value);
  @$pb.TagNumber(6)
  $core.bool hasKindReport() => $_has(5);
  @$pb.TagNumber(6)
  void clearKindReport() => $_clearField(6);

  @$pb.TagNumber(7)
  BotFeedbackMessage_SideBySideSurveyMetadata get sideBySideSurveyMetadata =>
      $_getN(6);
  @$pb.TagNumber(7)
  set sideBySideSurveyMetadata(
          BotFeedbackMessage_SideBySideSurveyMetadata value) =>
      $_setField(7, value);
  @$pb.TagNumber(7)
  $core.bool hasSideBySideSurveyMetadata() => $_has(6);
  @$pb.TagNumber(7)
  void clearSideBySideSurveyMetadata() => $_clearField(7);
  @$pb.TagNumber(7)
  BotFeedbackMessage_SideBySideSurveyMetadata
      ensureSideBySideSurveyMetadata() => $_ensure(6);
}

class BotDocumentMessageMetadata extends $pb.GeneratedMessage {
  factory BotDocumentMessageMetadata({
    BotDocumentMessageMetadata_DocumentPluginType? pluginType,
  }) {
    final result = BotDocumentMessageMetadata._();
    if (pluginType != null) result.pluginType = pluginType;
    return result;
  }

  BotDocumentMessageMetadata._();

  factory BotDocumentMessageMetadata.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BotDocumentMessageMetadata()..mergeFromBuffer(data, registry);
  factory BotDocumentMessageMetadata.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BotDocumentMessageMetadata()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'BotDocumentMessageMetadata',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufsAICommon'),
      createEmptyInstance: BotDocumentMessageMetadata.$_createMessage)
    ..aE<BotDocumentMessageMetadata_DocumentPluginType>(
        1, _omitFieldNames ? '' : 'pluginType',
        protoName: 'pluginType',
        enumValues: BotDocumentMessageMetadata_DocumentPluginType.values)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BotDocumentMessageMetadata clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BotDocumentMessageMetadata copyWith(
          void Function(BotDocumentMessageMetadata) updates) =>
      super.copyWith(
              (message) => updates(message as BotDocumentMessageMetadata))
          as BotDocumentMessageMetadata;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use BotDocumentMessageMetadata() / BotDocumentMessageMetadata.new instead')
  static BotDocumentMessageMetadata create() => BotDocumentMessageMetadata._();
  static $pb.GeneratedMessage $_createMessage() =>
      BotDocumentMessageMetadata._();
  @$core.override
  BotDocumentMessageMetadata createEmptyInstance() =>
      BotDocumentMessageMetadata._();
  @$core.pragma('dart2js:noInline')
  static BotDocumentMessageMetadata getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<BotDocumentMessageMetadata>(
          BotDocumentMessageMetadata.$_createMessage);
  static BotDocumentMessageMetadata? _defaultInstance;

  @$pb.TagNumber(1)
  BotDocumentMessageMetadata_DocumentPluginType get pluginType => $_getN(0);
  @$pb.TagNumber(1)
  set pluginType(BotDocumentMessageMetadata_DocumentPluginType value) =>
      $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasPluginType() => $_has(0);
  @$pb.TagNumber(1)
  void clearPluginType() => $_clearField(1);
}

class AIHomeState_AIHomeOption extends $pb.GeneratedMessage {
  factory AIHomeState_AIHomeOption({
    AIHomeState_AIHomeOption_AIHomeActionType? type,
    $core.String? title,
    $core.String? promptText,
    $core.String? sessionID,
    $core.String? imageWdsIdentifier,
    $core.String? imageTintColor,
    $core.String? imageBackgroundColor,
    $core.String? cardTypeID,
  }) {
    final result = AIHomeState_AIHomeOption._();
    if (type != null) result.type = type;
    if (title != null) result.title = title;
    if (promptText != null) result.promptText = promptText;
    if (sessionID != null) result.sessionID = sessionID;
    if (imageWdsIdentifier != null)
      result.imageWdsIdentifier = imageWdsIdentifier;
    if (imageTintColor != null) result.imageTintColor = imageTintColor;
    if (imageBackgroundColor != null)
      result.imageBackgroundColor = imageBackgroundColor;
    if (cardTypeID != null) result.cardTypeID = cardTypeID;
    return result;
  }

  AIHomeState_AIHomeOption._();

  factory AIHomeState_AIHomeOption.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AIHomeState_AIHomeOption()..mergeFromBuffer(data, registry);
  factory AIHomeState_AIHomeOption.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AIHomeState_AIHomeOption()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'AIHomeState.AIHomeOption',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufsAICommon'),
      createEmptyInstance: AIHomeState_AIHomeOption.$_createMessage)
    ..aE<AIHomeState_AIHomeOption_AIHomeActionType>(
        1, _omitFieldNames ? '' : 'type',
        enumValues: AIHomeState_AIHomeOption_AIHomeActionType.values)
    ..aOS(2, _omitFieldNames ? '' : 'title')
    ..aOS(3, _omitFieldNames ? '' : 'promptText', protoName: 'promptText')
    ..aOS(4, _omitFieldNames ? '' : 'sessionID', protoName: 'sessionID')
    ..aOS(5, _omitFieldNames ? '' : 'imageWdsIdentifier',
        protoName: 'imageWdsIdentifier')
    ..aOS(6, _omitFieldNames ? '' : 'imageTintColor',
        protoName: 'imageTintColor')
    ..aOS(7, _omitFieldNames ? '' : 'imageBackgroundColor',
        protoName: 'imageBackgroundColor')
    ..aOS(8, _omitFieldNames ? '' : 'cardTypeID', protoName: 'cardTypeID')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AIHomeState_AIHomeOption clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AIHomeState_AIHomeOption copyWith(
          void Function(AIHomeState_AIHomeOption) updates) =>
      super.copyWith((message) => updates(message as AIHomeState_AIHomeOption))
          as AIHomeState_AIHomeOption;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use AIHomeState_AIHomeOption() / AIHomeState_AIHomeOption.new instead')
  static AIHomeState_AIHomeOption create() => AIHomeState_AIHomeOption._();
  static $pb.GeneratedMessage $_createMessage() => AIHomeState_AIHomeOption._();
  @$core.override
  AIHomeState_AIHomeOption createEmptyInstance() =>
      AIHomeState_AIHomeOption._();
  @$core.pragma('dart2js:noInline')
  static AIHomeState_AIHomeOption getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<AIHomeState_AIHomeOption>(
          AIHomeState_AIHomeOption.$_createMessage);
  static AIHomeState_AIHomeOption? _defaultInstance;

  @$pb.TagNumber(1)
  AIHomeState_AIHomeOption_AIHomeActionType get type => $_getN(0);
  @$pb.TagNumber(1)
  set type(AIHomeState_AIHomeOption_AIHomeActionType value) =>
      $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasType() => $_has(0);
  @$pb.TagNumber(1)
  void clearType() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get title => $_getSZ(1);
  @$pb.TagNumber(2)
  set title($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasTitle() => $_has(1);
  @$pb.TagNumber(2)
  void clearTitle() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get promptText => $_getSZ(2);
  @$pb.TagNumber(3)
  set promptText($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasPromptText() => $_has(2);
  @$pb.TagNumber(3)
  void clearPromptText() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get sessionID => $_getSZ(3);
  @$pb.TagNumber(4)
  set sessionID($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasSessionID() => $_has(3);
  @$pb.TagNumber(4)
  void clearSessionID() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get imageWdsIdentifier => $_getSZ(4);
  @$pb.TagNumber(5)
  set imageWdsIdentifier($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasImageWdsIdentifier() => $_has(4);
  @$pb.TagNumber(5)
  void clearImageWdsIdentifier() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get imageTintColor => $_getSZ(5);
  @$pb.TagNumber(6)
  set imageTintColor($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasImageTintColor() => $_has(5);
  @$pb.TagNumber(6)
  void clearImageTintColor() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.String get imageBackgroundColor => $_getSZ(6);
  @$pb.TagNumber(7)
  set imageBackgroundColor($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasImageBackgroundColor() => $_has(6);
  @$pb.TagNumber(7)
  void clearImageBackgroundColor() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.String get cardTypeID => $_getSZ(7);
  @$pb.TagNumber(8)
  set cardTypeID($core.String value) => $_setString(7, value);
  @$pb.TagNumber(8)
  $core.bool hasCardTypeID() => $_has(7);
  @$pb.TagNumber(8)
  void clearCardTypeID() => $_clearField(8);
}

class AIHomeState extends $pb.GeneratedMessage {
  factory AIHomeState({
    $fixnum.Int64? lastFetchTime,
    $core.Iterable<AIHomeState_AIHomeOption>? capabilityOptions,
    $core.Iterable<AIHomeState_AIHomeOption>? conversationOptions,
  }) {
    final result = AIHomeState._();
    if (lastFetchTime != null) result.lastFetchTime = lastFetchTime;
    if (capabilityOptions != null)
      result.capabilityOptions.addAll(capabilityOptions);
    if (conversationOptions != null)
      result.conversationOptions.addAll(conversationOptions);
    return result;
  }

  AIHomeState._();

  factory AIHomeState.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AIHomeState()..mergeFromBuffer(data, registry);
  factory AIHomeState.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AIHomeState()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'AIHomeState',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufsAICommon'),
      createEmptyInstance: AIHomeState.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'lastFetchTime',
        protoName: 'lastFetchTime')
    ..pPM<AIHomeState_AIHomeOption>(
        2, _omitFieldNames ? '' : 'capabilityOptions',
        protoName: 'capabilityOptions',
        subBuilder: AIHomeState_AIHomeOption.$_createMessage)
    ..pPM<AIHomeState_AIHomeOption>(
        3, _omitFieldNames ? '' : 'conversationOptions',
        protoName: 'conversationOptions',
        subBuilder: AIHomeState_AIHomeOption.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AIHomeState clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AIHomeState copyWith(void Function(AIHomeState) updates) =>
      super.copyWith((message) => updates(message as AIHomeState))
          as AIHomeState;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use AIHomeState() / AIHomeState.new instead')
  static AIHomeState create() => AIHomeState._();
  static $pb.GeneratedMessage $_createMessage() => AIHomeState._();
  @$core.override
  AIHomeState createEmptyInstance() => AIHomeState._();
  @$core.pragma('dart2js:noInline')
  static AIHomeState getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<AIHomeState>(
          AIHomeState.$_createMessage);
  static AIHomeState? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get lastFetchTime => $_getI64(0);
  @$pb.TagNumber(1)
  set lastFetchTime($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasLastFetchTime() => $_has(0);
  @$pb.TagNumber(1)
  void clearLastFetchTime() => $_clearField(1);

  @$pb.TagNumber(2)
  $pb.PbList<AIHomeState_AIHomeOption> get capabilityOptions => $_getList(1);

  @$pb.TagNumber(3)
  $pb.PbList<AIHomeState_AIHomeOption> get conversationOptions => $_getList(2);
}

class BotInfrastructureDiagnostics extends $pb.GeneratedMessage {
  factory BotInfrastructureDiagnostics({
    BotInfrastructureDiagnostics_BotBackend? botBackend,
    $core.Iterable<$core.String>? toolsUsed,
    $core.bool? isThinking,
  }) {
    final result = BotInfrastructureDiagnostics._();
    if (botBackend != null) result.botBackend = botBackend;
    if (toolsUsed != null) result.toolsUsed.addAll(toolsUsed);
    if (isThinking != null) result.isThinking = isThinking;
    return result;
  }

  BotInfrastructureDiagnostics._();

  factory BotInfrastructureDiagnostics.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BotInfrastructureDiagnostics()..mergeFromBuffer(data, registry);
  factory BotInfrastructureDiagnostics.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BotInfrastructureDiagnostics()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'BotInfrastructureDiagnostics',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufsAICommon'),
      createEmptyInstance: BotInfrastructureDiagnostics.$_createMessage)
    ..aE<BotInfrastructureDiagnostics_BotBackend>(
        1, _omitFieldNames ? '' : 'botBackend',
        protoName: 'botBackend',
        enumValues: BotInfrastructureDiagnostics_BotBackend.values)
    ..pPS(2, _omitFieldNames ? '' : 'toolsUsed', protoName: 'toolsUsed')
    ..aOB(3, _omitFieldNames ? '' : 'isThinking', protoName: 'isThinking')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BotInfrastructureDiagnostics clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BotInfrastructureDiagnostics copyWith(
          void Function(BotInfrastructureDiagnostics) updates) =>
      super.copyWith(
              (message) => updates(message as BotInfrastructureDiagnostics))
          as BotInfrastructureDiagnostics;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use BotInfrastructureDiagnostics() / BotInfrastructureDiagnostics.new instead')
  static BotInfrastructureDiagnostics create() =>
      BotInfrastructureDiagnostics._();
  static $pb.GeneratedMessage $_createMessage() =>
      BotInfrastructureDiagnostics._();
  @$core.override
  BotInfrastructureDiagnostics createEmptyInstance() =>
      BotInfrastructureDiagnostics._();
  @$core.pragma('dart2js:noInline')
  static BotInfrastructureDiagnostics getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<BotInfrastructureDiagnostics>(
          BotInfrastructureDiagnostics.$_createMessage);
  static BotInfrastructureDiagnostics? _defaultInstance;

  @$pb.TagNumber(1)
  BotInfrastructureDiagnostics_BotBackend get botBackend => $_getN(0);
  @$pb.TagNumber(1)
  set botBackend(BotInfrastructureDiagnostics_BotBackend value) =>
      $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasBotBackend() => $_has(0);
  @$pb.TagNumber(1)
  void clearBotBackend() => $_clearField(1);

  @$pb.TagNumber(2)
  $pb.PbList<$core.String> get toolsUsed => $_getList(1);

  @$pb.TagNumber(3)
  $core.bool get isThinking => $_getBF(2);
  @$pb.TagNumber(3)
  set isThinking($core.bool value) => $_setBool(2, value);
  @$pb.TagNumber(3)
  $core.bool hasIsThinking() => $_has(2);
  @$pb.TagNumber(3)
  void clearIsThinking() => $_clearField(3);
}

class BizAIMetadataSync_ServerEvent_AgentOnboardingStarted
    extends $pb.GeneratedMessage {
  factory BizAIMetadataSync_ServerEvent_AgentOnboardingStarted({
    $fixnum.Int64? composerBlockDurationSecs,
  }) {
    final result = BizAIMetadataSync_ServerEvent_AgentOnboardingStarted._();
    if (composerBlockDurationSecs != null)
      result.composerBlockDurationSecs = composerBlockDurationSecs;
    return result;
  }

  BizAIMetadataSync_ServerEvent_AgentOnboardingStarted._();

  factory BizAIMetadataSync_ServerEvent_AgentOnboardingStarted.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BizAIMetadataSync_ServerEvent_AgentOnboardingStarted()
        ..mergeFromBuffer(data, registry);
  factory BizAIMetadataSync_ServerEvent_AgentOnboardingStarted.fromJson(
          $core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BizAIMetadataSync_ServerEvent_AgentOnboardingStarted()
        ..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames
          ? ''
          : 'BizAIMetadataSync.ServerEvent.AgentOnboardingStarted',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufsAICommon'),
      createEmptyInstance:
          BizAIMetadataSync_ServerEvent_AgentOnboardingStarted.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'composerBlockDurationSecs',
        protoName: 'composerBlockDurationSecs')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BizAIMetadataSync_ServerEvent_AgentOnboardingStarted clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BizAIMetadataSync_ServerEvent_AgentOnboardingStarted copyWith(
          void Function(BizAIMetadataSync_ServerEvent_AgentOnboardingStarted)
              updates) =>
      super.copyWith((message) => updates(
              message as BizAIMetadataSync_ServerEvent_AgentOnboardingStarted))
          as BizAIMetadataSync_ServerEvent_AgentOnboardingStarted;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use BizAIMetadataSync_ServerEvent_AgentOnboardingStarted() / BizAIMetadataSync_ServerEvent_AgentOnboardingStarted.new instead')
  static BizAIMetadataSync_ServerEvent_AgentOnboardingStarted create() =>
      BizAIMetadataSync_ServerEvent_AgentOnboardingStarted._();
  static $pb.GeneratedMessage $_createMessage() =>
      BizAIMetadataSync_ServerEvent_AgentOnboardingStarted._();
  @$core.override
  BizAIMetadataSync_ServerEvent_AgentOnboardingStarted createEmptyInstance() =>
      BizAIMetadataSync_ServerEvent_AgentOnboardingStarted._();
  @$core.pragma('dart2js:noInline')
  static BizAIMetadataSync_ServerEvent_AgentOnboardingStarted getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<
              BizAIMetadataSync_ServerEvent_AgentOnboardingStarted>(
          BizAIMetadataSync_ServerEvent_AgentOnboardingStarted.$_createMessage);
  static BizAIMetadataSync_ServerEvent_AgentOnboardingStarted? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get composerBlockDurationSecs => $_getI64(0);
  @$pb.TagNumber(1)
  set composerBlockDurationSecs($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasComposerBlockDurationSecs() => $_has(0);
  @$pb.TagNumber(1)
  void clearComposerBlockDurationSecs() => $_clearField(1);
}

enum BizAIMetadataSync_ServerEvent_Event {
  protocolEvent,
  agentOnboardingStarted,
  notSet
}

class BizAIMetadataSync_ServerEvent extends $pb.GeneratedMessage {
  factory BizAIMetadataSync_ServerEvent({
    BizAIMetadataSync_ServerEvent_ProtocolEvent? protocolEvent,
    BizAIMetadataSync_ServerEvent_AgentOnboardingStarted?
        agentOnboardingStarted,
  }) {
    final result = BizAIMetadataSync_ServerEvent._();
    if (protocolEvent != null) result.protocolEvent = protocolEvent;
    if (agentOnboardingStarted != null)
      result.agentOnboardingStarted = agentOnboardingStarted;
    return result;
  }

  BizAIMetadataSync_ServerEvent._();

  factory BizAIMetadataSync_ServerEvent.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BizAIMetadataSync_ServerEvent()..mergeFromBuffer(data, registry);
  factory BizAIMetadataSync_ServerEvent.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BizAIMetadataSync_ServerEvent()..mergeFromJson(json, registry);

  static const $core.Map<$core.int, BizAIMetadataSync_ServerEvent_Event>
      _BizAIMetadataSync_ServerEvent_EventByTag = {
    1: BizAIMetadataSync_ServerEvent_Event.protocolEvent,
    2: BizAIMetadataSync_ServerEvent_Event.agentOnboardingStarted,
    0: BizAIMetadataSync_ServerEvent_Event.notSet
  };
  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'BizAIMetadataSync.ServerEvent',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufsAICommon'),
      createEmptyInstance: BizAIMetadataSync_ServerEvent.$_createMessage)
    ..oo(0, [1, 2])
    ..aE<BizAIMetadataSync_ServerEvent_ProtocolEvent>(
        1, _omitFieldNames ? '' : 'protocolEvent',
        protoName: 'protocolEvent',
        enumValues: BizAIMetadataSync_ServerEvent_ProtocolEvent.values)
    ..aOM<BizAIMetadataSync_ServerEvent_AgentOnboardingStarted>(
        2, _omitFieldNames ? '' : 'agentOnboardingStarted',
        protoName: 'agentOnboardingStarted',
        subBuilder: BizAIMetadataSync_ServerEvent_AgentOnboardingStarted
            .$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BizAIMetadataSync_ServerEvent clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BizAIMetadataSync_ServerEvent copyWith(
          void Function(BizAIMetadataSync_ServerEvent) updates) =>
      super.copyWith(
              (message) => updates(message as BizAIMetadataSync_ServerEvent))
          as BizAIMetadataSync_ServerEvent;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use BizAIMetadataSync_ServerEvent() / BizAIMetadataSync_ServerEvent.new instead')
  static BizAIMetadataSync_ServerEvent create() =>
      BizAIMetadataSync_ServerEvent._();
  static $pb.GeneratedMessage $_createMessage() =>
      BizAIMetadataSync_ServerEvent._();
  @$core.override
  BizAIMetadataSync_ServerEvent createEmptyInstance() =>
      BizAIMetadataSync_ServerEvent._();
  @$core.pragma('dart2js:noInline')
  static BizAIMetadataSync_ServerEvent getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<BizAIMetadataSync_ServerEvent>(
          BizAIMetadataSync_ServerEvent.$_createMessage);
  static BizAIMetadataSync_ServerEvent? _defaultInstance;

  @$pb.TagNumber(1)
  @$pb.TagNumber(2)
  BizAIMetadataSync_ServerEvent_Event whichEvent() =>
      _BizAIMetadataSync_ServerEvent_EventByTag[$_whichOneof(0)]!;
  @$pb.TagNumber(1)
  @$pb.TagNumber(2)
  void clearEvent() => $_clearField($_whichOneof(0));

  @$pb.TagNumber(1)
  BizAIMetadataSync_ServerEvent_ProtocolEvent get protocolEvent => $_getN(0);
  @$pb.TagNumber(1)
  set protocolEvent(BizAIMetadataSync_ServerEvent_ProtocolEvent value) =>
      $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasProtocolEvent() => $_has(0);
  @$pb.TagNumber(1)
  void clearProtocolEvent() => $_clearField(1);

  @$pb.TagNumber(2)
  BizAIMetadataSync_ServerEvent_AgentOnboardingStarted
      get agentOnboardingStarted => $_getN(1);
  @$pb.TagNumber(2)
  set agentOnboardingStarted(
          BizAIMetadataSync_ServerEvent_AgentOnboardingStarted value) =>
      $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasAgentOnboardingStarted() => $_has(1);
  @$pb.TagNumber(2)
  void clearAgentOnboardingStarted() => $_clearField(2);
  @$pb.TagNumber(2)
  BizAIMetadataSync_ServerEvent_AgentOnboardingStarted
      ensureAgentOnboardingStarted() => $_ensure(1);
}

enum BizAIMetadataSync_Operation { serverEvent, notSet }

class BizAIMetadataSync extends $pb.GeneratedMessage {
  factory BizAIMetadataSync({
    BizAIMetadataSync_ServerEvent? serverEvent,
  }) {
    final result = BizAIMetadataSync._();
    if (serverEvent != null) result.serverEvent = serverEvent;
    return result;
  }

  BizAIMetadataSync._();

  factory BizAIMetadataSync.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BizAIMetadataSync()..mergeFromBuffer(data, registry);
  factory BizAIMetadataSync.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BizAIMetadataSync()..mergeFromJson(json, registry);

  static const $core.Map<$core.int, BizAIMetadataSync_Operation>
      _BizAIMetadataSync_OperationByTag = {
    1: BizAIMetadataSync_Operation.serverEvent,
    0: BizAIMetadataSync_Operation.notSet
  };
  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'BizAIMetadataSync',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufsAICommon'),
      createEmptyInstance: BizAIMetadataSync.$_createMessage)
    ..oo(0, [1])
    ..aOM<BizAIMetadataSync_ServerEvent>(
        1, _omitFieldNames ? '' : 'serverEvent',
        protoName: 'serverEvent',
        subBuilder: BizAIMetadataSync_ServerEvent.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BizAIMetadataSync clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BizAIMetadataSync copyWith(void Function(BizAIMetadataSync) updates) =>
      super.copyWith((message) => updates(message as BizAIMetadataSync))
          as BizAIMetadataSync;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use BizAIMetadataSync() / BizAIMetadataSync.new instead')
  static BizAIMetadataSync create() => BizAIMetadataSync._();
  static $pb.GeneratedMessage $_createMessage() => BizAIMetadataSync._();
  @$core.override
  BizAIMetadataSync createEmptyInstance() => BizAIMetadataSync._();
  @$core.pragma('dart2js:noInline')
  static BizAIMetadataSync getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<BizAIMetadataSync>(
          BizAIMetadataSync.$_createMessage);
  static BizAIMetadataSync? _defaultInstance;

  @$pb.TagNumber(1)
  BizAIMetadataSync_Operation whichOperation() =>
      _BizAIMetadataSync_OperationByTag[$_whichOneof(0)]!;
  @$pb.TagNumber(1)
  void clearOperation() => $_clearField($_whichOneof(0));

  @$pb.TagNumber(1)
  BizAIMetadataSync_ServerEvent get serverEvent => $_getN(0);
  @$pb.TagNumber(1)
  set serverEvent(BizAIMetadataSync_ServerEvent value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasServerEvent() => $_has(0);
  @$pb.TagNumber(1)
  void clearServerEvent() => $_clearField(1);
  @$pb.TagNumber(1)
  BizAIMetadataSync_ServerEvent ensureServerEvent() => $_ensure(0);
}

class BotSuggestedPromptMetadata extends $pb.GeneratedMessage {
  factory BotSuggestedPromptMetadata({
    $core.Iterable<$core.String>? suggestedPrompts,
    $core.int? selectedPromptIndex,
    BotPromptSuggestions? promptSuggestions,
    $core.String? selectedPromptID,
  }) {
    final result = BotSuggestedPromptMetadata._();
    if (suggestedPrompts != null)
      result.suggestedPrompts.addAll(suggestedPrompts);
    if (selectedPromptIndex != null)
      result.selectedPromptIndex = selectedPromptIndex;
    if (promptSuggestions != null) result.promptSuggestions = promptSuggestions;
    if (selectedPromptID != null) result.selectedPromptID = selectedPromptID;
    return result;
  }

  BotSuggestedPromptMetadata._();

  factory BotSuggestedPromptMetadata.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BotSuggestedPromptMetadata()..mergeFromBuffer(data, registry);
  factory BotSuggestedPromptMetadata.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BotSuggestedPromptMetadata()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'BotSuggestedPromptMetadata',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufsAICommon'),
      createEmptyInstance: BotSuggestedPromptMetadata.$_createMessage)
    ..pPS(1, _omitFieldNames ? '' : 'suggestedPrompts',
        protoName: 'suggestedPrompts')
    ..aI(2, _omitFieldNames ? '' : 'selectedPromptIndex',
        protoName: 'selectedPromptIndex', fieldType: $pb.PbFieldType.OU3)
    ..aOM<BotPromptSuggestions>(3, _omitFieldNames ? '' : 'promptSuggestions',
        protoName: 'promptSuggestions',
        subBuilder: BotPromptSuggestions.$_createMessage)
    ..aOS(4, _omitFieldNames ? '' : 'selectedPromptID',
        protoName: 'selectedPromptID')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BotSuggestedPromptMetadata clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BotSuggestedPromptMetadata copyWith(
          void Function(BotSuggestedPromptMetadata) updates) =>
      super.copyWith(
              (message) => updates(message as BotSuggestedPromptMetadata))
          as BotSuggestedPromptMetadata;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use BotSuggestedPromptMetadata() / BotSuggestedPromptMetadata.new instead')
  static BotSuggestedPromptMetadata create() => BotSuggestedPromptMetadata._();
  static $pb.GeneratedMessage $_createMessage() =>
      BotSuggestedPromptMetadata._();
  @$core.override
  BotSuggestedPromptMetadata createEmptyInstance() =>
      BotSuggestedPromptMetadata._();
  @$core.pragma('dart2js:noInline')
  static BotSuggestedPromptMetadata getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<BotSuggestedPromptMetadata>(
          BotSuggestedPromptMetadata.$_createMessage);
  static BotSuggestedPromptMetadata? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<$core.String> get suggestedPrompts => $_getList(0);

  @$pb.TagNumber(2)
  $core.int get selectedPromptIndex => $_getIZ(1);
  @$pb.TagNumber(2)
  set selectedPromptIndex($core.int value) => $_setUnsignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasSelectedPromptIndex() => $_has(1);
  @$pb.TagNumber(2)
  void clearSelectedPromptIndex() => $_clearField(2);

  @$pb.TagNumber(3)
  BotPromptSuggestions get promptSuggestions => $_getN(2);
  @$pb.TagNumber(3)
  set promptSuggestions(BotPromptSuggestions value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasPromptSuggestions() => $_has(2);
  @$pb.TagNumber(3)
  void clearPromptSuggestions() => $_clearField(3);
  @$pb.TagNumber(3)
  BotPromptSuggestions ensurePromptSuggestions() => $_ensure(2);

  @$pb.TagNumber(4)
  $core.String get selectedPromptID => $_getSZ(3);
  @$pb.TagNumber(4)
  set selectedPromptID($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasSelectedPromptID() => $_has(3);
  @$pb.TagNumber(4)
  void clearSelectedPromptID() => $_clearField(4);
}

class BotPromptSuggestions extends $pb.GeneratedMessage {
  factory BotPromptSuggestions({
    $core.Iterable<BotPromptSuggestion>? suggestions,
  }) {
    final result = BotPromptSuggestions._();
    if (suggestions != null) result.suggestions.addAll(suggestions);
    return result;
  }

  BotPromptSuggestions._();

  factory BotPromptSuggestions.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BotPromptSuggestions()..mergeFromBuffer(data, registry);
  factory BotPromptSuggestions.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BotPromptSuggestions()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'BotPromptSuggestions',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufsAICommon'),
      createEmptyInstance: BotPromptSuggestions.$_createMessage)
    ..pPM<BotPromptSuggestion>(1, _omitFieldNames ? '' : 'suggestions',
        subBuilder: BotPromptSuggestion.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BotPromptSuggestions clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BotPromptSuggestions copyWith(void Function(BotPromptSuggestions) updates) =>
      super.copyWith((message) => updates(message as BotPromptSuggestions))
          as BotPromptSuggestions;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use BotPromptSuggestions() / BotPromptSuggestions.new instead')
  static BotPromptSuggestions create() => BotPromptSuggestions._();
  static $pb.GeneratedMessage $_createMessage() => BotPromptSuggestions._();
  @$core.override
  BotPromptSuggestions createEmptyInstance() => BotPromptSuggestions._();
  @$core.pragma('dart2js:noInline')
  static BotPromptSuggestions getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<BotPromptSuggestions>(
          BotPromptSuggestions.$_createMessage);
  static BotPromptSuggestions? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<BotPromptSuggestion> get suggestions => $_getList(0);
}

class BotPromptSuggestion extends $pb.GeneratedMessage {
  factory BotPromptSuggestion({
    $core.String? prompt,
    $core.String? promptID,
  }) {
    final result = BotPromptSuggestion._();
    if (prompt != null) result.prompt = prompt;
    if (promptID != null) result.promptID = promptID;
    return result;
  }

  BotPromptSuggestion._();

  factory BotPromptSuggestion.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BotPromptSuggestion()..mergeFromBuffer(data, registry);
  factory BotPromptSuggestion.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BotPromptSuggestion()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'BotPromptSuggestion',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufsAICommon'),
      createEmptyInstance: BotPromptSuggestion.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'prompt')
    ..aOS(2, _omitFieldNames ? '' : 'promptID', protoName: 'promptID')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BotPromptSuggestion clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BotPromptSuggestion copyWith(void Function(BotPromptSuggestion) updates) =>
      super.copyWith((message) => updates(message as BotPromptSuggestion))
          as BotPromptSuggestion;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core
      .Deprecated('Use BotPromptSuggestion() / BotPromptSuggestion.new instead')
  static BotPromptSuggestion create() => BotPromptSuggestion._();
  static $pb.GeneratedMessage $_createMessage() => BotPromptSuggestion._();
  @$core.override
  BotPromptSuggestion createEmptyInstance() => BotPromptSuggestion._();
  @$core.pragma('dart2js:noInline')
  static BotPromptSuggestion getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<BotPromptSuggestion>(
          BotPromptSuggestion.$_createMessage);
  static BotPromptSuggestion? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get prompt => $_getSZ(0);
  @$pb.TagNumber(1)
  set prompt($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasPrompt() => $_has(0);
  @$pb.TagNumber(1)
  void clearPrompt() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get promptID => $_getSZ(1);
  @$pb.TagNumber(2)
  set promptID($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasPromptID() => $_has(1);
  @$pb.TagNumber(2)
  void clearPromptID() => $_clearField(2);
}

class BotLinkedAccountsMetadata extends $pb.GeneratedMessage {
  factory BotLinkedAccountsMetadata({
    $core.Iterable<BotLinkedAccount>? accounts,
    $core.List<$core.int>? acAuthTokens,
    $core.int? acErrorCode,
  }) {
    final result = BotLinkedAccountsMetadata._();
    if (accounts != null) result.accounts.addAll(accounts);
    if (acAuthTokens != null) result.acAuthTokens = acAuthTokens;
    if (acErrorCode != null) result.acErrorCode = acErrorCode;
    return result;
  }

  BotLinkedAccountsMetadata._();

  factory BotLinkedAccountsMetadata.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BotLinkedAccountsMetadata()..mergeFromBuffer(data, registry);
  factory BotLinkedAccountsMetadata.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BotLinkedAccountsMetadata()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'BotLinkedAccountsMetadata',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufsAICommon'),
      createEmptyInstance: BotLinkedAccountsMetadata.$_createMessage)
    ..pPM<BotLinkedAccount>(1, _omitFieldNames ? '' : 'accounts',
        subBuilder: BotLinkedAccount.$_createMessage)
    ..a<$core.List<$core.int>>(
        2, _omitFieldNames ? '' : 'acAuthTokens', $pb.PbFieldType.OY,
        protoName: 'acAuthTokens')
    ..aI(3, _omitFieldNames ? '' : 'acErrorCode', protoName: 'acErrorCode')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BotLinkedAccountsMetadata clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BotLinkedAccountsMetadata copyWith(
          void Function(BotLinkedAccountsMetadata) updates) =>
      super.copyWith((message) => updates(message as BotLinkedAccountsMetadata))
          as BotLinkedAccountsMetadata;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use BotLinkedAccountsMetadata() / BotLinkedAccountsMetadata.new instead')
  static BotLinkedAccountsMetadata create() => BotLinkedAccountsMetadata._();
  static $pb.GeneratedMessage $_createMessage() =>
      BotLinkedAccountsMetadata._();
  @$core.override
  BotLinkedAccountsMetadata createEmptyInstance() =>
      BotLinkedAccountsMetadata._();
  @$core.pragma('dart2js:noInline')
  static BotLinkedAccountsMetadata getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<BotLinkedAccountsMetadata>(
          BotLinkedAccountsMetadata.$_createMessage);
  static BotLinkedAccountsMetadata? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<BotLinkedAccount> get accounts => $_getList(0);

  @$pb.TagNumber(2)
  $core.List<$core.int> get acAuthTokens => $_getN(1);
  @$pb.TagNumber(2)
  set acAuthTokens($core.List<$core.int> value) => $_setBytes(1, value);
  @$pb.TagNumber(2)
  $core.bool hasAcAuthTokens() => $_has(1);
  @$pb.TagNumber(2)
  void clearAcAuthTokens() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.int get acErrorCode => $_getIZ(2);
  @$pb.TagNumber(3)
  set acErrorCode($core.int value) => $_setSignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasAcErrorCode() => $_has(2);
  @$pb.TagNumber(3)
  void clearAcErrorCode() => $_clearField(3);
}

class BotMemoryMetadata extends $pb.GeneratedMessage {
  factory BotMemoryMetadata({
    $core.Iterable<BotMemoryFact>? addedFacts,
    $core.Iterable<BotMemoryFact>? removedFacts,
    $core.String? disclaimer,
  }) {
    final result = BotMemoryMetadata._();
    if (addedFacts != null) result.addedFacts.addAll(addedFacts);
    if (removedFacts != null) result.removedFacts.addAll(removedFacts);
    if (disclaimer != null) result.disclaimer = disclaimer;
    return result;
  }

  BotMemoryMetadata._();

  factory BotMemoryMetadata.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BotMemoryMetadata()..mergeFromBuffer(data, registry);
  factory BotMemoryMetadata.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BotMemoryMetadata()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'BotMemoryMetadata',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufsAICommon'),
      createEmptyInstance: BotMemoryMetadata.$_createMessage)
    ..pPM<BotMemoryFact>(1, _omitFieldNames ? '' : 'addedFacts',
        protoName: 'addedFacts', subBuilder: BotMemoryFact.$_createMessage)
    ..pPM<BotMemoryFact>(2, _omitFieldNames ? '' : 'removedFacts',
        protoName: 'removedFacts', subBuilder: BotMemoryFact.$_createMessage)
    ..aOS(3, _omitFieldNames ? '' : 'disclaimer')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BotMemoryMetadata clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BotMemoryMetadata copyWith(void Function(BotMemoryMetadata) updates) =>
      super.copyWith((message) => updates(message as BotMemoryMetadata))
          as BotMemoryMetadata;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use BotMemoryMetadata() / BotMemoryMetadata.new instead')
  static BotMemoryMetadata create() => BotMemoryMetadata._();
  static $pb.GeneratedMessage $_createMessage() => BotMemoryMetadata._();
  @$core.override
  BotMemoryMetadata createEmptyInstance() => BotMemoryMetadata._();
  @$core.pragma('dart2js:noInline')
  static BotMemoryMetadata getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<BotMemoryMetadata>(
          BotMemoryMetadata.$_createMessage);
  static BotMemoryMetadata? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<BotMemoryFact> get addedFacts => $_getList(0);

  @$pb.TagNumber(2)
  $pb.PbList<BotMemoryFact> get removedFacts => $_getList(1);

  @$pb.TagNumber(3)
  $core.String get disclaimer => $_getSZ(2);
  @$pb.TagNumber(3)
  set disclaimer($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasDisclaimer() => $_has(2);
  @$pb.TagNumber(3)
  void clearDisclaimer() => $_clearField(3);
}

class BotMemoryFact extends $pb.GeneratedMessage {
  factory BotMemoryFact({
    $core.String? fact,
    $core.String? factID,
  }) {
    final result = BotMemoryFact._();
    if (fact != null) result.fact = fact;
    if (factID != null) result.factID = factID;
    return result;
  }

  BotMemoryFact._();

  factory BotMemoryFact.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BotMemoryFact()..mergeFromBuffer(data, registry);
  factory BotMemoryFact.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BotMemoryFact()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'BotMemoryFact',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufsAICommon'),
      createEmptyInstance: BotMemoryFact.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'fact')
    ..aOS(2, _omitFieldNames ? '' : 'factID', protoName: 'factID')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BotMemoryFact clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BotMemoryFact copyWith(void Function(BotMemoryFact) updates) =>
      super.copyWith((message) => updates(message as BotMemoryFact))
          as BotMemoryFact;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use BotMemoryFact() / BotMemoryFact.new instead')
  static BotMemoryFact create() => BotMemoryFact._();
  static $pb.GeneratedMessage $_createMessage() => BotMemoryFact._();
  @$core.override
  BotMemoryFact createEmptyInstance() => BotMemoryFact._();
  @$core.pragma('dart2js:noInline')
  static BotMemoryFact getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<BotMemoryFact>(
          BotMemoryFact.$_createMessage);
  static BotMemoryFact? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get fact => $_getSZ(0);
  @$pb.TagNumber(1)
  set fact($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasFact() => $_has(0);
  @$pb.TagNumber(1)
  void clearFact() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get factID => $_getSZ(1);
  @$pb.TagNumber(2)
  set factID($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasFactID() => $_has(1);
  @$pb.TagNumber(2)
  void clearFactID() => $_clearField(2);
}

class BotSignatureVerificationMetadata extends $pb.GeneratedMessage {
  factory BotSignatureVerificationMetadata({
    $core.Iterable<BotSignatureVerificationUseCaseProof>? proofs,
  }) {
    final result = BotSignatureVerificationMetadata._();
    if (proofs != null) result.proofs.addAll(proofs);
    return result;
  }

  BotSignatureVerificationMetadata._();

  factory BotSignatureVerificationMetadata.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BotSignatureVerificationMetadata()..mergeFromBuffer(data, registry);
  factory BotSignatureVerificationMetadata.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BotSignatureVerificationMetadata()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'BotSignatureVerificationMetadata',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufsAICommon'),
      createEmptyInstance: BotSignatureVerificationMetadata.$_createMessage)
    ..pPM<BotSignatureVerificationUseCaseProof>(
        1, _omitFieldNames ? '' : 'proofs',
        subBuilder: BotSignatureVerificationUseCaseProof.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BotSignatureVerificationMetadata clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BotSignatureVerificationMetadata copyWith(
          void Function(BotSignatureVerificationMetadata) updates) =>
      super.copyWith(
              (message) => updates(message as BotSignatureVerificationMetadata))
          as BotSignatureVerificationMetadata;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use BotSignatureVerificationMetadata() / BotSignatureVerificationMetadata.new instead')
  static BotSignatureVerificationMetadata create() =>
      BotSignatureVerificationMetadata._();
  static $pb.GeneratedMessage $_createMessage() =>
      BotSignatureVerificationMetadata._();
  @$core.override
  BotSignatureVerificationMetadata createEmptyInstance() =>
      BotSignatureVerificationMetadata._();
  @$core.pragma('dart2js:noInline')
  static BotSignatureVerificationMetadata getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<BotSignatureVerificationMetadata>(
          BotSignatureVerificationMetadata.$_createMessage);
  static BotSignatureVerificationMetadata? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<BotSignatureVerificationUseCaseProof> get proofs => $_getList(0);
}

class BotRenderingMetadata_Keyword extends $pb.GeneratedMessage {
  factory BotRenderingMetadata_Keyword({
    $core.String? value,
    $core.Iterable<$core.String>? associatedPrompts,
  }) {
    final result = BotRenderingMetadata_Keyword._();
    if (value != null) result.value = value;
    if (associatedPrompts != null)
      result.associatedPrompts.addAll(associatedPrompts);
    return result;
  }

  BotRenderingMetadata_Keyword._();

  factory BotRenderingMetadata_Keyword.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BotRenderingMetadata_Keyword()..mergeFromBuffer(data, registry);
  factory BotRenderingMetadata_Keyword.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BotRenderingMetadata_Keyword()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'BotRenderingMetadata.Keyword',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufsAICommon'),
      createEmptyInstance: BotRenderingMetadata_Keyword.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'value')
    ..pPS(2, _omitFieldNames ? '' : 'associatedPrompts',
        protoName: 'associatedPrompts')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BotRenderingMetadata_Keyword clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BotRenderingMetadata_Keyword copyWith(
          void Function(BotRenderingMetadata_Keyword) updates) =>
      super.copyWith(
              (message) => updates(message as BotRenderingMetadata_Keyword))
          as BotRenderingMetadata_Keyword;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use BotRenderingMetadata_Keyword() / BotRenderingMetadata_Keyword.new instead')
  static BotRenderingMetadata_Keyword create() =>
      BotRenderingMetadata_Keyword._();
  static $pb.GeneratedMessage $_createMessage() =>
      BotRenderingMetadata_Keyword._();
  @$core.override
  BotRenderingMetadata_Keyword createEmptyInstance() =>
      BotRenderingMetadata_Keyword._();
  @$core.pragma('dart2js:noInline')
  static BotRenderingMetadata_Keyword getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<BotRenderingMetadata_Keyword>(
          BotRenderingMetadata_Keyword.$_createMessage);
  static BotRenderingMetadata_Keyword? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get value => $_getSZ(0);
  @$pb.TagNumber(1)
  set value($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasValue() => $_has(0);
  @$pb.TagNumber(1)
  void clearValue() => $_clearField(1);

  @$pb.TagNumber(2)
  $pb.PbList<$core.String> get associatedPrompts => $_getList(1);
}

class BotRenderingMetadata extends $pb.GeneratedMessage {
  factory BotRenderingMetadata({
    $core.Iterable<BotRenderingMetadata_Keyword>? keywords,
  }) {
    final result = BotRenderingMetadata._();
    if (keywords != null) result.keywords.addAll(keywords);
    return result;
  }

  BotRenderingMetadata._();

  factory BotRenderingMetadata.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BotRenderingMetadata()..mergeFromBuffer(data, registry);
  factory BotRenderingMetadata.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BotRenderingMetadata()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'BotRenderingMetadata',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufsAICommon'),
      createEmptyInstance: BotRenderingMetadata.$_createMessage)
    ..pPM<BotRenderingMetadata_Keyword>(1, _omitFieldNames ? '' : 'keywords',
        subBuilder: BotRenderingMetadata_Keyword.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BotRenderingMetadata clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BotRenderingMetadata copyWith(void Function(BotRenderingMetadata) updates) =>
      super.copyWith((message) => updates(message as BotRenderingMetadata))
          as BotRenderingMetadata;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use BotRenderingMetadata() / BotRenderingMetadata.new instead')
  static BotRenderingMetadata create() => BotRenderingMetadata._();
  static $pb.GeneratedMessage $_createMessage() => BotRenderingMetadata._();
  @$core.override
  BotRenderingMetadata createEmptyInstance() => BotRenderingMetadata._();
  @$core.pragma('dart2js:noInline')
  static BotRenderingMetadata getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<BotRenderingMetadata>(
          BotRenderingMetadata.$_createMessage);
  static BotRenderingMetadata? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<BotRenderingMetadata_Keyword> get keywords => $_getList(0);
}

class BotMetricsMetadata extends $pb.GeneratedMessage {
  factory BotMetricsMetadata({
    $core.String? destinationID,
    BotMetricsEntryPoint? destinationEntryPoint,
    BotMetricsThreadEntryPoint? threadOrigin,
  }) {
    final result = BotMetricsMetadata._();
    if (destinationID != null) result.destinationID = destinationID;
    if (destinationEntryPoint != null)
      result.destinationEntryPoint = destinationEntryPoint;
    if (threadOrigin != null) result.threadOrigin = threadOrigin;
    return result;
  }

  BotMetricsMetadata._();

  factory BotMetricsMetadata.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BotMetricsMetadata()..mergeFromBuffer(data, registry);
  factory BotMetricsMetadata.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BotMetricsMetadata()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'BotMetricsMetadata',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufsAICommon'),
      createEmptyInstance: BotMetricsMetadata.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'destinationID', protoName: 'destinationID')
    ..aE<BotMetricsEntryPoint>(
        2, _omitFieldNames ? '' : 'destinationEntryPoint',
        protoName: 'destinationEntryPoint',
        enumValues: BotMetricsEntryPoint.values)
    ..aE<BotMetricsThreadEntryPoint>(3, _omitFieldNames ? '' : 'threadOrigin',
        protoName: 'threadOrigin',
        enumValues: BotMetricsThreadEntryPoint.values)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BotMetricsMetadata clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BotMetricsMetadata copyWith(void Function(BotMetricsMetadata) updates) =>
      super.copyWith((message) => updates(message as BotMetricsMetadata))
          as BotMetricsMetadata;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use BotMetricsMetadata() / BotMetricsMetadata.new instead')
  static BotMetricsMetadata create() => BotMetricsMetadata._();
  static $pb.GeneratedMessage $_createMessage() => BotMetricsMetadata._();
  @$core.override
  BotMetricsMetadata createEmptyInstance() => BotMetricsMetadata._();
  @$core.pragma('dart2js:noInline')
  static BotMetricsMetadata getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<BotMetricsMetadata>(
          BotMetricsMetadata.$_createMessage);
  static BotMetricsMetadata? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get destinationID => $_getSZ(0);
  @$pb.TagNumber(1)
  set destinationID($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasDestinationID() => $_has(0);
  @$pb.TagNumber(1)
  void clearDestinationID() => $_clearField(1);

  @$pb.TagNumber(2)
  BotMetricsEntryPoint get destinationEntryPoint => $_getN(1);
  @$pb.TagNumber(2)
  set destinationEntryPoint(BotMetricsEntryPoint value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasDestinationEntryPoint() => $_has(1);
  @$pb.TagNumber(2)
  void clearDestinationEntryPoint() => $_clearField(2);

  @$pb.TagNumber(3)
  BotMetricsThreadEntryPoint get threadOrigin => $_getN(2);
  @$pb.TagNumber(3)
  set threadOrigin(BotMetricsThreadEntryPoint value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasThreadOrigin() => $_has(2);
  @$pb.TagNumber(3)
  void clearThreadOrigin() => $_clearField(3);
}

class BotSessionMetadata extends $pb.GeneratedMessage {
  factory BotSessionMetadata({
    $core.String? sessionID,
    BotSessionSource? sessionSource,
  }) {
    final result = BotSessionMetadata._();
    if (sessionID != null) result.sessionID = sessionID;
    if (sessionSource != null) result.sessionSource = sessionSource;
    return result;
  }

  BotSessionMetadata._();

  factory BotSessionMetadata.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BotSessionMetadata()..mergeFromBuffer(data, registry);
  factory BotSessionMetadata.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BotSessionMetadata()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'BotSessionMetadata',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufsAICommon'),
      createEmptyInstance: BotSessionMetadata.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'sessionID', protoName: 'sessionID')
    ..aE<BotSessionSource>(2, _omitFieldNames ? '' : 'sessionSource',
        protoName: 'sessionSource', enumValues: BotSessionSource.values)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BotSessionMetadata clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BotSessionMetadata copyWith(void Function(BotSessionMetadata) updates) =>
      super.copyWith((message) => updates(message as BotSessionMetadata))
          as BotSessionMetadata;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use BotSessionMetadata() / BotSessionMetadata.new instead')
  static BotSessionMetadata create() => BotSessionMetadata._();
  static $pb.GeneratedMessage $_createMessage() => BotSessionMetadata._();
  @$core.override
  BotSessionMetadata createEmptyInstance() => BotSessionMetadata._();
  @$core.pragma('dart2js:noInline')
  static BotSessionMetadata getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<BotSessionMetadata>(
          BotSessionMetadata.$_createMessage);
  static BotSessionMetadata? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get sessionID => $_getSZ(0);
  @$pb.TagNumber(1)
  set sessionID($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSessionID() => $_has(0);
  @$pb.TagNumber(1)
  void clearSessionID() => $_clearField(1);

  @$pb.TagNumber(2)
  BotSessionSource get sessionSource => $_getN(1);
  @$pb.TagNumber(2)
  set sessionSource(BotSessionSource value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasSessionSource() => $_has(1);
  @$pb.TagNumber(2)
  void clearSessionSource() => $_clearField(2);
}

class BotMemuMetadata extends $pb.GeneratedMessage {
  factory BotMemuMetadata({
    $core.Iterable<BotMediaMetadata>? faceImages,
  }) {
    final result = BotMemuMetadata._();
    if (faceImages != null) result.faceImages.addAll(faceImages);
    return result;
  }

  BotMemuMetadata._();

  factory BotMemuMetadata.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BotMemuMetadata()..mergeFromBuffer(data, registry);
  factory BotMemuMetadata.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BotMemuMetadata()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'BotMemuMetadata',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufsAICommon'),
      createEmptyInstance: BotMemuMetadata.$_createMessage)
    ..pPM<BotMediaMetadata>(1, _omitFieldNames ? '' : 'faceImages',
        protoName: 'faceImages', subBuilder: BotMediaMetadata.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BotMemuMetadata clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BotMemuMetadata copyWith(void Function(BotMemuMetadata) updates) =>
      super.copyWith((message) => updates(message as BotMemuMetadata))
          as BotMemuMetadata;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use BotMemuMetadata() / BotMemuMetadata.new instead')
  static BotMemuMetadata create() => BotMemuMetadata._();
  static $pb.GeneratedMessage $_createMessage() => BotMemuMetadata._();
  @$core.override
  BotMemuMetadata createEmptyInstance() => BotMemuMetadata._();
  @$core.pragma('dart2js:noInline')
  static BotMemuMetadata getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<BotMemuMetadata>(
          BotMemuMetadata.$_createMessage);
  static BotMemuMetadata? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<BotMediaMetadata> get faceImages => $_getList(0);
}

class InThreadSurveyMetadata_InThreadSurveyPrivacyStatementPart
    extends $pb.GeneratedMessage {
  factory InThreadSurveyMetadata_InThreadSurveyPrivacyStatementPart({
    $core.String? text,
    $core.String? uRL,
  }) {
    final result =
        InThreadSurveyMetadata_InThreadSurveyPrivacyStatementPart._();
    if (text != null) result.text = text;
    if (uRL != null) result.uRL = uRL;
    return result;
  }

  InThreadSurveyMetadata_InThreadSurveyPrivacyStatementPart._();

  factory InThreadSurveyMetadata_InThreadSurveyPrivacyStatementPart.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      InThreadSurveyMetadata_InThreadSurveyPrivacyStatementPart()
        ..mergeFromBuffer(data, registry);
  factory InThreadSurveyMetadata_InThreadSurveyPrivacyStatementPart.fromJson(
          $core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      InThreadSurveyMetadata_InThreadSurveyPrivacyStatementPart()
        ..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames
          ? ''
          : 'InThreadSurveyMetadata.InThreadSurveyPrivacyStatementPart',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufsAICommon'),
      createEmptyInstance:
          InThreadSurveyMetadata_InThreadSurveyPrivacyStatementPart
              .$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'text')
    ..aOS(2, _omitFieldNames ? '' : 'URL', protoName: 'URL')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  InThreadSurveyMetadata_InThreadSurveyPrivacyStatementPart clone() =>
      deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  InThreadSurveyMetadata_InThreadSurveyPrivacyStatementPart copyWith(
          void Function(
                  InThreadSurveyMetadata_InThreadSurveyPrivacyStatementPart)
              updates) =>
      super.copyWith((message) => updates(message
              as InThreadSurveyMetadata_InThreadSurveyPrivacyStatementPart))
          as InThreadSurveyMetadata_InThreadSurveyPrivacyStatementPart;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use InThreadSurveyMetadata_InThreadSurveyPrivacyStatementPart() / InThreadSurveyMetadata_InThreadSurveyPrivacyStatementPart.new instead')
  static InThreadSurveyMetadata_InThreadSurveyPrivacyStatementPart create() =>
      InThreadSurveyMetadata_InThreadSurveyPrivacyStatementPart._();
  static $pb.GeneratedMessage $_createMessage() =>
      InThreadSurveyMetadata_InThreadSurveyPrivacyStatementPart._();
  @$core.override
  InThreadSurveyMetadata_InThreadSurveyPrivacyStatementPart
      createEmptyInstance() =>
          InThreadSurveyMetadata_InThreadSurveyPrivacyStatementPart._();
  @$core.pragma('dart2js:noInline')
  static InThreadSurveyMetadata_InThreadSurveyPrivacyStatementPart
      getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<
              InThreadSurveyMetadata_InThreadSurveyPrivacyStatementPart>(
          InThreadSurveyMetadata_InThreadSurveyPrivacyStatementPart
              .$_createMessage);
  static InThreadSurveyMetadata_InThreadSurveyPrivacyStatementPart?
      _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get text => $_getSZ(0);
  @$pb.TagNumber(1)
  set text($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasText() => $_has(0);
  @$pb.TagNumber(1)
  void clearText() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get uRL => $_getSZ(1);
  @$pb.TagNumber(2)
  set uRL($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasURL() => $_has(1);
  @$pb.TagNumber(2)
  void clearURL() => $_clearField(2);
}

class InThreadSurveyMetadata_InThreadSurveyOption extends $pb.GeneratedMessage {
  factory InThreadSurveyMetadata_InThreadSurveyOption({
    $core.String? stringValue,
    $core.int? numericValue,
    $core.String? textTranslated,
  }) {
    final result = InThreadSurveyMetadata_InThreadSurveyOption._();
    if (stringValue != null) result.stringValue = stringValue;
    if (numericValue != null) result.numericValue = numericValue;
    if (textTranslated != null) result.textTranslated = textTranslated;
    return result;
  }

  InThreadSurveyMetadata_InThreadSurveyOption._();

  factory InThreadSurveyMetadata_InThreadSurveyOption.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      InThreadSurveyMetadata_InThreadSurveyOption()
        ..mergeFromBuffer(data, registry);
  factory InThreadSurveyMetadata_InThreadSurveyOption.fromJson(
          $core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      InThreadSurveyMetadata_InThreadSurveyOption()
        ..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'InThreadSurveyMetadata.InThreadSurveyOption',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufsAICommon'),
      createEmptyInstance:
          InThreadSurveyMetadata_InThreadSurveyOption.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'stringValue', protoName: 'stringValue')
    ..aI(2, _omitFieldNames ? '' : 'numericValue',
        protoName: 'numericValue', fieldType: $pb.PbFieldType.OU3)
    ..aOS(3, _omitFieldNames ? '' : 'textTranslated',
        protoName: 'textTranslated')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  InThreadSurveyMetadata_InThreadSurveyOption clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  InThreadSurveyMetadata_InThreadSurveyOption copyWith(
          void Function(InThreadSurveyMetadata_InThreadSurveyOption) updates) =>
      super.copyWith((message) =>
              updates(message as InThreadSurveyMetadata_InThreadSurveyOption))
          as InThreadSurveyMetadata_InThreadSurveyOption;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use InThreadSurveyMetadata_InThreadSurveyOption() / InThreadSurveyMetadata_InThreadSurveyOption.new instead')
  static InThreadSurveyMetadata_InThreadSurveyOption create() =>
      InThreadSurveyMetadata_InThreadSurveyOption._();
  static $pb.GeneratedMessage $_createMessage() =>
      InThreadSurveyMetadata_InThreadSurveyOption._();
  @$core.override
  InThreadSurveyMetadata_InThreadSurveyOption createEmptyInstance() =>
      InThreadSurveyMetadata_InThreadSurveyOption._();
  @$core.pragma('dart2js:noInline')
  static InThreadSurveyMetadata_InThreadSurveyOption getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<
              InThreadSurveyMetadata_InThreadSurveyOption>(
          InThreadSurveyMetadata_InThreadSurveyOption.$_createMessage);
  static InThreadSurveyMetadata_InThreadSurveyOption? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get stringValue => $_getSZ(0);
  @$pb.TagNumber(1)
  set stringValue($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasStringValue() => $_has(0);
  @$pb.TagNumber(1)
  void clearStringValue() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get numericValue => $_getIZ(1);
  @$pb.TagNumber(2)
  set numericValue($core.int value) => $_setUnsignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasNumericValue() => $_has(1);
  @$pb.TagNumber(2)
  void clearNumericValue() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get textTranslated => $_getSZ(2);
  @$pb.TagNumber(3)
  set textTranslated($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasTextTranslated() => $_has(2);
  @$pb.TagNumber(3)
  void clearTextTranslated() => $_clearField(3);
}

class InThreadSurveyMetadata_InThreadSurveyQuestion
    extends $pb.GeneratedMessage {
  factory InThreadSurveyMetadata_InThreadSurveyQuestion({
    $core.String? questionText,
    $core.String? questionID,
    $core.Iterable<InThreadSurveyMetadata_InThreadSurveyOption>?
        questionOptions,
  }) {
    final result = InThreadSurveyMetadata_InThreadSurveyQuestion._();
    if (questionText != null) result.questionText = questionText;
    if (questionID != null) result.questionID = questionID;
    if (questionOptions != null) result.questionOptions.addAll(questionOptions);
    return result;
  }

  InThreadSurveyMetadata_InThreadSurveyQuestion._();

  factory InThreadSurveyMetadata_InThreadSurveyQuestion.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      InThreadSurveyMetadata_InThreadSurveyQuestion()
        ..mergeFromBuffer(data, registry);
  factory InThreadSurveyMetadata_InThreadSurveyQuestion.fromJson(
          $core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      InThreadSurveyMetadata_InThreadSurveyQuestion()
        ..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'InThreadSurveyMetadata.InThreadSurveyQuestion',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufsAICommon'),
      createEmptyInstance:
          InThreadSurveyMetadata_InThreadSurveyQuestion.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'questionText', protoName: 'questionText')
    ..aOS(2, _omitFieldNames ? '' : 'questionID', protoName: 'questionID')
    ..pPM<InThreadSurveyMetadata_InThreadSurveyOption>(
        3, _omitFieldNames ? '' : 'questionOptions',
        protoName: 'questionOptions',
        subBuilder: InThreadSurveyMetadata_InThreadSurveyOption.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  InThreadSurveyMetadata_InThreadSurveyQuestion clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  InThreadSurveyMetadata_InThreadSurveyQuestion copyWith(
          void Function(InThreadSurveyMetadata_InThreadSurveyQuestion)
              updates) =>
      super.copyWith((message) =>
              updates(message as InThreadSurveyMetadata_InThreadSurveyQuestion))
          as InThreadSurveyMetadata_InThreadSurveyQuestion;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use InThreadSurveyMetadata_InThreadSurveyQuestion() / InThreadSurveyMetadata_InThreadSurveyQuestion.new instead')
  static InThreadSurveyMetadata_InThreadSurveyQuestion create() =>
      InThreadSurveyMetadata_InThreadSurveyQuestion._();
  static $pb.GeneratedMessage $_createMessage() =>
      InThreadSurveyMetadata_InThreadSurveyQuestion._();
  @$core.override
  InThreadSurveyMetadata_InThreadSurveyQuestion createEmptyInstance() =>
      InThreadSurveyMetadata_InThreadSurveyQuestion._();
  @$core.pragma('dart2js:noInline')
  static InThreadSurveyMetadata_InThreadSurveyQuestion getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<
              InThreadSurveyMetadata_InThreadSurveyQuestion>(
          InThreadSurveyMetadata_InThreadSurveyQuestion.$_createMessage);
  static InThreadSurveyMetadata_InThreadSurveyQuestion? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get questionText => $_getSZ(0);
  @$pb.TagNumber(1)
  set questionText($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasQuestionText() => $_has(0);
  @$pb.TagNumber(1)
  void clearQuestionText() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get questionID => $_getSZ(1);
  @$pb.TagNumber(2)
  set questionID($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasQuestionID() => $_has(1);
  @$pb.TagNumber(2)
  void clearQuestionID() => $_clearField(2);

  @$pb.TagNumber(3)
  $pb.PbList<InThreadSurveyMetadata_InThreadSurveyOption> get questionOptions =>
      $_getList(2);
}

class InThreadSurveyMetadata extends $pb.GeneratedMessage {
  factory InThreadSurveyMetadata({
    $core.String? tessaSessionID,
    $core.String? simonSessionID,
    $core.String? simonSurveyID,
    $core.String? tessaRootID,
    $core.String? requestID,
    $core.String? tessaEvent,
    $core.String? invitationHeaderText,
    $core.String? invitationBodyText,
    $core.String? invitationCtaText,
    $core.String? invitationCtaURL,
    $core.String? surveyTitle,
    $core.Iterable<InThreadSurveyMetadata_InThreadSurveyQuestion>? questions,
    $core.String? surveyContinueButtonText,
    $core.String? surveySubmitButtonText,
    $core.String? privacyStatementFull,
    $core.Iterable<InThreadSurveyMetadata_InThreadSurveyPrivacyStatementPart>?
        privacyStatementParts,
    $core.String? feedbackToastText,
    $core.int? startQuestionIndex,
  }) {
    final result = InThreadSurveyMetadata._();
    if (tessaSessionID != null) result.tessaSessionID = tessaSessionID;
    if (simonSessionID != null) result.simonSessionID = simonSessionID;
    if (simonSurveyID != null) result.simonSurveyID = simonSurveyID;
    if (tessaRootID != null) result.tessaRootID = tessaRootID;
    if (requestID != null) result.requestID = requestID;
    if (tessaEvent != null) result.tessaEvent = tessaEvent;
    if (invitationHeaderText != null)
      result.invitationHeaderText = invitationHeaderText;
    if (invitationBodyText != null)
      result.invitationBodyText = invitationBodyText;
    if (invitationCtaText != null) result.invitationCtaText = invitationCtaText;
    if (invitationCtaURL != null) result.invitationCtaURL = invitationCtaURL;
    if (surveyTitle != null) result.surveyTitle = surveyTitle;
    if (questions != null) result.questions.addAll(questions);
    if (surveyContinueButtonText != null)
      result.surveyContinueButtonText = surveyContinueButtonText;
    if (surveySubmitButtonText != null)
      result.surveySubmitButtonText = surveySubmitButtonText;
    if (privacyStatementFull != null)
      result.privacyStatementFull = privacyStatementFull;
    if (privacyStatementParts != null)
      result.privacyStatementParts.addAll(privacyStatementParts);
    if (feedbackToastText != null) result.feedbackToastText = feedbackToastText;
    if (startQuestionIndex != null)
      result.startQuestionIndex = startQuestionIndex;
    return result;
  }

  InThreadSurveyMetadata._();

  factory InThreadSurveyMetadata.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      InThreadSurveyMetadata()..mergeFromBuffer(data, registry);
  factory InThreadSurveyMetadata.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      InThreadSurveyMetadata()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'InThreadSurveyMetadata',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufsAICommon'),
      createEmptyInstance: InThreadSurveyMetadata.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'tessaSessionID',
        protoName: 'tessaSessionID')
    ..aOS(2, _omitFieldNames ? '' : 'simonSessionID',
        protoName: 'simonSessionID')
    ..aOS(3, _omitFieldNames ? '' : 'simonSurveyID', protoName: 'simonSurveyID')
    ..aOS(4, _omitFieldNames ? '' : 'tessaRootID', protoName: 'tessaRootID')
    ..aOS(5, _omitFieldNames ? '' : 'requestID', protoName: 'requestID')
    ..aOS(6, _omitFieldNames ? '' : 'tessaEvent', protoName: 'tessaEvent')
    ..aOS(7, _omitFieldNames ? '' : 'invitationHeaderText',
        protoName: 'invitationHeaderText')
    ..aOS(8, _omitFieldNames ? '' : 'invitationBodyText',
        protoName: 'invitationBodyText')
    ..aOS(9, _omitFieldNames ? '' : 'invitationCtaText',
        protoName: 'invitationCtaText')
    ..aOS(10, _omitFieldNames ? '' : 'invitationCtaURL',
        protoName: 'invitationCtaURL')
    ..aOS(11, _omitFieldNames ? '' : 'surveyTitle', protoName: 'surveyTitle')
    ..pPM<InThreadSurveyMetadata_InThreadSurveyQuestion>(
        12, _omitFieldNames ? '' : 'questions',
        subBuilder:
            InThreadSurveyMetadata_InThreadSurveyQuestion.$_createMessage)
    ..aOS(13, _omitFieldNames ? '' : 'surveyContinueButtonText',
        protoName: 'surveyContinueButtonText')
    ..aOS(14, _omitFieldNames ? '' : 'surveySubmitButtonText',
        protoName: 'surveySubmitButtonText')
    ..aOS(15, _omitFieldNames ? '' : 'privacyStatementFull',
        protoName: 'privacyStatementFull')
    ..pPM<InThreadSurveyMetadata_InThreadSurveyPrivacyStatementPart>(
        16, _omitFieldNames ? '' : 'privacyStatementParts',
        protoName: 'privacyStatementParts',
        subBuilder: InThreadSurveyMetadata_InThreadSurveyPrivacyStatementPart
            .$_createMessage)
    ..aOS(17, _omitFieldNames ? '' : 'feedbackToastText',
        protoName: 'feedbackToastText')
    ..aI(18, _omitFieldNames ? '' : 'startQuestionIndex',
        protoName: 'startQuestionIndex')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  InThreadSurveyMetadata clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  InThreadSurveyMetadata copyWith(
          void Function(InThreadSurveyMetadata) updates) =>
      super.copyWith((message) => updates(message as InThreadSurveyMetadata))
          as InThreadSurveyMetadata;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use InThreadSurveyMetadata() / InThreadSurveyMetadata.new instead')
  static InThreadSurveyMetadata create() => InThreadSurveyMetadata._();
  static $pb.GeneratedMessage $_createMessage() => InThreadSurveyMetadata._();
  @$core.override
  InThreadSurveyMetadata createEmptyInstance() => InThreadSurveyMetadata._();
  @$core.pragma('dart2js:noInline')
  static InThreadSurveyMetadata getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<InThreadSurveyMetadata>(
          InThreadSurveyMetadata.$_createMessage);
  static InThreadSurveyMetadata? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get tessaSessionID => $_getSZ(0);
  @$pb.TagNumber(1)
  set tessaSessionID($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasTessaSessionID() => $_has(0);
  @$pb.TagNumber(1)
  void clearTessaSessionID() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get simonSessionID => $_getSZ(1);
  @$pb.TagNumber(2)
  set simonSessionID($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasSimonSessionID() => $_has(1);
  @$pb.TagNumber(2)
  void clearSimonSessionID() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get simonSurveyID => $_getSZ(2);
  @$pb.TagNumber(3)
  set simonSurveyID($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasSimonSurveyID() => $_has(2);
  @$pb.TagNumber(3)
  void clearSimonSurveyID() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get tessaRootID => $_getSZ(3);
  @$pb.TagNumber(4)
  set tessaRootID($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasTessaRootID() => $_has(3);
  @$pb.TagNumber(4)
  void clearTessaRootID() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get requestID => $_getSZ(4);
  @$pb.TagNumber(5)
  set requestID($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasRequestID() => $_has(4);
  @$pb.TagNumber(5)
  void clearRequestID() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get tessaEvent => $_getSZ(5);
  @$pb.TagNumber(6)
  set tessaEvent($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasTessaEvent() => $_has(5);
  @$pb.TagNumber(6)
  void clearTessaEvent() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.String get invitationHeaderText => $_getSZ(6);
  @$pb.TagNumber(7)
  set invitationHeaderText($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasInvitationHeaderText() => $_has(6);
  @$pb.TagNumber(7)
  void clearInvitationHeaderText() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.String get invitationBodyText => $_getSZ(7);
  @$pb.TagNumber(8)
  set invitationBodyText($core.String value) => $_setString(7, value);
  @$pb.TagNumber(8)
  $core.bool hasInvitationBodyText() => $_has(7);
  @$pb.TagNumber(8)
  void clearInvitationBodyText() => $_clearField(8);

  @$pb.TagNumber(9)
  $core.String get invitationCtaText => $_getSZ(8);
  @$pb.TagNumber(9)
  set invitationCtaText($core.String value) => $_setString(8, value);
  @$pb.TagNumber(9)
  $core.bool hasInvitationCtaText() => $_has(8);
  @$pb.TagNumber(9)
  void clearInvitationCtaText() => $_clearField(9);

  @$pb.TagNumber(10)
  $core.String get invitationCtaURL => $_getSZ(9);
  @$pb.TagNumber(10)
  set invitationCtaURL($core.String value) => $_setString(9, value);
  @$pb.TagNumber(10)
  $core.bool hasInvitationCtaURL() => $_has(9);
  @$pb.TagNumber(10)
  void clearInvitationCtaURL() => $_clearField(10);

  @$pb.TagNumber(11)
  $core.String get surveyTitle => $_getSZ(10);
  @$pb.TagNumber(11)
  set surveyTitle($core.String value) => $_setString(10, value);
  @$pb.TagNumber(11)
  $core.bool hasSurveyTitle() => $_has(10);
  @$pb.TagNumber(11)
  void clearSurveyTitle() => $_clearField(11);

  @$pb.TagNumber(12)
  $pb.PbList<InThreadSurveyMetadata_InThreadSurveyQuestion> get questions =>
      $_getList(11);

  @$pb.TagNumber(13)
  $core.String get surveyContinueButtonText => $_getSZ(12);
  @$pb.TagNumber(13)
  set surveyContinueButtonText($core.String value) => $_setString(12, value);
  @$pb.TagNumber(13)
  $core.bool hasSurveyContinueButtonText() => $_has(12);
  @$pb.TagNumber(13)
  void clearSurveyContinueButtonText() => $_clearField(13);

  @$pb.TagNumber(14)
  $core.String get surveySubmitButtonText => $_getSZ(13);
  @$pb.TagNumber(14)
  set surveySubmitButtonText($core.String value) => $_setString(13, value);
  @$pb.TagNumber(14)
  $core.bool hasSurveySubmitButtonText() => $_has(13);
  @$pb.TagNumber(14)
  void clearSurveySubmitButtonText() => $_clearField(14);

  @$pb.TagNumber(15)
  $core.String get privacyStatementFull => $_getSZ(14);
  @$pb.TagNumber(15)
  set privacyStatementFull($core.String value) => $_setString(14, value);
  @$pb.TagNumber(15)
  $core.bool hasPrivacyStatementFull() => $_has(14);
  @$pb.TagNumber(15)
  void clearPrivacyStatementFull() => $_clearField(15);

  @$pb.TagNumber(16)
  $pb.PbList<InThreadSurveyMetadata_InThreadSurveyPrivacyStatementPart>
      get privacyStatementParts => $_getList(15);

  @$pb.TagNumber(17)
  $core.String get feedbackToastText => $_getSZ(16);
  @$pb.TagNumber(17)
  set feedbackToastText($core.String value) => $_setString(16, value);
  @$pb.TagNumber(17)
  $core.bool hasFeedbackToastText() => $_has(16);
  @$pb.TagNumber(17)
  void clearFeedbackToastText() => $_clearField(17);

  @$pb.TagNumber(18)
  $core.int get startQuestionIndex => $_getIZ(17);
  @$pb.TagNumber(18)
  set startQuestionIndex($core.int value) => $_setSignedInt32(17, value);
  @$pb.TagNumber(18)
  $core.bool hasStartQuestionIndex() => $_has(17);
  @$pb.TagNumber(18)
  void clearStartQuestionIndex() => $_clearField(18);
}

class BotMessageOriginMetadata extends $pb.GeneratedMessage {
  factory BotMessageOriginMetadata({
    $core.Iterable<BotMessageOrigin>? origins,
  }) {
    final result = BotMessageOriginMetadata._();
    if (origins != null) result.origins.addAll(origins);
    return result;
  }

  BotMessageOriginMetadata._();

  factory BotMessageOriginMetadata.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BotMessageOriginMetadata()..mergeFromBuffer(data, registry);
  factory BotMessageOriginMetadata.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BotMessageOriginMetadata()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'BotMessageOriginMetadata',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufsAICommon'),
      createEmptyInstance: BotMessageOriginMetadata.$_createMessage)
    ..pPM<BotMessageOrigin>(1, _omitFieldNames ? '' : 'origins',
        subBuilder: BotMessageOrigin.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BotMessageOriginMetadata clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BotMessageOriginMetadata copyWith(
          void Function(BotMessageOriginMetadata) updates) =>
      super.copyWith((message) => updates(message as BotMessageOriginMetadata))
          as BotMessageOriginMetadata;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use BotMessageOriginMetadata() / BotMessageOriginMetadata.new instead')
  static BotMessageOriginMetadata create() => BotMessageOriginMetadata._();
  static $pb.GeneratedMessage $_createMessage() => BotMessageOriginMetadata._();
  @$core.override
  BotMessageOriginMetadata createEmptyInstance() =>
      BotMessageOriginMetadata._();
  @$core.pragma('dart2js:noInline')
  static BotMessageOriginMetadata getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<BotMessageOriginMetadata>(
          BotMessageOriginMetadata.$_createMessage);
  static BotMessageOriginMetadata? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<BotMessageOrigin> get origins => $_getList(0);
}

class BotUnifiedResponseMutation_MediaDetailsMetadata
    extends $pb.GeneratedMessage {
  factory BotUnifiedResponseMutation_MediaDetailsMetadata({
    $core.String? iD,
    BotMediaMetadata? highResMedia,
    BotMediaMetadata? previewMedia,
  }) {
    final result = BotUnifiedResponseMutation_MediaDetailsMetadata._();
    if (iD != null) result.iD = iD;
    if (highResMedia != null) result.highResMedia = highResMedia;
    if (previewMedia != null) result.previewMedia = previewMedia;
    return result;
  }

  BotUnifiedResponseMutation_MediaDetailsMetadata._();

  factory BotUnifiedResponseMutation_MediaDetailsMetadata.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BotUnifiedResponseMutation_MediaDetailsMetadata()
        ..mergeFromBuffer(data, registry);
  factory BotUnifiedResponseMutation_MediaDetailsMetadata.fromJson(
          $core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BotUnifiedResponseMutation_MediaDetailsMetadata()
        ..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames
          ? ''
          : 'BotUnifiedResponseMutation.MediaDetailsMetadata',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufsAICommon'),
      createEmptyInstance:
          BotUnifiedResponseMutation_MediaDetailsMetadata.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'ID', protoName: 'ID')
    ..aOM<BotMediaMetadata>(2, _omitFieldNames ? '' : 'highResMedia',
        protoName: 'highResMedia', subBuilder: BotMediaMetadata.$_createMessage)
    ..aOM<BotMediaMetadata>(3, _omitFieldNames ? '' : 'previewMedia',
        protoName: 'previewMedia', subBuilder: BotMediaMetadata.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BotUnifiedResponseMutation_MediaDetailsMetadata clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BotUnifiedResponseMutation_MediaDetailsMetadata copyWith(
          void Function(BotUnifiedResponseMutation_MediaDetailsMetadata)
              updates) =>
      super.copyWith((message) => updates(
              message as BotUnifiedResponseMutation_MediaDetailsMetadata))
          as BotUnifiedResponseMutation_MediaDetailsMetadata;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use BotUnifiedResponseMutation_MediaDetailsMetadata() / BotUnifiedResponseMutation_MediaDetailsMetadata.new instead')
  static BotUnifiedResponseMutation_MediaDetailsMetadata create() =>
      BotUnifiedResponseMutation_MediaDetailsMetadata._();
  static $pb.GeneratedMessage $_createMessage() =>
      BotUnifiedResponseMutation_MediaDetailsMetadata._();
  @$core.override
  BotUnifiedResponseMutation_MediaDetailsMetadata createEmptyInstance() =>
      BotUnifiedResponseMutation_MediaDetailsMetadata._();
  @$core.pragma('dart2js:noInline')
  static BotUnifiedResponseMutation_MediaDetailsMetadata getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<
              BotUnifiedResponseMutation_MediaDetailsMetadata>(
          BotUnifiedResponseMutation_MediaDetailsMetadata.$_createMessage);
  static BotUnifiedResponseMutation_MediaDetailsMetadata? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get iD => $_getSZ(0);
  @$pb.TagNumber(1)
  set iD($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasID() => $_has(0);
  @$pb.TagNumber(1)
  void clearID() => $_clearField(1);

  @$pb.TagNumber(2)
  BotMediaMetadata get highResMedia => $_getN(1);
  @$pb.TagNumber(2)
  set highResMedia(BotMediaMetadata value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasHighResMedia() => $_has(1);
  @$pb.TagNumber(2)
  void clearHighResMedia() => $_clearField(2);
  @$pb.TagNumber(2)
  BotMediaMetadata ensureHighResMedia() => $_ensure(1);

  @$pb.TagNumber(3)
  BotMediaMetadata get previewMedia => $_getN(2);
  @$pb.TagNumber(3)
  set previewMedia(BotMediaMetadata value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasPreviewMedia() => $_has(2);
  @$pb.TagNumber(3)
  void clearPreviewMedia() => $_clearField(3);
  @$pb.TagNumber(3)
  BotMediaMetadata ensurePreviewMedia() => $_ensure(2);
}

class BotUnifiedResponseMutation_SideBySideMetadata
    extends $pb.GeneratedMessage {
  factory BotUnifiedResponseMutation_SideBySideMetadata({
    $core.String? primaryResponseID,
    $core.bool? surveyCtaHasRendered,
  }) {
    final result = BotUnifiedResponseMutation_SideBySideMetadata._();
    if (primaryResponseID != null) result.primaryResponseID = primaryResponseID;
    if (surveyCtaHasRendered != null)
      result.surveyCtaHasRendered = surveyCtaHasRendered;
    return result;
  }

  BotUnifiedResponseMutation_SideBySideMetadata._();

  factory BotUnifiedResponseMutation_SideBySideMetadata.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BotUnifiedResponseMutation_SideBySideMetadata()
        ..mergeFromBuffer(data, registry);
  factory BotUnifiedResponseMutation_SideBySideMetadata.fromJson(
          $core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BotUnifiedResponseMutation_SideBySideMetadata()
        ..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'BotUnifiedResponseMutation.SideBySideMetadata',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufsAICommon'),
      createEmptyInstance:
          BotUnifiedResponseMutation_SideBySideMetadata.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'primaryResponseID',
        protoName: 'primaryResponseID')
    ..aOB(2, _omitFieldNames ? '' : 'surveyCtaHasRendered',
        protoName: 'surveyCtaHasRendered')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BotUnifiedResponseMutation_SideBySideMetadata clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BotUnifiedResponseMutation_SideBySideMetadata copyWith(
          void Function(BotUnifiedResponseMutation_SideBySideMetadata)
              updates) =>
      super.copyWith((message) =>
              updates(message as BotUnifiedResponseMutation_SideBySideMetadata))
          as BotUnifiedResponseMutation_SideBySideMetadata;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use BotUnifiedResponseMutation_SideBySideMetadata() / BotUnifiedResponseMutation_SideBySideMetadata.new instead')
  static BotUnifiedResponseMutation_SideBySideMetadata create() =>
      BotUnifiedResponseMutation_SideBySideMetadata._();
  static $pb.GeneratedMessage $_createMessage() =>
      BotUnifiedResponseMutation_SideBySideMetadata._();
  @$core.override
  BotUnifiedResponseMutation_SideBySideMetadata createEmptyInstance() =>
      BotUnifiedResponseMutation_SideBySideMetadata._();
  @$core.pragma('dart2js:noInline')
  static BotUnifiedResponseMutation_SideBySideMetadata getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<
              BotUnifiedResponseMutation_SideBySideMetadata>(
          BotUnifiedResponseMutation_SideBySideMetadata.$_createMessage);
  static BotUnifiedResponseMutation_SideBySideMetadata? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get primaryResponseID => $_getSZ(0);
  @$pb.TagNumber(1)
  set primaryResponseID($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasPrimaryResponseID() => $_has(0);
  @$pb.TagNumber(1)
  void clearPrimaryResponseID() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.bool get surveyCtaHasRendered => $_getBF(1);
  @$pb.TagNumber(2)
  set surveyCtaHasRendered($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasSurveyCtaHasRendered() => $_has(1);
  @$pb.TagNumber(2)
  void clearSurveyCtaHasRendered() => $_clearField(2);
}

class BotUnifiedResponseMutation extends $pb.GeneratedMessage {
  factory BotUnifiedResponseMutation({
    BotUnifiedResponseMutation_SideBySideMetadata? sbsMetadata,
    $core.Iterable<BotUnifiedResponseMutation_MediaDetailsMetadata>?
        mediaDetailsMetadataList,
  }) {
    final result = BotUnifiedResponseMutation._();
    if (sbsMetadata != null) result.sbsMetadata = sbsMetadata;
    if (mediaDetailsMetadataList != null)
      result.mediaDetailsMetadataList.addAll(mediaDetailsMetadataList);
    return result;
  }

  BotUnifiedResponseMutation._();

  factory BotUnifiedResponseMutation.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BotUnifiedResponseMutation()..mergeFromBuffer(data, registry);
  factory BotUnifiedResponseMutation.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BotUnifiedResponseMutation()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'BotUnifiedResponseMutation',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufsAICommon'),
      createEmptyInstance: BotUnifiedResponseMutation.$_createMessage)
    ..aOM<BotUnifiedResponseMutation_SideBySideMetadata>(
        1, _omitFieldNames ? '' : 'sbsMetadata',
        protoName: 'sbsMetadata',
        subBuilder:
            BotUnifiedResponseMutation_SideBySideMetadata.$_createMessage)
    ..pPM<BotUnifiedResponseMutation_MediaDetailsMetadata>(
        2, _omitFieldNames ? '' : 'mediaDetailsMetadataList',
        protoName: 'mediaDetailsMetadataList',
        subBuilder:
            BotUnifiedResponseMutation_MediaDetailsMetadata.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BotUnifiedResponseMutation clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BotUnifiedResponseMutation copyWith(
          void Function(BotUnifiedResponseMutation) updates) =>
      super.copyWith(
              (message) => updates(message as BotUnifiedResponseMutation))
          as BotUnifiedResponseMutation;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use BotUnifiedResponseMutation() / BotUnifiedResponseMutation.new instead')
  static BotUnifiedResponseMutation create() => BotUnifiedResponseMutation._();
  static $pb.GeneratedMessage $_createMessage() =>
      BotUnifiedResponseMutation._();
  @$core.override
  BotUnifiedResponseMutation createEmptyInstance() =>
      BotUnifiedResponseMutation._();
  @$core.pragma('dart2js:noInline')
  static BotUnifiedResponseMutation getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<BotUnifiedResponseMutation>(
          BotUnifiedResponseMutation.$_createMessage);
  static BotUnifiedResponseMutation? _defaultInstance;

  @$pb.TagNumber(1)
  BotUnifiedResponseMutation_SideBySideMetadata get sbsMetadata => $_getN(0);
  @$pb.TagNumber(1)
  set sbsMetadata(BotUnifiedResponseMutation_SideBySideMetadata value) =>
      $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasSbsMetadata() => $_has(0);
  @$pb.TagNumber(1)
  void clearSbsMetadata() => $_clearField(1);
  @$pb.TagNumber(1)
  BotUnifiedResponseMutation_SideBySideMetadata ensureSbsMetadata() =>
      $_ensure(0);

  @$pb.TagNumber(2)
  $pb.PbList<BotUnifiedResponseMutation_MediaDetailsMetadata>
      get mediaDetailsMetadataList => $_getList(1);
}

class AIMediaCollectionMetadata extends $pb.GeneratedMessage {
  factory AIMediaCollectionMetadata({
    $core.String? collectionID,
    $core.int? uploadOrderIndex,
  }) {
    final result = AIMediaCollectionMetadata._();
    if (collectionID != null) result.collectionID = collectionID;
    if (uploadOrderIndex != null) result.uploadOrderIndex = uploadOrderIndex;
    return result;
  }

  AIMediaCollectionMetadata._();

  factory AIMediaCollectionMetadata.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AIMediaCollectionMetadata()..mergeFromBuffer(data, registry);
  factory AIMediaCollectionMetadata.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AIMediaCollectionMetadata()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'AIMediaCollectionMetadata',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufsAICommon'),
      createEmptyInstance: AIMediaCollectionMetadata.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'collectionID', protoName: 'collectionID')
    ..aI(2, _omitFieldNames ? '' : 'uploadOrderIndex',
        protoName: 'uploadOrderIndex', fieldType: $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AIMediaCollectionMetadata clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AIMediaCollectionMetadata copyWith(
          void Function(AIMediaCollectionMetadata) updates) =>
      super.copyWith((message) => updates(message as AIMediaCollectionMetadata))
          as AIMediaCollectionMetadata;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use AIMediaCollectionMetadata() / AIMediaCollectionMetadata.new instead')
  static AIMediaCollectionMetadata create() => AIMediaCollectionMetadata._();
  static $pb.GeneratedMessage $_createMessage() =>
      AIMediaCollectionMetadata._();
  @$core.override
  AIMediaCollectionMetadata createEmptyInstance() =>
      AIMediaCollectionMetadata._();
  @$core.pragma('dart2js:noInline')
  static AIMediaCollectionMetadata getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<AIMediaCollectionMetadata>(
          AIMediaCollectionMetadata.$_createMessage);
  static AIMediaCollectionMetadata? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get collectionID => $_getSZ(0);
  @$pb.TagNumber(1)
  set collectionID($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasCollectionID() => $_has(0);
  @$pb.TagNumber(1)
  void clearCollectionID() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get uploadOrderIndex => $_getIZ(1);
  @$pb.TagNumber(2)
  set uploadOrderIndex($core.int value) => $_setUnsignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasUploadOrderIndex() => $_has(1);
  @$pb.TagNumber(2)
  void clearUploadOrderIndex() => $_clearField(2);
}

class AIMediaCollectionMessage extends $pb.GeneratedMessage {
  factory AIMediaCollectionMessage({
    $core.String? collectionID,
    $core.int? expectedMediaCount,
    $core.bool? hasGlobalCaption,
  }) {
    final result = AIMediaCollectionMessage._();
    if (collectionID != null) result.collectionID = collectionID;
    if (expectedMediaCount != null)
      result.expectedMediaCount = expectedMediaCount;
    if (hasGlobalCaption != null) result.hasGlobalCaption = hasGlobalCaption;
    return result;
  }

  AIMediaCollectionMessage._();

  factory AIMediaCollectionMessage.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AIMediaCollectionMessage()..mergeFromBuffer(data, registry);
  factory AIMediaCollectionMessage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AIMediaCollectionMessage()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'AIMediaCollectionMessage',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufsAICommon'),
      createEmptyInstance: AIMediaCollectionMessage.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'collectionID', protoName: 'collectionID')
    ..aI(2, _omitFieldNames ? '' : 'expectedMediaCount',
        protoName: 'expectedMediaCount', fieldType: $pb.PbFieldType.OU3)
    ..aOB(3, _omitFieldNames ? '' : 'hasGlobalCaption',
        protoName: 'hasGlobalCaption')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AIMediaCollectionMessage clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AIMediaCollectionMessage copyWith(
          void Function(AIMediaCollectionMessage) updates) =>
      super.copyWith((message) => updates(message as AIMediaCollectionMessage))
          as AIMediaCollectionMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use AIMediaCollectionMessage() / AIMediaCollectionMessage.new instead')
  static AIMediaCollectionMessage create() => AIMediaCollectionMessage._();
  static $pb.GeneratedMessage $_createMessage() => AIMediaCollectionMessage._();
  @$core.override
  AIMediaCollectionMessage createEmptyInstance() =>
      AIMediaCollectionMessage._();
  @$core.pragma('dart2js:noInline')
  static AIMediaCollectionMessage getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<AIMediaCollectionMessage>(
          AIMediaCollectionMessage.$_createMessage);
  static AIMediaCollectionMessage? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get collectionID => $_getSZ(0);
  @$pb.TagNumber(1)
  set collectionID($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasCollectionID() => $_has(0);
  @$pb.TagNumber(1)
  void clearCollectionID() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get expectedMediaCount => $_getIZ(1);
  @$pb.TagNumber(2)
  set expectedMediaCount($core.int value) => $_setUnsignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasExpectedMediaCount() => $_has(1);
  @$pb.TagNumber(2)
  void clearExpectedMediaCount() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.bool get hasGlobalCaption => $_getBF(2);
  @$pb.TagNumber(3)
  set hasGlobalCaption($core.bool value) => $_setBool(2, value);
  @$pb.TagNumber(3)
  $core.bool hasHasGlobalCaption() => $_has(2);
  @$pb.TagNumber(3)
  void clearHasGlobalCaption() => $_clearField(3);
}

class HatchMetadataSync extends $pb.GeneratedMessage {
  factory HatchMetadataSync({
    $core.List<$core.int>? data,
    $fixnum.Int64? timestampMS,
    $core.String? requestID,
  }) {
    final result = HatchMetadataSync._();
    if (data != null) result.data = data;
    if (timestampMS != null) result.timestampMS = timestampMS;
    if (requestID != null) result.requestID = requestID;
    return result;
  }

  HatchMetadataSync._();

  factory HatchMetadataSync.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      HatchMetadataSync()..mergeFromBuffer(data, registry);
  factory HatchMetadataSync.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      HatchMetadataSync()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'HatchMetadataSync',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufsAICommon'),
      createEmptyInstance: HatchMetadataSync.$_createMessage)
    ..a<$core.List<$core.int>>(
        1, _omitFieldNames ? '' : 'data', $pb.PbFieldType.OY)
    ..aInt64(2, _omitFieldNames ? '' : 'timestampMS', protoName: 'timestampMS')
    ..aOS(3, _omitFieldNames ? '' : 'requestID', protoName: 'requestID')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  HatchMetadataSync clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  HatchMetadataSync copyWith(void Function(HatchMetadataSync) updates) =>
      super.copyWith((message) => updates(message as HatchMetadataSync))
          as HatchMetadataSync;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use HatchMetadataSync() / HatchMetadataSync.new instead')
  static HatchMetadataSync create() => HatchMetadataSync._();
  static $pb.GeneratedMessage $_createMessage() => HatchMetadataSync._();
  @$core.override
  HatchMetadataSync createEmptyInstance() => HatchMetadataSync._();
  @$core.pragma('dart2js:noInline')
  static HatchMetadataSync getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<HatchMetadataSync>(
          HatchMetadataSync.$_createMessage);
  static HatchMetadataSync? _defaultInstance;

  @$pb.TagNumber(1)
  $core.List<$core.int> get data => $_getN(0);
  @$pb.TagNumber(1)
  set data($core.List<$core.int> value) => $_setBytes(0, value);
  @$pb.TagNumber(1)
  $core.bool hasData() => $_has(0);
  @$pb.TagNumber(1)
  void clearData() => $_clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get timestampMS => $_getI64(1);
  @$pb.TagNumber(2)
  set timestampMS($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasTimestampMS() => $_has(1);
  @$pb.TagNumber(2)
  void clearTimestampMS() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get requestID => $_getSZ(2);
  @$pb.TagNumber(3)
  set requestID($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasRequestID() => $_has(2);
  @$pb.TagNumber(3)
  void clearRequestID() => $_clearField(3);
}

class AIMetadataOperation extends $pb.GeneratedMessage {
  factory AIMetadataOperation({
    HatchMetadataSync? hatchMetadataSync,
    BizAIMetadataSync? bizAiMetadataSync,
  }) {
    final result = AIMetadataOperation._();
    if (hatchMetadataSync != null) result.hatchMetadataSync = hatchMetadataSync;
    if (bizAiMetadataSync != null) result.bizAiMetadataSync = bizAiMetadataSync;
    return result;
  }

  AIMetadataOperation._();

  factory AIMetadataOperation.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AIMetadataOperation()..mergeFromBuffer(data, registry);
  factory AIMetadataOperation.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AIMetadataOperation()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'AIMetadataOperation',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufsAICommon'),
      createEmptyInstance: AIMetadataOperation.$_createMessage)
    ..aOM<HatchMetadataSync>(1, _omitFieldNames ? '' : 'hatchMetadataSync',
        protoName: 'hatchMetadataSync',
        subBuilder: HatchMetadataSync.$_createMessage)
    ..aOM<BizAIMetadataSync>(2, _omitFieldNames ? '' : 'bizAiMetadataSync',
        protoName: 'bizAiMetadataSync',
        subBuilder: BizAIMetadataSync.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AIMetadataOperation clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AIMetadataOperation copyWith(void Function(AIMetadataOperation) updates) =>
      super.copyWith((message) => updates(message as AIMetadataOperation))
          as AIMetadataOperation;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core
      .Deprecated('Use AIMetadataOperation() / AIMetadataOperation.new instead')
  static AIMetadataOperation create() => AIMetadataOperation._();
  static $pb.GeneratedMessage $_createMessage() => AIMetadataOperation._();
  @$core.override
  AIMetadataOperation createEmptyInstance() => AIMetadataOperation._();
  @$core.pragma('dart2js:noInline')
  static AIMetadataOperation getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<AIMetadataOperation>(
          AIMetadataOperation.$_createMessage);
  static AIMetadataOperation? _defaultInstance;

  @$pb.TagNumber(1)
  HatchMetadataSync get hatchMetadataSync => $_getN(0);
  @$pb.TagNumber(1)
  set hatchMetadataSync(HatchMetadataSync value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasHatchMetadataSync() => $_has(0);
  @$pb.TagNumber(1)
  void clearHatchMetadataSync() => $_clearField(1);
  @$pb.TagNumber(1)
  HatchMetadataSync ensureHatchMetadataSync() => $_ensure(0);

  @$pb.TagNumber(2)
  BizAIMetadataSync get bizAiMetadataSync => $_getN(1);
  @$pb.TagNumber(2)
  set bizAiMetadataSync(BizAIMetadataSync value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasBizAiMetadataSync() => $_has(1);
  @$pb.TagNumber(2)
  void clearBizAiMetadataSync() => $_clearField(2);
  @$pb.TagNumber(2)
  BizAIMetadataSync ensureBizAiMetadataSync() => $_ensure(1);
}

class BotCommandMetadata extends $pb.GeneratedMessage {
  factory BotCommandMetadata({
    $core.String? commandName,
    $core.String? commandDescription,
    $core.String? commandPrompt,
  }) {
    final result = BotCommandMetadata._();
    if (commandName != null) result.commandName = commandName;
    if (commandDescription != null)
      result.commandDescription = commandDescription;
    if (commandPrompt != null) result.commandPrompt = commandPrompt;
    return result;
  }

  BotCommandMetadata._();

  factory BotCommandMetadata.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BotCommandMetadata()..mergeFromBuffer(data, registry);
  factory BotCommandMetadata.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BotCommandMetadata()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'BotCommandMetadata',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufsAICommon'),
      createEmptyInstance: BotCommandMetadata.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'commandName', protoName: 'commandName')
    ..aOS(2, _omitFieldNames ? '' : 'commandDescription',
        protoName: 'commandDescription')
    ..aOS(3, _omitFieldNames ? '' : 'commandPrompt', protoName: 'commandPrompt')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BotCommandMetadata clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BotCommandMetadata copyWith(void Function(BotCommandMetadata) updates) =>
      super.copyWith((message) => updates(message as BotCommandMetadata))
          as BotCommandMetadata;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use BotCommandMetadata() / BotCommandMetadata.new instead')
  static BotCommandMetadata create() => BotCommandMetadata._();
  static $pb.GeneratedMessage $_createMessage() => BotCommandMetadata._();
  @$core.override
  BotCommandMetadata createEmptyInstance() => BotCommandMetadata._();
  @$core.pragma('dart2js:noInline')
  static BotCommandMetadata getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<BotCommandMetadata>(
          BotCommandMetadata.$_createMessage);
  static BotCommandMetadata? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get commandName => $_getSZ(0);
  @$pb.TagNumber(1)
  set commandName($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasCommandName() => $_has(0);
  @$pb.TagNumber(1)
  void clearCommandName() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get commandDescription => $_getSZ(1);
  @$pb.TagNumber(2)
  set commandDescription($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasCommandDescription() => $_has(1);
  @$pb.TagNumber(2)
  void clearCommandDescription() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get commandPrompt => $_getSZ(2);
  @$pb.TagNumber(3)
  set commandPrompt($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasCommandPrompt() => $_has(2);
  @$pb.TagNumber(3)
  void clearCommandPrompt() => $_clearField(3);
}

class BotResolvedToolCallMetadata extends $pb.GeneratedMessage {
  factory BotResolvedToolCallMetadata({
    $core.String? toolCallID,
    $core.String? resolutionDataSerialized,
  }) {
    final result = BotResolvedToolCallMetadata._();
    if (toolCallID != null) result.toolCallID = toolCallID;
    if (resolutionDataSerialized != null)
      result.resolutionDataSerialized = resolutionDataSerialized;
    return result;
  }

  BotResolvedToolCallMetadata._();

  factory BotResolvedToolCallMetadata.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BotResolvedToolCallMetadata()..mergeFromBuffer(data, registry);
  factory BotResolvedToolCallMetadata.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BotResolvedToolCallMetadata()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'BotResolvedToolCallMetadata',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufsAICommon'),
      createEmptyInstance: BotResolvedToolCallMetadata.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'toolCallID', protoName: 'toolCallID')
    ..aOS(2, _omitFieldNames ? '' : 'resolutionDataSerialized',
        protoName: 'resolutionDataSerialized')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BotResolvedToolCallMetadata clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BotResolvedToolCallMetadata copyWith(
          void Function(BotResolvedToolCallMetadata) updates) =>
      super.copyWith(
              (message) => updates(message as BotResolvedToolCallMetadata))
          as BotResolvedToolCallMetadata;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use BotResolvedToolCallMetadata() / BotResolvedToolCallMetadata.new instead')
  static BotResolvedToolCallMetadata create() =>
      BotResolvedToolCallMetadata._();
  static $pb.GeneratedMessage $_createMessage() =>
      BotResolvedToolCallMetadata._();
  @$core.override
  BotResolvedToolCallMetadata createEmptyInstance() =>
      BotResolvedToolCallMetadata._();
  @$core.pragma('dart2js:noInline')
  static BotResolvedToolCallMetadata getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<BotResolvedToolCallMetadata>(
          BotResolvedToolCallMetadata.$_createMessage);
  static BotResolvedToolCallMetadata? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get toolCallID => $_getSZ(0);
  @$pb.TagNumber(1)
  set toolCallID($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasToolCallID() => $_has(0);
  @$pb.TagNumber(1)
  void clearToolCallID() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get resolutionDataSerialized => $_getSZ(1);
  @$pb.TagNumber(2)
  set resolutionDataSerialized($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasResolutionDataSerialized() => $_has(1);
  @$pb.TagNumber(2)
  void clearResolutionDataSerialized() => $_clearField(2);
}

class BotPttPromptMetadata extends $pb.GeneratedMessage {
  factory BotPttPromptMetadata({
    $core.String? transcript,
  }) {
    final result = BotPttPromptMetadata._();
    if (transcript != null) result.transcript = transcript;
    return result;
  }

  BotPttPromptMetadata._();

  factory BotPttPromptMetadata.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BotPttPromptMetadata()..mergeFromBuffer(data, registry);
  factory BotPttPromptMetadata.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BotPttPromptMetadata()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'BotPttPromptMetadata',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufsAICommon'),
      createEmptyInstance: BotPttPromptMetadata.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'transcript')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BotPttPromptMetadata clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BotPttPromptMetadata copyWith(void Function(BotPttPromptMetadata) updates) =>
      super.copyWith((message) => updates(message as BotPttPromptMetadata))
          as BotPttPromptMetadata;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use BotPttPromptMetadata() / BotPttPromptMetadata.new instead')
  static BotPttPromptMetadata create() => BotPttPromptMetadata._();
  static $pb.GeneratedMessage $_createMessage() => BotPttPromptMetadata._();
  @$core.override
  BotPttPromptMetadata createEmptyInstance() => BotPttPromptMetadata._();
  @$core.pragma('dart2js:noInline')
  static BotPttPromptMetadata getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<BotPttPromptMetadata>(
          BotPttPromptMetadata.$_createMessage);
  static BotPttPromptMetadata? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get transcript => $_getSZ(0);
  @$pb.TagNumber(1)
  set transcript($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasTranscript() => $_has(0);
  @$pb.TagNumber(1)
  void clearTranscript() => $_clearField(1);
}

class BotInterjectionMetadata extends $pb.GeneratedMessage {
  factory BotInterjectionMetadata({
    $core.String? targetPromptMessageID,
    $core.Iterable<$core.String>? foldedPromptMessageIDs,
  }) {
    final result = BotInterjectionMetadata._();
    if (targetPromptMessageID != null)
      result.targetPromptMessageID = targetPromptMessageID;
    if (foldedPromptMessageIDs != null)
      result.foldedPromptMessageIDs.addAll(foldedPromptMessageIDs);
    return result;
  }

  BotInterjectionMetadata._();

  factory BotInterjectionMetadata.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BotInterjectionMetadata()..mergeFromBuffer(data, registry);
  factory BotInterjectionMetadata.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BotInterjectionMetadata()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'BotInterjectionMetadata',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufsAICommon'),
      createEmptyInstance: BotInterjectionMetadata.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'targetPromptMessageID',
        protoName: 'targetPromptMessageID')
    ..pPS(2, _omitFieldNames ? '' : 'foldedPromptMessageIDs',
        protoName: 'foldedPromptMessageIDs')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BotInterjectionMetadata clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BotInterjectionMetadata copyWith(
          void Function(BotInterjectionMetadata) updates) =>
      super.copyWith((message) => updates(message as BotInterjectionMetadata))
          as BotInterjectionMetadata;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use BotInterjectionMetadata() / BotInterjectionMetadata.new instead')
  static BotInterjectionMetadata create() => BotInterjectionMetadata._();
  static $pb.GeneratedMessage $_createMessage() => BotInterjectionMetadata._();
  @$core.override
  BotInterjectionMetadata createEmptyInstance() => BotInterjectionMetadata._();
  @$core.pragma('dart2js:noInline')
  static BotInterjectionMetadata getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<BotInterjectionMetadata>(
          BotInterjectionMetadata.$_createMessage);
  static BotInterjectionMetadata? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get targetPromptMessageID => $_getSZ(0);
  @$pb.TagNumber(1)
  set targetPromptMessageID($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasTargetPromptMessageID() => $_has(0);
  @$pb.TagNumber(1)
  void clearTargetPromptMessageID() => $_clearField(1);

  @$pb.TagNumber(2)
  $pb.PbList<$core.String> get foldedPromptMessageIDs => $_getList(1);
}

class BotResponsePartMetadata extends $pb.GeneratedMessage {
  factory BotResponsePartMetadata({
    $core.bool? morePartsExpected,
  }) {
    final result = BotResponsePartMetadata._();
    if (morePartsExpected != null) result.morePartsExpected = morePartsExpected;
    return result;
  }

  BotResponsePartMetadata._();

  factory BotResponsePartMetadata.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BotResponsePartMetadata()..mergeFromBuffer(data, registry);
  factory BotResponsePartMetadata.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BotResponsePartMetadata()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'BotResponsePartMetadata',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufsAICommon'),
      createEmptyInstance: BotResponsePartMetadata.$_createMessage)
    ..aOB(1, _omitFieldNames ? '' : 'morePartsExpected',
        protoName: 'morePartsExpected')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BotResponsePartMetadata clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BotResponsePartMetadata copyWith(
          void Function(BotResponsePartMetadata) updates) =>
      super.copyWith((message) => updates(message as BotResponsePartMetadata))
          as BotResponsePartMetadata;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use BotResponsePartMetadata() / BotResponsePartMetadata.new instead')
  static BotResponsePartMetadata create() => BotResponsePartMetadata._();
  static $pb.GeneratedMessage $_createMessage() => BotResponsePartMetadata._();
  @$core.override
  BotResponsePartMetadata createEmptyInstance() => BotResponsePartMetadata._();
  @$core.pragma('dart2js:noInline')
  static BotResponsePartMetadata getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<BotResponsePartMetadata>(
          BotResponsePartMetadata.$_createMessage);
  static BotResponsePartMetadata? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get morePartsExpected => $_getBF(0);
  @$pb.TagNumber(1)
  set morePartsExpected($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasMorePartsExpected() => $_has(0);
  @$pb.TagNumber(1)
  void clearMorePartsExpected() => $_clearField(1);
}

class BotPromptTemplateMetadata extends $pb.GeneratedMessage {
  factory BotPromptTemplateMetadata({
    $core.String? promptKey,
  }) {
    final result = BotPromptTemplateMetadata._();
    if (promptKey != null) result.promptKey = promptKey;
    return result;
  }

  BotPromptTemplateMetadata._();

  factory BotPromptTemplateMetadata.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BotPromptTemplateMetadata()..mergeFromBuffer(data, registry);
  factory BotPromptTemplateMetadata.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BotPromptTemplateMetadata()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'BotPromptTemplateMetadata',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufsAICommon'),
      createEmptyInstance: BotPromptTemplateMetadata.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'promptKey', protoName: 'promptKey')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BotPromptTemplateMetadata clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BotPromptTemplateMetadata copyWith(
          void Function(BotPromptTemplateMetadata) updates) =>
      super.copyWith((message) => updates(message as BotPromptTemplateMetadata))
          as BotPromptTemplateMetadata;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use BotPromptTemplateMetadata() / BotPromptTemplateMetadata.new instead')
  static BotPromptTemplateMetadata create() => BotPromptTemplateMetadata._();
  static $pb.GeneratedMessage $_createMessage() =>
      BotPromptTemplateMetadata._();
  @$core.override
  BotPromptTemplateMetadata createEmptyInstance() =>
      BotPromptTemplateMetadata._();
  @$core.pragma('dart2js:noInline')
  static BotPromptTemplateMetadata getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<BotPromptTemplateMetadata>(
          BotPromptTemplateMetadata.$_createMessage);
  static BotPromptTemplateMetadata? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get promptKey => $_getSZ(0);
  @$pb.TagNumber(1)
  set promptKey($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasPromptKey() => $_has(0);
  @$pb.TagNumber(1)
  void clearPromptKey() => $_clearField(1);
}

class BotMetadata extends $pb.GeneratedMessage {
  factory BotMetadata({
    $core.String? personaID,
    BotPluginMetadata? pluginMetadata,
    BotSuggestedPromptMetadata? suggestedPromptMetadata,
    $core.String? invokerJID,
    BotSessionMetadata? sessionMetadata,
    BotMemuMetadata? memuMetadata,
    $core.String? timezone,
    BotReminderMetadata? reminderMetadata,
    BotModelMetadata? modelMetadata,
    $core.String? messageDisclaimerText,
    BotProgressIndicatorMetadata? progressIndicatorMetadata,
    BotCapabilityMetadata? capabilityMetadata,
    BotImagineMetadata? imagineMetadata,
    BotMemoryMetadata? memoryMetadata,
    BotRenderingMetadata? renderingMetadata,
    BotMetricsMetadata? botMetricsMetadata,
    BotLinkedAccountsMetadata? botLinkedAccountsMetadata,
    BotSourcesMetadata? richResponseSourcesMetadata,
    $core.List<$core.int>? aiConversationContext,
    BotPromotionMessageMetadata? botPromotionMessageMetadata,
    BotModeSelectionMetadata? botModeSelectionMetadata,
    BotQuotaMetadata? botQuotaMetadata,
    BotAgeCollectionMetadata? botAgeCollectionMetadata,
    $core.String? conversationStarterPromptID,
    $core.String? botResponseID,
    BotSignatureVerificationMetadata? verificationMetadata,
    BotUnifiedResponseMutation? unifiedResponseMutation,
    BotMessageOriginMetadata? botMessageOriginMetadata,
    InThreadSurveyMetadata? inThreadSurveyMetadata,
    AIThreadInfo? botThreadInfo,
    AIRegenerateMetadata? regenerateMetadata,
    SessionTransparencyMetadata? sessionTransparencyMetadata,
    BotDocumentMessageMetadata? botDocumentMessageMetadata,
    BotGroupMetadata? botGroupMetadata,
    BotRenderingConfigMetadata? botRenderingConfigMetadata,
    BotInfrastructureDiagnostics? botInfrastructureDiagnostics,
    AIMediaCollectionMetadata? aiMediaCollectionMetadata,
    BotCommandMetadata? commandMetadata,
    BotResolvedToolCallMetadata? resolvedToolCallMetadata,
    AISubscriptionUpsellMetadata? subscriptionUpsellMetadata,
    BotPttPromptMetadata? pttPromptMetadata,
    BotHistoryShareMetadata? botHistoryShareMetadata,
    $core.bool? responseStoppedByUser,
    BotInterjectionMetadata? interjectionMetadata,
    BotResponsePartMetadata? responsePartMetadata,
    BotPromptTemplateMetadata? promptTemplateMetadata,
    $core.List<$core.int>? internalMetadata,
  }) {
    final result = BotMetadata._();
    if (personaID != null) result.personaID = personaID;
    if (pluginMetadata != null) result.pluginMetadata = pluginMetadata;
    if (suggestedPromptMetadata != null)
      result.suggestedPromptMetadata = suggestedPromptMetadata;
    if (invokerJID != null) result.invokerJID = invokerJID;
    if (sessionMetadata != null) result.sessionMetadata = sessionMetadata;
    if (memuMetadata != null) result.memuMetadata = memuMetadata;
    if (timezone != null) result.timezone = timezone;
    if (reminderMetadata != null) result.reminderMetadata = reminderMetadata;
    if (modelMetadata != null) result.modelMetadata = modelMetadata;
    if (messageDisclaimerText != null)
      result.messageDisclaimerText = messageDisclaimerText;
    if (progressIndicatorMetadata != null)
      result.progressIndicatorMetadata = progressIndicatorMetadata;
    if (capabilityMetadata != null)
      result.capabilityMetadata = capabilityMetadata;
    if (imagineMetadata != null) result.imagineMetadata = imagineMetadata;
    if (memoryMetadata != null) result.memoryMetadata = memoryMetadata;
    if (renderingMetadata != null) result.renderingMetadata = renderingMetadata;
    if (botMetricsMetadata != null)
      result.botMetricsMetadata = botMetricsMetadata;
    if (botLinkedAccountsMetadata != null)
      result.botLinkedAccountsMetadata = botLinkedAccountsMetadata;
    if (richResponseSourcesMetadata != null)
      result.richResponseSourcesMetadata = richResponseSourcesMetadata;
    if (aiConversationContext != null)
      result.aiConversationContext = aiConversationContext;
    if (botPromotionMessageMetadata != null)
      result.botPromotionMessageMetadata = botPromotionMessageMetadata;
    if (botModeSelectionMetadata != null)
      result.botModeSelectionMetadata = botModeSelectionMetadata;
    if (botQuotaMetadata != null) result.botQuotaMetadata = botQuotaMetadata;
    if (botAgeCollectionMetadata != null)
      result.botAgeCollectionMetadata = botAgeCollectionMetadata;
    if (conversationStarterPromptID != null)
      result.conversationStarterPromptID = conversationStarterPromptID;
    if (botResponseID != null) result.botResponseID = botResponseID;
    if (verificationMetadata != null)
      result.verificationMetadata = verificationMetadata;
    if (unifiedResponseMutation != null)
      result.unifiedResponseMutation = unifiedResponseMutation;
    if (botMessageOriginMetadata != null)
      result.botMessageOriginMetadata = botMessageOriginMetadata;
    if (inThreadSurveyMetadata != null)
      result.inThreadSurveyMetadata = inThreadSurveyMetadata;
    if (botThreadInfo != null) result.botThreadInfo = botThreadInfo;
    if (regenerateMetadata != null)
      result.regenerateMetadata = regenerateMetadata;
    if (sessionTransparencyMetadata != null)
      result.sessionTransparencyMetadata = sessionTransparencyMetadata;
    if (botDocumentMessageMetadata != null)
      result.botDocumentMessageMetadata = botDocumentMessageMetadata;
    if (botGroupMetadata != null) result.botGroupMetadata = botGroupMetadata;
    if (botRenderingConfigMetadata != null)
      result.botRenderingConfigMetadata = botRenderingConfigMetadata;
    if (botInfrastructureDiagnostics != null)
      result.botInfrastructureDiagnostics = botInfrastructureDiagnostics;
    if (aiMediaCollectionMetadata != null)
      result.aiMediaCollectionMetadata = aiMediaCollectionMetadata;
    if (commandMetadata != null) result.commandMetadata = commandMetadata;
    if (resolvedToolCallMetadata != null)
      result.resolvedToolCallMetadata = resolvedToolCallMetadata;
    if (subscriptionUpsellMetadata != null)
      result.subscriptionUpsellMetadata = subscriptionUpsellMetadata;
    if (pttPromptMetadata != null) result.pttPromptMetadata = pttPromptMetadata;
    if (botHistoryShareMetadata != null)
      result.botHistoryShareMetadata = botHistoryShareMetadata;
    if (responseStoppedByUser != null)
      result.responseStoppedByUser = responseStoppedByUser;
    if (interjectionMetadata != null)
      result.interjectionMetadata = interjectionMetadata;
    if (responsePartMetadata != null)
      result.responsePartMetadata = responsePartMetadata;
    if (promptTemplateMetadata != null)
      result.promptTemplateMetadata = promptTemplateMetadata;
    if (internalMetadata != null) result.internalMetadata = internalMetadata;
    return result;
  }

  BotMetadata._();

  factory BotMetadata.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BotMetadata()..mergeFromBuffer(data, registry);
  factory BotMetadata.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BotMetadata()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'BotMetadata',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufsAICommon'),
      createEmptyInstance: BotMetadata.$_createMessage)
    ..aOS(2, _omitFieldNames ? '' : 'personaID', protoName: 'personaID')
    ..aOM<BotPluginMetadata>(3, _omitFieldNames ? '' : 'pluginMetadata',
        protoName: 'pluginMetadata',
        subBuilder: BotPluginMetadata.$_createMessage)
    ..aOM<BotSuggestedPromptMetadata>(
        4, _omitFieldNames ? '' : 'suggestedPromptMetadata',
        protoName: 'suggestedPromptMetadata',
        subBuilder: BotSuggestedPromptMetadata.$_createMessage)
    ..aOS(5, _omitFieldNames ? '' : 'invokerJID', protoName: 'invokerJID')
    ..aOM<BotSessionMetadata>(6, _omitFieldNames ? '' : 'sessionMetadata',
        protoName: 'sessionMetadata',
        subBuilder: BotSessionMetadata.$_createMessage)
    ..aOM<BotMemuMetadata>(7, _omitFieldNames ? '' : 'memuMetadata',
        protoName: 'memuMetadata', subBuilder: BotMemuMetadata.$_createMessage)
    ..aOS(8, _omitFieldNames ? '' : 'timezone')
    ..aOM<BotReminderMetadata>(9, _omitFieldNames ? '' : 'reminderMetadata',
        protoName: 'reminderMetadata',
        subBuilder: BotReminderMetadata.$_createMessage)
    ..aOM<BotModelMetadata>(10, _omitFieldNames ? '' : 'modelMetadata',
        protoName: 'modelMetadata',
        subBuilder: BotModelMetadata.$_createMessage)
    ..aOS(11, _omitFieldNames ? '' : 'messageDisclaimerText',
        protoName: 'messageDisclaimerText')
    ..aOM<BotProgressIndicatorMetadata>(
        12, _omitFieldNames ? '' : 'progressIndicatorMetadata',
        protoName: 'progressIndicatorMetadata',
        subBuilder: BotProgressIndicatorMetadata.$_createMessage)
    ..aOM<BotCapabilityMetadata>(
        13, _omitFieldNames ? '' : 'capabilityMetadata',
        protoName: 'capabilityMetadata',
        subBuilder: BotCapabilityMetadata.$_createMessage)
    ..aOM<BotImagineMetadata>(14, _omitFieldNames ? '' : 'imagineMetadata',
        protoName: 'imagineMetadata',
        subBuilder: BotImagineMetadata.$_createMessage)
    ..aOM<BotMemoryMetadata>(15, _omitFieldNames ? '' : 'memoryMetadata',
        protoName: 'memoryMetadata',
        subBuilder: BotMemoryMetadata.$_createMessage)
    ..aOM<BotRenderingMetadata>(16, _omitFieldNames ? '' : 'renderingMetadata',
        protoName: 'renderingMetadata',
        subBuilder: BotRenderingMetadata.$_createMessage)
    ..aOM<BotMetricsMetadata>(17, _omitFieldNames ? '' : 'botMetricsMetadata',
        protoName: 'botMetricsMetadata',
        subBuilder: BotMetricsMetadata.$_createMessage)
    ..aOM<BotLinkedAccountsMetadata>(
        18, _omitFieldNames ? '' : 'botLinkedAccountsMetadata',
        protoName: 'botLinkedAccountsMetadata',
        subBuilder: BotLinkedAccountsMetadata.$_createMessage)
    ..aOM<BotSourcesMetadata>(
        19, _omitFieldNames ? '' : 'richResponseSourcesMetadata',
        protoName: 'richResponseSourcesMetadata',
        subBuilder: BotSourcesMetadata.$_createMessage)
    ..a<$core.List<$core.int>>(
        20, _omitFieldNames ? '' : 'aiConversationContext', $pb.PbFieldType.OY,
        protoName: 'aiConversationContext')
    ..aOM<BotPromotionMessageMetadata>(
        21, _omitFieldNames ? '' : 'botPromotionMessageMetadata',
        protoName: 'botPromotionMessageMetadata',
        subBuilder: BotPromotionMessageMetadata.$_createMessage)
    ..aOM<BotModeSelectionMetadata>(
        22, _omitFieldNames ? '' : 'botModeSelectionMetadata',
        protoName: 'botModeSelectionMetadata',
        subBuilder: BotModeSelectionMetadata.$_createMessage)
    ..aOM<BotQuotaMetadata>(23, _omitFieldNames ? '' : 'botQuotaMetadata',
        protoName: 'botQuotaMetadata',
        subBuilder: BotQuotaMetadata.$_createMessage)
    ..aOM<BotAgeCollectionMetadata>(
        24, _omitFieldNames ? '' : 'botAgeCollectionMetadata',
        protoName: 'botAgeCollectionMetadata',
        subBuilder: BotAgeCollectionMetadata.$_createMessage)
    ..aOS(25, _omitFieldNames ? '' : 'conversationStarterPromptID',
        protoName: 'conversationStarterPromptID')
    ..aOS(26, _omitFieldNames ? '' : 'botResponseID',
        protoName: 'botResponseID')
    ..aOM<BotSignatureVerificationMetadata>(
        27, _omitFieldNames ? '' : 'verificationMetadata',
        protoName: 'verificationMetadata',
        subBuilder: BotSignatureVerificationMetadata.$_createMessage)
    ..aOM<BotUnifiedResponseMutation>(
        28, _omitFieldNames ? '' : 'unifiedResponseMutation',
        protoName: 'unifiedResponseMutation',
        subBuilder: BotUnifiedResponseMutation.$_createMessage)
    ..aOM<BotMessageOriginMetadata>(
        29, _omitFieldNames ? '' : 'botMessageOriginMetadata',
        protoName: 'botMessageOriginMetadata',
        subBuilder: BotMessageOriginMetadata.$_createMessage)
    ..aOM<InThreadSurveyMetadata>(
        30, _omitFieldNames ? '' : 'inThreadSurveyMetadata',
        protoName: 'inThreadSurveyMetadata',
        subBuilder: InThreadSurveyMetadata.$_createMessage)
    ..aOM<AIThreadInfo>(31, _omitFieldNames ? '' : 'botThreadInfo',
        protoName: 'botThreadInfo', subBuilder: AIThreadInfo.$_createMessage)
    ..aOM<AIRegenerateMetadata>(32, _omitFieldNames ? '' : 'regenerateMetadata',
        protoName: 'regenerateMetadata',
        subBuilder: AIRegenerateMetadata.$_createMessage)
    ..aOM<SessionTransparencyMetadata>(
        33, _omitFieldNames ? '' : 'sessionTransparencyMetadata',
        protoName: 'sessionTransparencyMetadata',
        subBuilder: SessionTransparencyMetadata.$_createMessage)
    ..aOM<BotDocumentMessageMetadata>(
        34, _omitFieldNames ? '' : 'botDocumentMessageMetadata',
        protoName: 'botDocumentMessageMetadata',
        subBuilder: BotDocumentMessageMetadata.$_createMessage)
    ..aOM<BotGroupMetadata>(35, _omitFieldNames ? '' : 'botGroupMetadata',
        protoName: 'botGroupMetadata',
        subBuilder: BotGroupMetadata.$_createMessage)
    ..aOM<BotRenderingConfigMetadata>(
        36, _omitFieldNames ? '' : 'botRenderingConfigMetadata',
        protoName: 'botRenderingConfigMetadata',
        subBuilder: BotRenderingConfigMetadata.$_createMessage)
    ..aOM<BotInfrastructureDiagnostics>(
        37, _omitFieldNames ? '' : 'botInfrastructureDiagnostics',
        protoName: 'botInfrastructureDiagnostics',
        subBuilder: BotInfrastructureDiagnostics.$_createMessage)
    ..aOM<AIMediaCollectionMetadata>(
        38, _omitFieldNames ? '' : 'aiMediaCollectionMetadata',
        protoName: 'aiMediaCollectionMetadata',
        subBuilder: AIMediaCollectionMetadata.$_createMessage)
    ..aOM<BotCommandMetadata>(39, _omitFieldNames ? '' : 'commandMetadata',
        protoName: 'commandMetadata',
        subBuilder: BotCommandMetadata.$_createMessage)
    ..aOM<BotResolvedToolCallMetadata>(
        40, _omitFieldNames ? '' : 'resolvedToolCallMetadata',
        protoName: 'resolvedToolCallMetadata',
        subBuilder: BotResolvedToolCallMetadata.$_createMessage)
    ..aOM<AISubscriptionUpsellMetadata>(
        41, _omitFieldNames ? '' : 'subscriptionUpsellMetadata',
        protoName: 'subscriptionUpsellMetadata',
        subBuilder: AISubscriptionUpsellMetadata.$_createMessage)
    ..aOM<BotPttPromptMetadata>(42, _omitFieldNames ? '' : 'pttPromptMetadata',
        protoName: 'pttPromptMetadata',
        subBuilder: BotPttPromptMetadata.$_createMessage)
    ..aOM<BotHistoryShareMetadata>(
        43, _omitFieldNames ? '' : 'botHistoryShareMetadata',
        protoName: 'botHistoryShareMetadata',
        subBuilder: BotHistoryShareMetadata.$_createMessage)
    ..aOB(44, _omitFieldNames ? '' : 'responseStoppedByUser',
        protoName: 'responseStoppedByUser')
    ..aOM<BotInterjectionMetadata>(
        45, _omitFieldNames ? '' : 'interjectionMetadata',
        protoName: 'interjectionMetadata',
        subBuilder: BotInterjectionMetadata.$_createMessage)
    ..aOM<BotResponsePartMetadata>(
        46, _omitFieldNames ? '' : 'responsePartMetadata',
        protoName: 'responsePartMetadata',
        subBuilder: BotResponsePartMetadata.$_createMessage)
    ..aOM<BotPromptTemplateMetadata>(
        47, _omitFieldNames ? '' : 'promptTemplateMetadata',
        protoName: 'promptTemplateMetadata',
        subBuilder: BotPromptTemplateMetadata.$_createMessage)
    ..a<$core.List<$core.int>>(
        999, _omitFieldNames ? '' : 'internalMetadata', $pb.PbFieldType.OY,
        protoName: 'internalMetadata')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BotMetadata clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BotMetadata copyWith(void Function(BotMetadata) updates) =>
      super.copyWith((message) => updates(message as BotMetadata))
          as BotMetadata;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use BotMetadata() / BotMetadata.new instead')
  static BotMetadata create() => BotMetadata._();
  static $pb.GeneratedMessage $_createMessage() => BotMetadata._();
  @$core.override
  BotMetadata createEmptyInstance() => BotMetadata._();
  @$core.pragma('dart2js:noInline')
  static BotMetadata getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<BotMetadata>(
          BotMetadata.$_createMessage);
  static BotMetadata? _defaultInstance;

  @$pb.TagNumber(2)
  $core.String get personaID => $_getSZ(0);
  @$pb.TagNumber(2)
  set personaID($core.String value) => $_setString(0, value);
  @$pb.TagNumber(2)
  $core.bool hasPersonaID() => $_has(0);
  @$pb.TagNumber(2)
  void clearPersonaID() => $_clearField(2);

  @$pb.TagNumber(3)
  BotPluginMetadata get pluginMetadata => $_getN(1);
  @$pb.TagNumber(3)
  set pluginMetadata(BotPluginMetadata value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasPluginMetadata() => $_has(1);
  @$pb.TagNumber(3)
  void clearPluginMetadata() => $_clearField(3);
  @$pb.TagNumber(3)
  BotPluginMetadata ensurePluginMetadata() => $_ensure(1);

  @$pb.TagNumber(4)
  BotSuggestedPromptMetadata get suggestedPromptMetadata => $_getN(2);
  @$pb.TagNumber(4)
  set suggestedPromptMetadata(BotSuggestedPromptMetadata value) =>
      $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasSuggestedPromptMetadata() => $_has(2);
  @$pb.TagNumber(4)
  void clearSuggestedPromptMetadata() => $_clearField(4);
  @$pb.TagNumber(4)
  BotSuggestedPromptMetadata ensureSuggestedPromptMetadata() => $_ensure(2);

  @$pb.TagNumber(5)
  $core.String get invokerJID => $_getSZ(3);
  @$pb.TagNumber(5)
  set invokerJID($core.String value) => $_setString(3, value);
  @$pb.TagNumber(5)
  $core.bool hasInvokerJID() => $_has(3);
  @$pb.TagNumber(5)
  void clearInvokerJID() => $_clearField(5);

  @$pb.TagNumber(6)
  BotSessionMetadata get sessionMetadata => $_getN(4);
  @$pb.TagNumber(6)
  set sessionMetadata(BotSessionMetadata value) => $_setField(6, value);
  @$pb.TagNumber(6)
  $core.bool hasSessionMetadata() => $_has(4);
  @$pb.TagNumber(6)
  void clearSessionMetadata() => $_clearField(6);
  @$pb.TagNumber(6)
  BotSessionMetadata ensureSessionMetadata() => $_ensure(4);

  @$pb.TagNumber(7)
  BotMemuMetadata get memuMetadata => $_getN(5);
  @$pb.TagNumber(7)
  set memuMetadata(BotMemuMetadata value) => $_setField(7, value);
  @$pb.TagNumber(7)
  $core.bool hasMemuMetadata() => $_has(5);
  @$pb.TagNumber(7)
  void clearMemuMetadata() => $_clearField(7);
  @$pb.TagNumber(7)
  BotMemuMetadata ensureMemuMetadata() => $_ensure(5);

  @$pb.TagNumber(8)
  $core.String get timezone => $_getSZ(6);
  @$pb.TagNumber(8)
  set timezone($core.String value) => $_setString(6, value);
  @$pb.TagNumber(8)
  $core.bool hasTimezone() => $_has(6);
  @$pb.TagNumber(8)
  void clearTimezone() => $_clearField(8);

  @$pb.TagNumber(9)
  BotReminderMetadata get reminderMetadata => $_getN(7);
  @$pb.TagNumber(9)
  set reminderMetadata(BotReminderMetadata value) => $_setField(9, value);
  @$pb.TagNumber(9)
  $core.bool hasReminderMetadata() => $_has(7);
  @$pb.TagNumber(9)
  void clearReminderMetadata() => $_clearField(9);
  @$pb.TagNumber(9)
  BotReminderMetadata ensureReminderMetadata() => $_ensure(7);

  @$pb.TagNumber(10)
  BotModelMetadata get modelMetadata => $_getN(8);
  @$pb.TagNumber(10)
  set modelMetadata(BotModelMetadata value) => $_setField(10, value);
  @$pb.TagNumber(10)
  $core.bool hasModelMetadata() => $_has(8);
  @$pb.TagNumber(10)
  void clearModelMetadata() => $_clearField(10);
  @$pb.TagNumber(10)
  BotModelMetadata ensureModelMetadata() => $_ensure(8);

  @$pb.TagNumber(11)
  $core.String get messageDisclaimerText => $_getSZ(9);
  @$pb.TagNumber(11)
  set messageDisclaimerText($core.String value) => $_setString(9, value);
  @$pb.TagNumber(11)
  $core.bool hasMessageDisclaimerText() => $_has(9);
  @$pb.TagNumber(11)
  void clearMessageDisclaimerText() => $_clearField(11);

  @$pb.TagNumber(12)
  BotProgressIndicatorMetadata get progressIndicatorMetadata => $_getN(10);
  @$pb.TagNumber(12)
  set progressIndicatorMetadata(BotProgressIndicatorMetadata value) =>
      $_setField(12, value);
  @$pb.TagNumber(12)
  $core.bool hasProgressIndicatorMetadata() => $_has(10);
  @$pb.TagNumber(12)
  void clearProgressIndicatorMetadata() => $_clearField(12);
  @$pb.TagNumber(12)
  BotProgressIndicatorMetadata ensureProgressIndicatorMetadata() =>
      $_ensure(10);

  @$pb.TagNumber(13)
  BotCapabilityMetadata get capabilityMetadata => $_getN(11);
  @$pb.TagNumber(13)
  set capabilityMetadata(BotCapabilityMetadata value) => $_setField(13, value);
  @$pb.TagNumber(13)
  $core.bool hasCapabilityMetadata() => $_has(11);
  @$pb.TagNumber(13)
  void clearCapabilityMetadata() => $_clearField(13);
  @$pb.TagNumber(13)
  BotCapabilityMetadata ensureCapabilityMetadata() => $_ensure(11);

  @$pb.TagNumber(14)
  BotImagineMetadata get imagineMetadata => $_getN(12);
  @$pb.TagNumber(14)
  set imagineMetadata(BotImagineMetadata value) => $_setField(14, value);
  @$pb.TagNumber(14)
  $core.bool hasImagineMetadata() => $_has(12);
  @$pb.TagNumber(14)
  void clearImagineMetadata() => $_clearField(14);
  @$pb.TagNumber(14)
  BotImagineMetadata ensureImagineMetadata() => $_ensure(12);

  @$pb.TagNumber(15)
  BotMemoryMetadata get memoryMetadata => $_getN(13);
  @$pb.TagNumber(15)
  set memoryMetadata(BotMemoryMetadata value) => $_setField(15, value);
  @$pb.TagNumber(15)
  $core.bool hasMemoryMetadata() => $_has(13);
  @$pb.TagNumber(15)
  void clearMemoryMetadata() => $_clearField(15);
  @$pb.TagNumber(15)
  BotMemoryMetadata ensureMemoryMetadata() => $_ensure(13);

  @$pb.TagNumber(16)
  BotRenderingMetadata get renderingMetadata => $_getN(14);
  @$pb.TagNumber(16)
  set renderingMetadata(BotRenderingMetadata value) => $_setField(16, value);
  @$pb.TagNumber(16)
  $core.bool hasRenderingMetadata() => $_has(14);
  @$pb.TagNumber(16)
  void clearRenderingMetadata() => $_clearField(16);
  @$pb.TagNumber(16)
  BotRenderingMetadata ensureRenderingMetadata() => $_ensure(14);

  @$pb.TagNumber(17)
  BotMetricsMetadata get botMetricsMetadata => $_getN(15);
  @$pb.TagNumber(17)
  set botMetricsMetadata(BotMetricsMetadata value) => $_setField(17, value);
  @$pb.TagNumber(17)
  $core.bool hasBotMetricsMetadata() => $_has(15);
  @$pb.TagNumber(17)
  void clearBotMetricsMetadata() => $_clearField(17);
  @$pb.TagNumber(17)
  BotMetricsMetadata ensureBotMetricsMetadata() => $_ensure(15);

  @$pb.TagNumber(18)
  BotLinkedAccountsMetadata get botLinkedAccountsMetadata => $_getN(16);
  @$pb.TagNumber(18)
  set botLinkedAccountsMetadata(BotLinkedAccountsMetadata value) =>
      $_setField(18, value);
  @$pb.TagNumber(18)
  $core.bool hasBotLinkedAccountsMetadata() => $_has(16);
  @$pb.TagNumber(18)
  void clearBotLinkedAccountsMetadata() => $_clearField(18);
  @$pb.TagNumber(18)
  BotLinkedAccountsMetadata ensureBotLinkedAccountsMetadata() => $_ensure(16);

  @$pb.TagNumber(19)
  BotSourcesMetadata get richResponseSourcesMetadata => $_getN(17);
  @$pb.TagNumber(19)
  set richResponseSourcesMetadata(BotSourcesMetadata value) =>
      $_setField(19, value);
  @$pb.TagNumber(19)
  $core.bool hasRichResponseSourcesMetadata() => $_has(17);
  @$pb.TagNumber(19)
  void clearRichResponseSourcesMetadata() => $_clearField(19);
  @$pb.TagNumber(19)
  BotSourcesMetadata ensureRichResponseSourcesMetadata() => $_ensure(17);

  @$pb.TagNumber(20)
  $core.List<$core.int> get aiConversationContext => $_getN(18);
  @$pb.TagNumber(20)
  set aiConversationContext($core.List<$core.int> value) =>
      $_setBytes(18, value);
  @$pb.TagNumber(20)
  $core.bool hasAiConversationContext() => $_has(18);
  @$pb.TagNumber(20)
  void clearAiConversationContext() => $_clearField(20);

  @$pb.TagNumber(21)
  BotPromotionMessageMetadata get botPromotionMessageMetadata => $_getN(19);
  @$pb.TagNumber(21)
  set botPromotionMessageMetadata(BotPromotionMessageMetadata value) =>
      $_setField(21, value);
  @$pb.TagNumber(21)
  $core.bool hasBotPromotionMessageMetadata() => $_has(19);
  @$pb.TagNumber(21)
  void clearBotPromotionMessageMetadata() => $_clearField(21);
  @$pb.TagNumber(21)
  BotPromotionMessageMetadata ensureBotPromotionMessageMetadata() =>
      $_ensure(19);

  @$pb.TagNumber(22)
  BotModeSelectionMetadata get botModeSelectionMetadata => $_getN(20);
  @$pb.TagNumber(22)
  set botModeSelectionMetadata(BotModeSelectionMetadata value) =>
      $_setField(22, value);
  @$pb.TagNumber(22)
  $core.bool hasBotModeSelectionMetadata() => $_has(20);
  @$pb.TagNumber(22)
  void clearBotModeSelectionMetadata() => $_clearField(22);
  @$pb.TagNumber(22)
  BotModeSelectionMetadata ensureBotModeSelectionMetadata() => $_ensure(20);

  @$pb.TagNumber(23)
  BotQuotaMetadata get botQuotaMetadata => $_getN(21);
  @$pb.TagNumber(23)
  set botQuotaMetadata(BotQuotaMetadata value) => $_setField(23, value);
  @$pb.TagNumber(23)
  $core.bool hasBotQuotaMetadata() => $_has(21);
  @$pb.TagNumber(23)
  void clearBotQuotaMetadata() => $_clearField(23);
  @$pb.TagNumber(23)
  BotQuotaMetadata ensureBotQuotaMetadata() => $_ensure(21);

  @$pb.TagNumber(24)
  BotAgeCollectionMetadata get botAgeCollectionMetadata => $_getN(22);
  @$pb.TagNumber(24)
  set botAgeCollectionMetadata(BotAgeCollectionMetadata value) =>
      $_setField(24, value);
  @$pb.TagNumber(24)
  $core.bool hasBotAgeCollectionMetadata() => $_has(22);
  @$pb.TagNumber(24)
  void clearBotAgeCollectionMetadata() => $_clearField(24);
  @$pb.TagNumber(24)
  BotAgeCollectionMetadata ensureBotAgeCollectionMetadata() => $_ensure(22);

  @$pb.TagNumber(25)
  $core.String get conversationStarterPromptID => $_getSZ(23);
  @$pb.TagNumber(25)
  set conversationStarterPromptID($core.String value) => $_setString(23, value);
  @$pb.TagNumber(25)
  $core.bool hasConversationStarterPromptID() => $_has(23);
  @$pb.TagNumber(25)
  void clearConversationStarterPromptID() => $_clearField(25);

  @$pb.TagNumber(26)
  $core.String get botResponseID => $_getSZ(24);
  @$pb.TagNumber(26)
  set botResponseID($core.String value) => $_setString(24, value);
  @$pb.TagNumber(26)
  $core.bool hasBotResponseID() => $_has(24);
  @$pb.TagNumber(26)
  void clearBotResponseID() => $_clearField(26);

  @$pb.TagNumber(27)
  BotSignatureVerificationMetadata get verificationMetadata => $_getN(25);
  @$pb.TagNumber(27)
  set verificationMetadata(BotSignatureVerificationMetadata value) =>
      $_setField(27, value);
  @$pb.TagNumber(27)
  $core.bool hasVerificationMetadata() => $_has(25);
  @$pb.TagNumber(27)
  void clearVerificationMetadata() => $_clearField(27);
  @$pb.TagNumber(27)
  BotSignatureVerificationMetadata ensureVerificationMetadata() => $_ensure(25);

  @$pb.TagNumber(28)
  BotUnifiedResponseMutation get unifiedResponseMutation => $_getN(26);
  @$pb.TagNumber(28)
  set unifiedResponseMutation(BotUnifiedResponseMutation value) =>
      $_setField(28, value);
  @$pb.TagNumber(28)
  $core.bool hasUnifiedResponseMutation() => $_has(26);
  @$pb.TagNumber(28)
  void clearUnifiedResponseMutation() => $_clearField(28);
  @$pb.TagNumber(28)
  BotUnifiedResponseMutation ensureUnifiedResponseMutation() => $_ensure(26);

  @$pb.TagNumber(29)
  BotMessageOriginMetadata get botMessageOriginMetadata => $_getN(27);
  @$pb.TagNumber(29)
  set botMessageOriginMetadata(BotMessageOriginMetadata value) =>
      $_setField(29, value);
  @$pb.TagNumber(29)
  $core.bool hasBotMessageOriginMetadata() => $_has(27);
  @$pb.TagNumber(29)
  void clearBotMessageOriginMetadata() => $_clearField(29);
  @$pb.TagNumber(29)
  BotMessageOriginMetadata ensureBotMessageOriginMetadata() => $_ensure(27);

  @$pb.TagNumber(30)
  InThreadSurveyMetadata get inThreadSurveyMetadata => $_getN(28);
  @$pb.TagNumber(30)
  set inThreadSurveyMetadata(InThreadSurveyMetadata value) =>
      $_setField(30, value);
  @$pb.TagNumber(30)
  $core.bool hasInThreadSurveyMetadata() => $_has(28);
  @$pb.TagNumber(30)
  void clearInThreadSurveyMetadata() => $_clearField(30);
  @$pb.TagNumber(30)
  InThreadSurveyMetadata ensureInThreadSurveyMetadata() => $_ensure(28);

  @$pb.TagNumber(31)
  AIThreadInfo get botThreadInfo => $_getN(29);
  @$pb.TagNumber(31)
  set botThreadInfo(AIThreadInfo value) => $_setField(31, value);
  @$pb.TagNumber(31)
  $core.bool hasBotThreadInfo() => $_has(29);
  @$pb.TagNumber(31)
  void clearBotThreadInfo() => $_clearField(31);
  @$pb.TagNumber(31)
  AIThreadInfo ensureBotThreadInfo() => $_ensure(29);

  @$pb.TagNumber(32)
  AIRegenerateMetadata get regenerateMetadata => $_getN(30);
  @$pb.TagNumber(32)
  set regenerateMetadata(AIRegenerateMetadata value) => $_setField(32, value);
  @$pb.TagNumber(32)
  $core.bool hasRegenerateMetadata() => $_has(30);
  @$pb.TagNumber(32)
  void clearRegenerateMetadata() => $_clearField(32);
  @$pb.TagNumber(32)
  AIRegenerateMetadata ensureRegenerateMetadata() => $_ensure(30);

  @$pb.TagNumber(33)
  SessionTransparencyMetadata get sessionTransparencyMetadata => $_getN(31);
  @$pb.TagNumber(33)
  set sessionTransparencyMetadata(SessionTransparencyMetadata value) =>
      $_setField(33, value);
  @$pb.TagNumber(33)
  $core.bool hasSessionTransparencyMetadata() => $_has(31);
  @$pb.TagNumber(33)
  void clearSessionTransparencyMetadata() => $_clearField(33);
  @$pb.TagNumber(33)
  SessionTransparencyMetadata ensureSessionTransparencyMetadata() =>
      $_ensure(31);

  @$pb.TagNumber(34)
  BotDocumentMessageMetadata get botDocumentMessageMetadata => $_getN(32);
  @$pb.TagNumber(34)
  set botDocumentMessageMetadata(BotDocumentMessageMetadata value) =>
      $_setField(34, value);
  @$pb.TagNumber(34)
  $core.bool hasBotDocumentMessageMetadata() => $_has(32);
  @$pb.TagNumber(34)
  void clearBotDocumentMessageMetadata() => $_clearField(34);
  @$pb.TagNumber(34)
  BotDocumentMessageMetadata ensureBotDocumentMessageMetadata() => $_ensure(32);

  @$pb.TagNumber(35)
  BotGroupMetadata get botGroupMetadata => $_getN(33);
  @$pb.TagNumber(35)
  set botGroupMetadata(BotGroupMetadata value) => $_setField(35, value);
  @$pb.TagNumber(35)
  $core.bool hasBotGroupMetadata() => $_has(33);
  @$pb.TagNumber(35)
  void clearBotGroupMetadata() => $_clearField(35);
  @$pb.TagNumber(35)
  BotGroupMetadata ensureBotGroupMetadata() => $_ensure(33);

  @$pb.TagNumber(36)
  BotRenderingConfigMetadata get botRenderingConfigMetadata => $_getN(34);
  @$pb.TagNumber(36)
  set botRenderingConfigMetadata(BotRenderingConfigMetadata value) =>
      $_setField(36, value);
  @$pb.TagNumber(36)
  $core.bool hasBotRenderingConfigMetadata() => $_has(34);
  @$pb.TagNumber(36)
  void clearBotRenderingConfigMetadata() => $_clearField(36);
  @$pb.TagNumber(36)
  BotRenderingConfigMetadata ensureBotRenderingConfigMetadata() => $_ensure(34);

  @$pb.TagNumber(37)
  BotInfrastructureDiagnostics get botInfrastructureDiagnostics => $_getN(35);
  @$pb.TagNumber(37)
  set botInfrastructureDiagnostics(BotInfrastructureDiagnostics value) =>
      $_setField(37, value);
  @$pb.TagNumber(37)
  $core.bool hasBotInfrastructureDiagnostics() => $_has(35);
  @$pb.TagNumber(37)
  void clearBotInfrastructureDiagnostics() => $_clearField(37);
  @$pb.TagNumber(37)
  BotInfrastructureDiagnostics ensureBotInfrastructureDiagnostics() =>
      $_ensure(35);

  @$pb.TagNumber(38)
  AIMediaCollectionMetadata get aiMediaCollectionMetadata => $_getN(36);
  @$pb.TagNumber(38)
  set aiMediaCollectionMetadata(AIMediaCollectionMetadata value) =>
      $_setField(38, value);
  @$pb.TagNumber(38)
  $core.bool hasAiMediaCollectionMetadata() => $_has(36);
  @$pb.TagNumber(38)
  void clearAiMediaCollectionMetadata() => $_clearField(38);
  @$pb.TagNumber(38)
  AIMediaCollectionMetadata ensureAiMediaCollectionMetadata() => $_ensure(36);

  @$pb.TagNumber(39)
  BotCommandMetadata get commandMetadata => $_getN(37);
  @$pb.TagNumber(39)
  set commandMetadata(BotCommandMetadata value) => $_setField(39, value);
  @$pb.TagNumber(39)
  $core.bool hasCommandMetadata() => $_has(37);
  @$pb.TagNumber(39)
  void clearCommandMetadata() => $_clearField(39);
  @$pb.TagNumber(39)
  BotCommandMetadata ensureCommandMetadata() => $_ensure(37);

  @$pb.TagNumber(40)
  BotResolvedToolCallMetadata get resolvedToolCallMetadata => $_getN(38);
  @$pb.TagNumber(40)
  set resolvedToolCallMetadata(BotResolvedToolCallMetadata value) =>
      $_setField(40, value);
  @$pb.TagNumber(40)
  $core.bool hasResolvedToolCallMetadata() => $_has(38);
  @$pb.TagNumber(40)
  void clearResolvedToolCallMetadata() => $_clearField(40);
  @$pb.TagNumber(40)
  BotResolvedToolCallMetadata ensureResolvedToolCallMetadata() => $_ensure(38);

  @$pb.TagNumber(41)
  AISubscriptionUpsellMetadata get subscriptionUpsellMetadata => $_getN(39);
  @$pb.TagNumber(41)
  set subscriptionUpsellMetadata(AISubscriptionUpsellMetadata value) =>
      $_setField(41, value);
  @$pb.TagNumber(41)
  $core.bool hasSubscriptionUpsellMetadata() => $_has(39);
  @$pb.TagNumber(41)
  void clearSubscriptionUpsellMetadata() => $_clearField(41);
  @$pb.TagNumber(41)
  AISubscriptionUpsellMetadata ensureSubscriptionUpsellMetadata() =>
      $_ensure(39);

  @$pb.TagNumber(42)
  BotPttPromptMetadata get pttPromptMetadata => $_getN(40);
  @$pb.TagNumber(42)
  set pttPromptMetadata(BotPttPromptMetadata value) => $_setField(42, value);
  @$pb.TagNumber(42)
  $core.bool hasPttPromptMetadata() => $_has(40);
  @$pb.TagNumber(42)
  void clearPttPromptMetadata() => $_clearField(42);
  @$pb.TagNumber(42)
  BotPttPromptMetadata ensurePttPromptMetadata() => $_ensure(40);

  @$pb.TagNumber(43)
  BotHistoryShareMetadata get botHistoryShareMetadata => $_getN(41);
  @$pb.TagNumber(43)
  set botHistoryShareMetadata(BotHistoryShareMetadata value) =>
      $_setField(43, value);
  @$pb.TagNumber(43)
  $core.bool hasBotHistoryShareMetadata() => $_has(41);
  @$pb.TagNumber(43)
  void clearBotHistoryShareMetadata() => $_clearField(43);
  @$pb.TagNumber(43)
  BotHistoryShareMetadata ensureBotHistoryShareMetadata() => $_ensure(41);

  @$pb.TagNumber(44)
  $core.bool get responseStoppedByUser => $_getBF(42);
  @$pb.TagNumber(44)
  set responseStoppedByUser($core.bool value) => $_setBool(42, value);
  @$pb.TagNumber(44)
  $core.bool hasResponseStoppedByUser() => $_has(42);
  @$pb.TagNumber(44)
  void clearResponseStoppedByUser() => $_clearField(44);

  @$pb.TagNumber(45)
  BotInterjectionMetadata get interjectionMetadata => $_getN(43);
  @$pb.TagNumber(45)
  set interjectionMetadata(BotInterjectionMetadata value) =>
      $_setField(45, value);
  @$pb.TagNumber(45)
  $core.bool hasInterjectionMetadata() => $_has(43);
  @$pb.TagNumber(45)
  void clearInterjectionMetadata() => $_clearField(45);
  @$pb.TagNumber(45)
  BotInterjectionMetadata ensureInterjectionMetadata() => $_ensure(43);

  @$pb.TagNumber(46)
  BotResponsePartMetadata get responsePartMetadata => $_getN(44);
  @$pb.TagNumber(46)
  set responsePartMetadata(BotResponsePartMetadata value) =>
      $_setField(46, value);
  @$pb.TagNumber(46)
  $core.bool hasResponsePartMetadata() => $_has(44);
  @$pb.TagNumber(46)
  void clearResponsePartMetadata() => $_clearField(46);
  @$pb.TagNumber(46)
  BotResponsePartMetadata ensureResponsePartMetadata() => $_ensure(44);

  @$pb.TagNumber(47)
  BotPromptTemplateMetadata get promptTemplateMetadata => $_getN(45);
  @$pb.TagNumber(47)
  set promptTemplateMetadata(BotPromptTemplateMetadata value) =>
      $_setField(47, value);
  @$pb.TagNumber(47)
  $core.bool hasPromptTemplateMetadata() => $_has(45);
  @$pb.TagNumber(47)
  void clearPromptTemplateMetadata() => $_clearField(47);
  @$pb.TagNumber(47)
  BotPromptTemplateMetadata ensurePromptTemplateMetadata() => $_ensure(45);

  @$pb.TagNumber(999)
  $core.List<$core.int> get internalMetadata => $_getN(46);
  @$pb.TagNumber(999)
  set internalMetadata($core.List<$core.int> value) => $_setBytes(46, value);
  @$pb.TagNumber(999)
  $core.bool hasInternalMetadata() => $_has(46);
  @$pb.TagNumber(999)
  void clearInternalMetadata() => $_clearField(999);
}

class AISubscriptionUpsellMetadata extends $pb.GeneratedMessage {
  factory AISubscriptionUpsellMetadata({
    AISubscriptionRequestType? requestType,
  }) {
    final result = AISubscriptionUpsellMetadata._();
    if (requestType != null) result.requestType = requestType;
    return result;
  }

  AISubscriptionUpsellMetadata._();

  factory AISubscriptionUpsellMetadata.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AISubscriptionUpsellMetadata()..mergeFromBuffer(data, registry);
  factory AISubscriptionUpsellMetadata.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AISubscriptionUpsellMetadata()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'AISubscriptionUpsellMetadata',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufsAICommon'),
      createEmptyInstance: AISubscriptionUpsellMetadata.$_createMessage)
    ..aE<AISubscriptionRequestType>(1, _omitFieldNames ? '' : 'requestType',
        protoName: 'requestType', enumValues: AISubscriptionRequestType.values)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AISubscriptionUpsellMetadata clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AISubscriptionUpsellMetadata copyWith(
          void Function(AISubscriptionUpsellMetadata) updates) =>
      super.copyWith(
              (message) => updates(message as AISubscriptionUpsellMetadata))
          as AISubscriptionUpsellMetadata;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use AISubscriptionUpsellMetadata() / AISubscriptionUpsellMetadata.new instead')
  static AISubscriptionUpsellMetadata create() =>
      AISubscriptionUpsellMetadata._();
  static $pb.GeneratedMessage $_createMessage() =>
      AISubscriptionUpsellMetadata._();
  @$core.override
  AISubscriptionUpsellMetadata createEmptyInstance() =>
      AISubscriptionUpsellMetadata._();
  @$core.pragma('dart2js:noInline')
  static AISubscriptionUpsellMetadata getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<AISubscriptionUpsellMetadata>(
          AISubscriptionUpsellMetadata.$_createMessage);
  static AISubscriptionUpsellMetadata? _defaultInstance;

  @$pb.TagNumber(1)
  AISubscriptionRequestType get requestType => $_getN(0);
  @$pb.TagNumber(1)
  set requestType(AISubscriptionRequestType value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasRequestType() => $_has(0);
  @$pb.TagNumber(1)
  void clearRequestType() => $_clearField(1);
}

class BotGroupMetadata extends $pb.GeneratedMessage {
  factory BotGroupMetadata({
    $core.Iterable<BotGroupParticipantMetadata>? participantsMetadata,
  }) {
    final result = BotGroupMetadata._();
    if (participantsMetadata != null)
      result.participantsMetadata.addAll(participantsMetadata);
    return result;
  }

  BotGroupMetadata._();

  factory BotGroupMetadata.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BotGroupMetadata()..mergeFromBuffer(data, registry);
  factory BotGroupMetadata.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BotGroupMetadata()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'BotGroupMetadata',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufsAICommon'),
      createEmptyInstance: BotGroupMetadata.$_createMessage)
    ..pPM<BotGroupParticipantMetadata>(
        1, _omitFieldNames ? '' : 'participantsMetadata',
        protoName: 'participantsMetadata',
        subBuilder: BotGroupParticipantMetadata.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BotGroupMetadata clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BotGroupMetadata copyWith(void Function(BotGroupMetadata) updates) =>
      super.copyWith((message) => updates(message as BotGroupMetadata))
          as BotGroupMetadata;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use BotGroupMetadata() / BotGroupMetadata.new instead')
  static BotGroupMetadata create() => BotGroupMetadata._();
  static $pb.GeneratedMessage $_createMessage() => BotGroupMetadata._();
  @$core.override
  BotGroupMetadata createEmptyInstance() => BotGroupMetadata._();
  @$core.pragma('dart2js:noInline')
  static BotGroupMetadata getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<BotGroupMetadata>(
          BotGroupMetadata.$_createMessage);
  static BotGroupMetadata? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<BotGroupParticipantMetadata> get participantsMetadata =>
      $_getList(0);
}

class BotHistoryShareMetadata extends $pb.GeneratedMessage {
  factory BotHistoryShareMetadata({
    $core.Iterable<BotGroupParticipantMetadata>? participantsMetadata,
  }) {
    final result = BotHistoryShareMetadata._();
    if (participantsMetadata != null)
      result.participantsMetadata.addAll(participantsMetadata);
    return result;
  }

  BotHistoryShareMetadata._();

  factory BotHistoryShareMetadata.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BotHistoryShareMetadata()..mergeFromBuffer(data, registry);
  factory BotHistoryShareMetadata.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BotHistoryShareMetadata()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'BotHistoryShareMetadata',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufsAICommon'),
      createEmptyInstance: BotHistoryShareMetadata.$_createMessage)
    ..pPM<BotGroupParticipantMetadata>(
        1, _omitFieldNames ? '' : 'participantsMetadata',
        protoName: 'participantsMetadata',
        subBuilder: BotGroupParticipantMetadata.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BotHistoryShareMetadata clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BotHistoryShareMetadata copyWith(
          void Function(BotHistoryShareMetadata) updates) =>
      super.copyWith((message) => updates(message as BotHistoryShareMetadata))
          as BotHistoryShareMetadata;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use BotHistoryShareMetadata() / BotHistoryShareMetadata.new instead')
  static BotHistoryShareMetadata create() => BotHistoryShareMetadata._();
  static $pb.GeneratedMessage $_createMessage() => BotHistoryShareMetadata._();
  @$core.override
  BotHistoryShareMetadata createEmptyInstance() => BotHistoryShareMetadata._();
  @$core.pragma('dart2js:noInline')
  static BotHistoryShareMetadata getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<BotHistoryShareMetadata>(
          BotHistoryShareMetadata.$_createMessage);
  static BotHistoryShareMetadata? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<BotGroupParticipantMetadata> get participantsMetadata =>
      $_getList(0);
}

class BotRenderingConfigMetadata extends $pb.GeneratedMessage {
  factory BotRenderingConfigMetadata({
    $core.String? bloksVersioningID,
    $core.double? pixelDensity,
  }) {
    final result = BotRenderingConfigMetadata._();
    if (bloksVersioningID != null) result.bloksVersioningID = bloksVersioningID;
    if (pixelDensity != null) result.pixelDensity = pixelDensity;
    return result;
  }

  BotRenderingConfigMetadata._();

  factory BotRenderingConfigMetadata.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BotRenderingConfigMetadata()..mergeFromBuffer(data, registry);
  factory BotRenderingConfigMetadata.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BotRenderingConfigMetadata()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'BotRenderingConfigMetadata',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufsAICommon'),
      createEmptyInstance: BotRenderingConfigMetadata.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'bloksVersioningID',
        protoName: 'bloksVersioningID')
    ..aD(2, _omitFieldNames ? '' : 'pixelDensity', protoName: 'pixelDensity')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BotRenderingConfigMetadata clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BotRenderingConfigMetadata copyWith(
          void Function(BotRenderingConfigMetadata) updates) =>
      super.copyWith(
              (message) => updates(message as BotRenderingConfigMetadata))
          as BotRenderingConfigMetadata;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use BotRenderingConfigMetadata() / BotRenderingConfigMetadata.new instead')
  static BotRenderingConfigMetadata create() => BotRenderingConfigMetadata._();
  static $pb.GeneratedMessage $_createMessage() =>
      BotRenderingConfigMetadata._();
  @$core.override
  BotRenderingConfigMetadata createEmptyInstance() =>
      BotRenderingConfigMetadata._();
  @$core.pragma('dart2js:noInline')
  static BotRenderingConfigMetadata getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<BotRenderingConfigMetadata>(
          BotRenderingConfigMetadata.$_createMessage);
  static BotRenderingConfigMetadata? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get bloksVersioningID => $_getSZ(0);
  @$pb.TagNumber(1)
  set bloksVersioningID($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasBloksVersioningID() => $_has(0);
  @$pb.TagNumber(1)
  void clearBloksVersioningID() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.double get pixelDensity => $_getN(1);
  @$pb.TagNumber(2)
  set pixelDensity($core.double value) => $_setDouble(1, value);
  @$pb.TagNumber(2)
  $core.bool hasPixelDensity() => $_has(1);
  @$pb.TagNumber(2)
  void clearPixelDensity() => $_clearField(2);
}

class BotGroupParticipantMetadata extends $pb.GeneratedMessage {
  factory BotGroupParticipantMetadata({
    $core.String? botFbid,
  }) {
    final result = BotGroupParticipantMetadata._();
    if (botFbid != null) result.botFbid = botFbid;
    return result;
  }

  BotGroupParticipantMetadata._();

  factory BotGroupParticipantMetadata.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BotGroupParticipantMetadata()..mergeFromBuffer(data, registry);
  factory BotGroupParticipantMetadata.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BotGroupParticipantMetadata()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'BotGroupParticipantMetadata',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufsAICommon'),
      createEmptyInstance: BotGroupParticipantMetadata.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'botFbid', protoName: 'botFbid')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BotGroupParticipantMetadata clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BotGroupParticipantMetadata copyWith(
          void Function(BotGroupParticipantMetadata) updates) =>
      super.copyWith(
              (message) => updates(message as BotGroupParticipantMetadata))
          as BotGroupParticipantMetadata;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use BotGroupParticipantMetadata() / BotGroupParticipantMetadata.new instead')
  static BotGroupParticipantMetadata create() =>
      BotGroupParticipantMetadata._();
  static $pb.GeneratedMessage $_createMessage() =>
      BotGroupParticipantMetadata._();
  @$core.override
  BotGroupParticipantMetadata createEmptyInstance() =>
      BotGroupParticipantMetadata._();
  @$core.pragma('dart2js:noInline')
  static BotGroupParticipantMetadata getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<BotGroupParticipantMetadata>(
          BotGroupParticipantMetadata.$_createMessage);
  static BotGroupParticipantMetadata? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get botFbid => $_getSZ(0);
  @$pb.TagNumber(1)
  set botFbid($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasBotFbid() => $_has(0);
  @$pb.TagNumber(1)
  void clearBotFbid() => $_clearField(1);
}

class ForwardedAIBotMessageInfo extends $pb.GeneratedMessage {
  factory ForwardedAIBotMessageInfo({
    $core.String? botName,
    $core.String? botJID,
    $core.String? creatorName,
  }) {
    final result = ForwardedAIBotMessageInfo._();
    if (botName != null) result.botName = botName;
    if (botJID != null) result.botJID = botJID;
    if (creatorName != null) result.creatorName = creatorName;
    return result;
  }

  ForwardedAIBotMessageInfo._();

  factory ForwardedAIBotMessageInfo.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ForwardedAIBotMessageInfo()..mergeFromBuffer(data, registry);
  factory ForwardedAIBotMessageInfo.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ForwardedAIBotMessageInfo()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ForwardedAIBotMessageInfo',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufsAICommon'),
      createEmptyInstance: ForwardedAIBotMessageInfo.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'botName', protoName: 'botName')
    ..aOS(2, _omitFieldNames ? '' : 'botJID', protoName: 'botJID')
    ..aOS(3, _omitFieldNames ? '' : 'creatorName', protoName: 'creatorName')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ForwardedAIBotMessageInfo clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ForwardedAIBotMessageInfo copyWith(
          void Function(ForwardedAIBotMessageInfo) updates) =>
      super.copyWith((message) => updates(message as ForwardedAIBotMessageInfo))
          as ForwardedAIBotMessageInfo;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ForwardedAIBotMessageInfo() / ForwardedAIBotMessageInfo.new instead')
  static ForwardedAIBotMessageInfo create() => ForwardedAIBotMessageInfo._();
  static $pb.GeneratedMessage $_createMessage() =>
      ForwardedAIBotMessageInfo._();
  @$core.override
  ForwardedAIBotMessageInfo createEmptyInstance() =>
      ForwardedAIBotMessageInfo._();
  @$core.pragma('dart2js:noInline')
  static ForwardedAIBotMessageInfo getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ForwardedAIBotMessageInfo>(
          ForwardedAIBotMessageInfo.$_createMessage);
  static ForwardedAIBotMessageInfo? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get botName => $_getSZ(0);
  @$pb.TagNumber(1)
  set botName($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasBotName() => $_has(0);
  @$pb.TagNumber(1)
  void clearBotName() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get botJID => $_getSZ(1);
  @$pb.TagNumber(2)
  set botJID($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasBotJID() => $_has(1);
  @$pb.TagNumber(2)
  void clearBotJID() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get creatorName => $_getSZ(2);
  @$pb.TagNumber(3)
  set creatorName($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasCreatorName() => $_has(2);
  @$pb.TagNumber(3)
  void clearCreatorName() => $_clearField(3);
}

class BotMessageSharingInfo extends $pb.GeneratedMessage {
  factory BotMessageSharingInfo({
    BotMetricsEntryPoint? botEntryPointOrigin,
    $core.int? forwardScore,
  }) {
    final result = BotMessageSharingInfo._();
    if (botEntryPointOrigin != null)
      result.botEntryPointOrigin = botEntryPointOrigin;
    if (forwardScore != null) result.forwardScore = forwardScore;
    return result;
  }

  BotMessageSharingInfo._();

  factory BotMessageSharingInfo.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BotMessageSharingInfo()..mergeFromBuffer(data, registry);
  factory BotMessageSharingInfo.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BotMessageSharingInfo()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'BotMessageSharingInfo',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufsAICommon'),
      createEmptyInstance: BotMessageSharingInfo.$_createMessage)
    ..aE<BotMetricsEntryPoint>(1, _omitFieldNames ? '' : 'botEntryPointOrigin',
        protoName: 'botEntryPointOrigin',
        enumValues: BotMetricsEntryPoint.values)
    ..aI(2, _omitFieldNames ? '' : 'forwardScore',
        protoName: 'forwardScore', fieldType: $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BotMessageSharingInfo clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BotMessageSharingInfo copyWith(
          void Function(BotMessageSharingInfo) updates) =>
      super.copyWith((message) => updates(message as BotMessageSharingInfo))
          as BotMessageSharingInfo;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use BotMessageSharingInfo() / BotMessageSharingInfo.new instead')
  static BotMessageSharingInfo create() => BotMessageSharingInfo._();
  static $pb.GeneratedMessage $_createMessage() => BotMessageSharingInfo._();
  @$core.override
  BotMessageSharingInfo createEmptyInstance() => BotMessageSharingInfo._();
  @$core.pragma('dart2js:noInline')
  static BotMessageSharingInfo getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<BotMessageSharingInfo>(
          BotMessageSharingInfo.$_createMessage);
  static BotMessageSharingInfo? _defaultInstance;

  @$pb.TagNumber(1)
  BotMetricsEntryPoint get botEntryPointOrigin => $_getN(0);
  @$pb.TagNumber(1)
  set botEntryPointOrigin(BotMetricsEntryPoint value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasBotEntryPointOrigin() => $_has(0);
  @$pb.TagNumber(1)
  void clearBotEntryPointOrigin() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get forwardScore => $_getIZ(1);
  @$pb.TagNumber(2)
  set forwardScore($core.int value) => $_setUnsignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasForwardScore() => $_has(1);
  @$pb.TagNumber(2)
  void clearForwardScore() => $_clearField(2);
}

class AIRichResponseUnifiedResponse extends $pb.GeneratedMessage {
  factory AIRichResponseUnifiedResponse({
    $core.List<$core.int>? data,
    $core.List<$core.int>? gzipData,
  }) {
    final result = AIRichResponseUnifiedResponse._();
    if (data != null) result.data = data;
    if (gzipData != null) result.gzipData = gzipData;
    return result;
  }

  AIRichResponseUnifiedResponse._();

  factory AIRichResponseUnifiedResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AIRichResponseUnifiedResponse()..mergeFromBuffer(data, registry);
  factory AIRichResponseUnifiedResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AIRichResponseUnifiedResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'AIRichResponseUnifiedResponse',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufsAICommon'),
      createEmptyInstance: AIRichResponseUnifiedResponse.$_createMessage)
    ..a<$core.List<$core.int>>(
        1, _omitFieldNames ? '' : 'data', $pb.PbFieldType.OY)
    ..a<$core.List<$core.int>>(
        2, _omitFieldNames ? '' : 'gzipData', $pb.PbFieldType.OY,
        protoName: 'gzipData')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AIRichResponseUnifiedResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AIRichResponseUnifiedResponse copyWith(
          void Function(AIRichResponseUnifiedResponse) updates) =>
      super.copyWith(
              (message) => updates(message as AIRichResponseUnifiedResponse))
          as AIRichResponseUnifiedResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use AIRichResponseUnifiedResponse() / AIRichResponseUnifiedResponse.new instead')
  static AIRichResponseUnifiedResponse create() =>
      AIRichResponseUnifiedResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      AIRichResponseUnifiedResponse._();
  @$core.override
  AIRichResponseUnifiedResponse createEmptyInstance() =>
      AIRichResponseUnifiedResponse._();
  @$core.pragma('dart2js:noInline')
  static AIRichResponseUnifiedResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<AIRichResponseUnifiedResponse>(
          AIRichResponseUnifiedResponse.$_createMessage);
  static AIRichResponseUnifiedResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.List<$core.int> get data => $_getN(0);
  @$pb.TagNumber(1)
  set data($core.List<$core.int> value) => $_setBytes(0, value);
  @$pb.TagNumber(1)
  $core.bool hasData() => $_has(0);
  @$pb.TagNumber(1)
  void clearData() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.List<$core.int> get gzipData => $_getN(1);
  @$pb.TagNumber(2)
  set gzipData($core.List<$core.int> value) => $_setBytes(1, value);
  @$pb.TagNumber(2)
  $core.bool hasGzipData() => $_has(1);
  @$pb.TagNumber(2)
  void clearGzipData() => $_clearField(2);
}

class AIRegenerateMetadata extends $pb.GeneratedMessage {
  factory AIRegenerateMetadata({
    $0.MessageKey? messageKey,
    $fixnum.Int64? responseTimestampMS,
  }) {
    final result = AIRegenerateMetadata._();
    if (messageKey != null) result.messageKey = messageKey;
    if (responseTimestampMS != null)
      result.responseTimestampMS = responseTimestampMS;
    return result;
  }

  AIRegenerateMetadata._();

  factory AIRegenerateMetadata.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AIRegenerateMetadata()..mergeFromBuffer(data, registry);
  factory AIRegenerateMetadata.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AIRegenerateMetadata()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'AIRegenerateMetadata',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufsAICommon'),
      createEmptyInstance: AIRegenerateMetadata.$_createMessage)
    ..aOM<$0.MessageKey>(1, _omitFieldNames ? '' : 'messageKey',
        protoName: 'messageKey', subBuilder: $0.MessageKey.$_createMessage)
    ..aInt64(2, _omitFieldNames ? '' : 'responseTimestampMS',
        protoName: 'responseTimestampMS')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AIRegenerateMetadata clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AIRegenerateMetadata copyWith(void Function(AIRegenerateMetadata) updates) =>
      super.copyWith((message) => updates(message as AIRegenerateMetadata))
          as AIRegenerateMetadata;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use AIRegenerateMetadata() / AIRegenerateMetadata.new instead')
  static AIRegenerateMetadata create() => AIRegenerateMetadata._();
  static $pb.GeneratedMessage $_createMessage() => AIRegenerateMetadata._();
  @$core.override
  AIRegenerateMetadata createEmptyInstance() => AIRegenerateMetadata._();
  @$core.pragma('dart2js:noInline')
  static AIRegenerateMetadata getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<AIRegenerateMetadata>(
          AIRegenerateMetadata.$_createMessage);
  static AIRegenerateMetadata? _defaultInstance;

  @$pb.TagNumber(1)
  $0.MessageKey get messageKey => $_getN(0);
  @$pb.TagNumber(1)
  set messageKey($0.MessageKey value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasMessageKey() => $_has(0);
  @$pb.TagNumber(1)
  void clearMessageKey() => $_clearField(1);
  @$pb.TagNumber(1)
  $0.MessageKey ensureMessageKey() => $_ensure(0);

  @$pb.TagNumber(2)
  $fixnum.Int64 get responseTimestampMS => $_getI64(1);
  @$pb.TagNumber(2)
  set responseTimestampMS($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasResponseTimestampMS() => $_has(1);
  @$pb.TagNumber(2)
  void clearResponseTimestampMS() => $_clearField(2);
}

class SessionTransparencyMetadata extends $pb.GeneratedMessage {
  factory SessionTransparencyMetadata({
    $core.String? disclaimerText,
    $core.String? hcaID,
    SessionTransparencyType? sessionTransparencyType,
  }) {
    final result = SessionTransparencyMetadata._();
    if (disclaimerText != null) result.disclaimerText = disclaimerText;
    if (hcaID != null) result.hcaID = hcaID;
    if (sessionTransparencyType != null)
      result.sessionTransparencyType = sessionTransparencyType;
    return result;
  }

  SessionTransparencyMetadata._();

  factory SessionTransparencyMetadata.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SessionTransparencyMetadata()..mergeFromBuffer(data, registry);
  factory SessionTransparencyMetadata.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SessionTransparencyMetadata()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SessionTransparencyMetadata',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufsAICommon'),
      createEmptyInstance: SessionTransparencyMetadata.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'disclaimerText',
        protoName: 'disclaimerText')
    ..aOS(2, _omitFieldNames ? '' : 'hcaID', protoName: 'hcaID')
    ..aE<SessionTransparencyType>(
        3, _omitFieldNames ? '' : 'sessionTransparencyType',
        protoName: 'sessionTransparencyType',
        enumValues: SessionTransparencyType.values)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SessionTransparencyMetadata clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SessionTransparencyMetadata copyWith(
          void Function(SessionTransparencyMetadata) updates) =>
      super.copyWith(
              (message) => updates(message as SessionTransparencyMetadata))
          as SessionTransparencyMetadata;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use SessionTransparencyMetadata() / SessionTransparencyMetadata.new instead')
  static SessionTransparencyMetadata create() =>
      SessionTransparencyMetadata._();
  static $pb.GeneratedMessage $_createMessage() =>
      SessionTransparencyMetadata._();
  @$core.override
  SessionTransparencyMetadata createEmptyInstance() =>
      SessionTransparencyMetadata._();
  @$core.pragma('dart2js:noInline')
  static SessionTransparencyMetadata getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SessionTransparencyMetadata>(
          SessionTransparencyMetadata.$_createMessage);
  static SessionTransparencyMetadata? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get disclaimerText => $_getSZ(0);
  @$pb.TagNumber(1)
  set disclaimerText($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasDisclaimerText() => $_has(0);
  @$pb.TagNumber(1)
  void clearDisclaimerText() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get hcaID => $_getSZ(1);
  @$pb.TagNumber(2)
  set hcaID($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasHcaID() => $_has(1);
  @$pb.TagNumber(2)
  void clearHcaID() => $_clearField(2);

  @$pb.TagNumber(3)
  SessionTransparencyType get sessionTransparencyType => $_getN(2);
  @$pb.TagNumber(3)
  set sessionTransparencyType(SessionTransparencyType value) =>
      $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasSessionTransparencyType() => $_has(2);
  @$pb.TagNumber(3)
  void clearSessionTransparencyType() => $_clearField(3);
}

class BotAgentMetadata extends $pb.GeneratedMessage {
  factory BotAgentMetadata({
    BotAgentDeepLinkMetadata? deepLinkMetadata,
  }) {
    final result = BotAgentMetadata._();
    if (deepLinkMetadata != null) result.deepLinkMetadata = deepLinkMetadata;
    return result;
  }

  BotAgentMetadata._();

  factory BotAgentMetadata.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BotAgentMetadata()..mergeFromBuffer(data, registry);
  factory BotAgentMetadata.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BotAgentMetadata()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'BotAgentMetadata',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufsAICommon'),
      createEmptyInstance: BotAgentMetadata.$_createMessage)
    ..aOM<BotAgentDeepLinkMetadata>(
        1, _omitFieldNames ? '' : 'deepLinkMetadata',
        protoName: 'deepLinkMetadata',
        subBuilder: BotAgentDeepLinkMetadata.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BotAgentMetadata clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BotAgentMetadata copyWith(void Function(BotAgentMetadata) updates) =>
      super.copyWith((message) => updates(message as BotAgentMetadata))
          as BotAgentMetadata;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use BotAgentMetadata() / BotAgentMetadata.new instead')
  static BotAgentMetadata create() => BotAgentMetadata._();
  static $pb.GeneratedMessage $_createMessage() => BotAgentMetadata._();
  @$core.override
  BotAgentMetadata createEmptyInstance() => BotAgentMetadata._();
  @$core.pragma('dart2js:noInline')
  static BotAgentMetadata getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<BotAgentMetadata>(
          BotAgentMetadata.$_createMessage);
  static BotAgentMetadata? _defaultInstance;

  @$pb.TagNumber(1)
  BotAgentDeepLinkMetadata get deepLinkMetadata => $_getN(0);
  @$pb.TagNumber(1)
  set deepLinkMetadata(BotAgentDeepLinkMetadata value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasDeepLinkMetadata() => $_has(0);
  @$pb.TagNumber(1)
  void clearDeepLinkMetadata() => $_clearField(1);
  @$pb.TagNumber(1)
  BotAgentDeepLinkMetadata ensureDeepLinkMetadata() => $_ensure(0);
}

class BotAgentDeepLinkMetadata extends $pb.GeneratedMessage {
  factory BotAgentDeepLinkMetadata({
    $core.String? token,
    $core.List<$core.int>? clientPublicKey,
  }) {
    final result = BotAgentDeepLinkMetadata._();
    if (token != null) result.token = token;
    if (clientPublicKey != null) result.clientPublicKey = clientPublicKey;
    return result;
  }

  BotAgentDeepLinkMetadata._();

  factory BotAgentDeepLinkMetadata.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BotAgentDeepLinkMetadata()..mergeFromBuffer(data, registry);
  factory BotAgentDeepLinkMetadata.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BotAgentDeepLinkMetadata()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'BotAgentDeepLinkMetadata',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufsAICommon'),
      createEmptyInstance: BotAgentDeepLinkMetadata.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'token')
    ..a<$core.List<$core.int>>(
        2, _omitFieldNames ? '' : 'clientPublicKey', $pb.PbFieldType.OY,
        protoName: 'clientPublicKey')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BotAgentDeepLinkMetadata clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BotAgentDeepLinkMetadata copyWith(
          void Function(BotAgentDeepLinkMetadata) updates) =>
      super.copyWith((message) => updates(message as BotAgentDeepLinkMetadata))
          as BotAgentDeepLinkMetadata;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use BotAgentDeepLinkMetadata() / BotAgentDeepLinkMetadata.new instead')
  static BotAgentDeepLinkMetadata create() => BotAgentDeepLinkMetadata._();
  static $pb.GeneratedMessage $_createMessage() => BotAgentDeepLinkMetadata._();
  @$core.override
  BotAgentDeepLinkMetadata createEmptyInstance() =>
      BotAgentDeepLinkMetadata._();
  @$core.pragma('dart2js:noInline')
  static BotAgentDeepLinkMetadata getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<BotAgentDeepLinkMetadata>(
          BotAgentDeepLinkMetadata.$_createMessage);
  static BotAgentDeepLinkMetadata? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get token => $_getSZ(0);
  @$pb.TagNumber(1)
  set token($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasToken() => $_has(0);
  @$pb.TagNumber(1)
  void clearToken() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.List<$core.int> get clientPublicKey => $_getN(1);
  @$pb.TagNumber(2)
  set clientPublicKey($core.List<$core.int> value) => $_setBytes(1, value);
  @$pb.TagNumber(2)
  $core.bool hasClientPublicKey() => $_has(1);
  @$pb.TagNumber(2)
  void clearClientPublicKey() => $_clearField(2);
}

class AIProvenance_Metadata extends $pb.GeneratedMessage {
  factory AIProvenance_Metadata({
    $core.bool? createdWithGenAi,
    $core.bool? editedWithGenAi,
  }) {
    final result = AIProvenance_Metadata._();
    if (createdWithGenAi != null) result.createdWithGenAi = createdWithGenAi;
    if (editedWithGenAi != null) result.editedWithGenAi = editedWithGenAi;
    return result;
  }

  AIProvenance_Metadata._();

  factory AIProvenance_Metadata.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AIProvenance_Metadata()..mergeFromBuffer(data, registry);
  factory AIProvenance_Metadata.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AIProvenance_Metadata()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'AIProvenance.Metadata',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufsAICommon'),
      createEmptyInstance: AIProvenance_Metadata.$_createMessage)
    ..aOB(1, _omitFieldNames ? '' : 'createdWithGenAi',
        protoName: 'createdWithGenAi')
    ..aOB(2, _omitFieldNames ? '' : 'editedWithGenAi',
        protoName: 'editedWithGenAi')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AIProvenance_Metadata clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AIProvenance_Metadata copyWith(
          void Function(AIProvenance_Metadata) updates) =>
      super.copyWith((message) => updates(message as AIProvenance_Metadata))
          as AIProvenance_Metadata;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use AIProvenance_Metadata() / AIProvenance_Metadata.new instead')
  static AIProvenance_Metadata create() => AIProvenance_Metadata._();
  static $pb.GeneratedMessage $_createMessage() => AIProvenance_Metadata._();
  @$core.override
  AIProvenance_Metadata createEmptyInstance() => AIProvenance_Metadata._();
  @$core.pragma('dart2js:noInline')
  static AIProvenance_Metadata getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<AIProvenance_Metadata>(
          AIProvenance_Metadata.$_createMessage);
  static AIProvenance_Metadata? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get createdWithGenAi => $_getBF(0);
  @$pb.TagNumber(1)
  set createdWithGenAi($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasCreatedWithGenAi() => $_has(0);
  @$pb.TagNumber(1)
  void clearCreatedWithGenAi() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.bool get editedWithGenAi => $_getBF(1);
  @$pb.TagNumber(2)
  set editedWithGenAi($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasEditedWithGenAi() => $_has(1);
  @$pb.TagNumber(2)
  void clearEditedWithGenAi() => $_clearField(2);
}

class AIProvenance extends $pb.GeneratedMessage {
  factory AIProvenance({
    AIProvenance_Metadata? c2PaMetadata,
    AIProvenance_Metadata? iptcMetadata,
  }) {
    final result = AIProvenance._();
    if (c2PaMetadata != null) result.c2PaMetadata = c2PaMetadata;
    if (iptcMetadata != null) result.iptcMetadata = iptcMetadata;
    return result;
  }

  AIProvenance._();

  factory AIProvenance.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AIProvenance()..mergeFromBuffer(data, registry);
  factory AIProvenance.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AIProvenance()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'AIProvenance',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufsAICommon'),
      createEmptyInstance: AIProvenance.$_createMessage)
    ..aOM<AIProvenance_Metadata>(1, _omitFieldNames ? '' : 'c2PaMetadata',
        protoName: 'c2PaMetadata',
        subBuilder: AIProvenance_Metadata.$_createMessage)
    ..aOM<AIProvenance_Metadata>(2, _omitFieldNames ? '' : 'iptcMetadata',
        protoName: 'iptcMetadata',
        subBuilder: AIProvenance_Metadata.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AIProvenance clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AIProvenance copyWith(void Function(AIProvenance) updates) =>
      super.copyWith((message) => updates(message as AIProvenance))
          as AIProvenance;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use AIProvenance() / AIProvenance.new instead')
  static AIProvenance create() => AIProvenance._();
  static $pb.GeneratedMessage $_createMessage() => AIProvenance._();
  @$core.override
  AIProvenance createEmptyInstance() => AIProvenance._();
  @$core.pragma('dart2js:noInline')
  static AIProvenance getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<AIProvenance>(
          AIProvenance.$_createMessage);
  static AIProvenance? _defaultInstance;

  @$pb.TagNumber(1)
  AIProvenance_Metadata get c2PaMetadata => $_getN(0);
  @$pb.TagNumber(1)
  set c2PaMetadata(AIProvenance_Metadata value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasC2PaMetadata() => $_has(0);
  @$pb.TagNumber(1)
  void clearC2PaMetadata() => $_clearField(1);
  @$pb.TagNumber(1)
  AIProvenance_Metadata ensureC2PaMetadata() => $_ensure(0);

  @$pb.TagNumber(2)
  AIProvenance_Metadata get iptcMetadata => $_getN(1);
  @$pb.TagNumber(2)
  set iptcMetadata(AIProvenance_Metadata value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasIptcMetadata() => $_has(1);
  @$pb.TagNumber(2)
  void clearIptcMetadata() => $_clearField(2);
  @$pb.TagNumber(2)
  AIProvenance_Metadata ensureIptcMetadata() => $_ensure(1);
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
