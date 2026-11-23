// This is a generated file - do not edit.
//
// Generated from waAICommonDeprecated/WAAICommonDeprecated.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:fixnum/fixnum.dart' as $fixnum;
import 'package:protobuf/protobuf.dart' as $pb;

import 'WAAICommonDeprecated.pbenum.dart';

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

export 'WAAICommonDeprecated.pbenum.dart';

class AIRichResponseInlineImageMetadata extends $pb.GeneratedMessage {
  factory AIRichResponseInlineImageMetadata({
    AIRichResponseImageURL? imageURL,
    $core.String? imageText,
    AIRichResponseInlineImageMetadata_AIRichResponseImageAlignment? alignment,
    $core.String? tapLinkURL,
  }) {
    final result = AIRichResponseInlineImageMetadata._();
    if (imageURL != null) result.imageURL = imageURL;
    if (imageText != null) result.imageText = imageText;
    if (alignment != null) result.alignment = alignment;
    if (tapLinkURL != null) result.tapLinkURL = tapLinkURL;
    return result;
  }

  AIRichResponseInlineImageMetadata._();

  factory AIRichResponseInlineImageMetadata.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AIRichResponseInlineImageMetadata()..mergeFromBuffer(data, registry);
  factory AIRichResponseInlineImageMetadata.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AIRichResponseInlineImageMetadata()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'AIRichResponseInlineImageMetadata',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAAICommonDeprecated'),
      createEmptyInstance: AIRichResponseInlineImageMetadata.$_createMessage)
    ..aOM<AIRichResponseImageURL>(1, _omitFieldNames ? '' : 'imageURL',
        protoName: 'imageURL',
        subBuilder: AIRichResponseImageURL.$_createMessage)
    ..aOS(2, _omitFieldNames ? '' : 'imageText', protoName: 'imageText')
    ..aE<AIRichResponseInlineImageMetadata_AIRichResponseImageAlignment>(
        3, _omitFieldNames ? '' : 'alignment',
        enumValues:
            AIRichResponseInlineImageMetadata_AIRichResponseImageAlignment
                .values)
    ..aOS(4, _omitFieldNames ? '' : 'tapLinkURL', protoName: 'tapLinkURL')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AIRichResponseInlineImageMetadata clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AIRichResponseInlineImageMetadata copyWith(
          void Function(AIRichResponseInlineImageMetadata) updates) =>
      super.copyWith((message) =>
              updates(message as AIRichResponseInlineImageMetadata))
          as AIRichResponseInlineImageMetadata;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use AIRichResponseInlineImageMetadata() / AIRichResponseInlineImageMetadata.new instead')
  static AIRichResponseInlineImageMetadata create() =>
      AIRichResponseInlineImageMetadata._();
  static $pb.GeneratedMessage $_createMessage() =>
      AIRichResponseInlineImageMetadata._();
  @$core.override
  AIRichResponseInlineImageMetadata createEmptyInstance() =>
      AIRichResponseInlineImageMetadata._();
  @$core.pragma('dart2js:noInline')
  static AIRichResponseInlineImageMetadata getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<AIRichResponseInlineImageMetadata>(
          AIRichResponseInlineImageMetadata.$_createMessage);
  static AIRichResponseInlineImageMetadata? _defaultInstance;

  @$pb.TagNumber(1)
  AIRichResponseImageURL get imageURL => $_getN(0);
  @$pb.TagNumber(1)
  set imageURL(AIRichResponseImageURL value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasImageURL() => $_has(0);
  @$pb.TagNumber(1)
  void clearImageURL() => $_clearField(1);
  @$pb.TagNumber(1)
  AIRichResponseImageURL ensureImageURL() => $_ensure(0);

  @$pb.TagNumber(2)
  $core.String get imageText => $_getSZ(1);
  @$pb.TagNumber(2)
  set imageText($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasImageText() => $_has(1);
  @$pb.TagNumber(2)
  void clearImageText() => $_clearField(2);

  @$pb.TagNumber(3)
  AIRichResponseInlineImageMetadata_AIRichResponseImageAlignment
      get alignment => $_getN(2);
  @$pb.TagNumber(3)
  set alignment(
          AIRichResponseInlineImageMetadata_AIRichResponseImageAlignment
              value) =>
      $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasAlignment() => $_has(2);
  @$pb.TagNumber(3)
  void clearAlignment() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get tapLinkURL => $_getSZ(3);
  @$pb.TagNumber(4)
  set tapLinkURL($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasTapLinkURL() => $_has(3);
  @$pb.TagNumber(4)
  void clearTapLinkURL() => $_clearField(4);
}

class AIRichResponseCodeMetadata_AIRichResponseCodeBlock
    extends $pb.GeneratedMessage {
  factory AIRichResponseCodeMetadata_AIRichResponseCodeBlock({
    AIRichResponseCodeMetadata_AIRichResponseCodeHighlightType? highlightType,
    $core.String? codeContent,
  }) {
    final result = AIRichResponseCodeMetadata_AIRichResponseCodeBlock._();
    if (highlightType != null) result.highlightType = highlightType;
    if (codeContent != null) result.codeContent = codeContent;
    return result;
  }

  AIRichResponseCodeMetadata_AIRichResponseCodeBlock._();

  factory AIRichResponseCodeMetadata_AIRichResponseCodeBlock.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AIRichResponseCodeMetadata_AIRichResponseCodeBlock()
        ..mergeFromBuffer(data, registry);
  factory AIRichResponseCodeMetadata_AIRichResponseCodeBlock.fromJson(
          $core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AIRichResponseCodeMetadata_AIRichResponseCodeBlock()
        ..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames
          ? ''
          : 'AIRichResponseCodeMetadata.AIRichResponseCodeBlock',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAAICommonDeprecated'),
      createEmptyInstance:
          AIRichResponseCodeMetadata_AIRichResponseCodeBlock.$_createMessage)
    ..aE<AIRichResponseCodeMetadata_AIRichResponseCodeHighlightType>(
        1, _omitFieldNames ? '' : 'highlightType',
        protoName: 'highlightType',
        enumValues:
            AIRichResponseCodeMetadata_AIRichResponseCodeHighlightType.values)
    ..aOS(2, _omitFieldNames ? '' : 'codeContent', protoName: 'codeContent')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AIRichResponseCodeMetadata_AIRichResponseCodeBlock clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AIRichResponseCodeMetadata_AIRichResponseCodeBlock copyWith(
          void Function(AIRichResponseCodeMetadata_AIRichResponseCodeBlock)
              updates) =>
      super.copyWith((message) => updates(
              message as AIRichResponseCodeMetadata_AIRichResponseCodeBlock))
          as AIRichResponseCodeMetadata_AIRichResponseCodeBlock;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use AIRichResponseCodeMetadata_AIRichResponseCodeBlock() / AIRichResponseCodeMetadata_AIRichResponseCodeBlock.new instead')
  static AIRichResponseCodeMetadata_AIRichResponseCodeBlock create() =>
      AIRichResponseCodeMetadata_AIRichResponseCodeBlock._();
  static $pb.GeneratedMessage $_createMessage() =>
      AIRichResponseCodeMetadata_AIRichResponseCodeBlock._();
  @$core.override
  AIRichResponseCodeMetadata_AIRichResponseCodeBlock createEmptyInstance() =>
      AIRichResponseCodeMetadata_AIRichResponseCodeBlock._();
  @$core.pragma('dart2js:noInline')
  static AIRichResponseCodeMetadata_AIRichResponseCodeBlock getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<
              AIRichResponseCodeMetadata_AIRichResponseCodeBlock>(
          AIRichResponseCodeMetadata_AIRichResponseCodeBlock.$_createMessage);
  static AIRichResponseCodeMetadata_AIRichResponseCodeBlock? _defaultInstance;

  @$pb.TagNumber(1)
  AIRichResponseCodeMetadata_AIRichResponseCodeHighlightType
      get highlightType => $_getN(0);
  @$pb.TagNumber(1)
  set highlightType(
          AIRichResponseCodeMetadata_AIRichResponseCodeHighlightType value) =>
      $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasHighlightType() => $_has(0);
  @$pb.TagNumber(1)
  void clearHighlightType() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get codeContent => $_getSZ(1);
  @$pb.TagNumber(2)
  set codeContent($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasCodeContent() => $_has(1);
  @$pb.TagNumber(2)
  void clearCodeContent() => $_clearField(2);
}

class AIRichResponseCodeMetadata extends $pb.GeneratedMessage {
  factory AIRichResponseCodeMetadata({
    $core.String? codeLanguage,
    $core.Iterable<AIRichResponseCodeMetadata_AIRichResponseCodeBlock>?
        codeBlocks,
  }) {
    final result = AIRichResponseCodeMetadata._();
    if (codeLanguage != null) result.codeLanguage = codeLanguage;
    if (codeBlocks != null) result.codeBlocks.addAll(codeBlocks);
    return result;
  }

  AIRichResponseCodeMetadata._();

  factory AIRichResponseCodeMetadata.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AIRichResponseCodeMetadata()..mergeFromBuffer(data, registry);
  factory AIRichResponseCodeMetadata.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AIRichResponseCodeMetadata()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'AIRichResponseCodeMetadata',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAAICommonDeprecated'),
      createEmptyInstance: AIRichResponseCodeMetadata.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'codeLanguage', protoName: 'codeLanguage')
    ..pPM<AIRichResponseCodeMetadata_AIRichResponseCodeBlock>(
        2, _omitFieldNames ? '' : 'codeBlocks',
        protoName: 'codeBlocks',
        subBuilder:
            AIRichResponseCodeMetadata_AIRichResponseCodeBlock.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AIRichResponseCodeMetadata clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AIRichResponseCodeMetadata copyWith(
          void Function(AIRichResponseCodeMetadata) updates) =>
      super.copyWith(
              (message) => updates(message as AIRichResponseCodeMetadata))
          as AIRichResponseCodeMetadata;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use AIRichResponseCodeMetadata() / AIRichResponseCodeMetadata.new instead')
  static AIRichResponseCodeMetadata create() => AIRichResponseCodeMetadata._();
  static $pb.GeneratedMessage $_createMessage() =>
      AIRichResponseCodeMetadata._();
  @$core.override
  AIRichResponseCodeMetadata createEmptyInstance() =>
      AIRichResponseCodeMetadata._();
  @$core.pragma('dart2js:noInline')
  static AIRichResponseCodeMetadata getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<AIRichResponseCodeMetadata>(
          AIRichResponseCodeMetadata.$_createMessage);
  static AIRichResponseCodeMetadata? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get codeLanguage => $_getSZ(0);
  @$pb.TagNumber(1)
  set codeLanguage($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasCodeLanguage() => $_has(0);
  @$pb.TagNumber(1)
  void clearCodeLanguage() => $_clearField(1);

  @$pb.TagNumber(2)
  $pb.PbList<AIRichResponseCodeMetadata_AIRichResponseCodeBlock>
      get codeBlocks => $_getList(1);
}

class AIRichResponseDynamicMetadata extends $pb.GeneratedMessage {
  factory AIRichResponseDynamicMetadata({
    AIRichResponseDynamicMetadata_AIRichResponseDynamicMetadataType? type,
    $fixnum.Int64? version,
    $core.String? uRL,
    $core.int? loopCount,
  }) {
    final result = AIRichResponseDynamicMetadata._();
    if (type != null) result.type = type;
    if (version != null) result.version = version;
    if (uRL != null) result.uRL = uRL;
    if (loopCount != null) result.loopCount = loopCount;
    return result;
  }

  AIRichResponseDynamicMetadata._();

  factory AIRichResponseDynamicMetadata.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AIRichResponseDynamicMetadata()..mergeFromBuffer(data, registry);
  factory AIRichResponseDynamicMetadata.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AIRichResponseDynamicMetadata()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'AIRichResponseDynamicMetadata',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAAICommonDeprecated'),
      createEmptyInstance: AIRichResponseDynamicMetadata.$_createMessage)
    ..aE<AIRichResponseDynamicMetadata_AIRichResponseDynamicMetadataType>(
        1, _omitFieldNames ? '' : 'type',
        enumValues:
            AIRichResponseDynamicMetadata_AIRichResponseDynamicMetadataType
                .values)
    ..a<$fixnum.Int64>(2, _omitFieldNames ? '' : 'version', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOS(3, _omitFieldNames ? '' : 'URL', protoName: 'URL')
    ..aI(4, _omitFieldNames ? '' : 'loopCount',
        protoName: 'loopCount', fieldType: $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AIRichResponseDynamicMetadata clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AIRichResponseDynamicMetadata copyWith(
          void Function(AIRichResponseDynamicMetadata) updates) =>
      super.copyWith(
              (message) => updates(message as AIRichResponseDynamicMetadata))
          as AIRichResponseDynamicMetadata;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use AIRichResponseDynamicMetadata() / AIRichResponseDynamicMetadata.new instead')
  static AIRichResponseDynamicMetadata create() =>
      AIRichResponseDynamicMetadata._();
  static $pb.GeneratedMessage $_createMessage() =>
      AIRichResponseDynamicMetadata._();
  @$core.override
  AIRichResponseDynamicMetadata createEmptyInstance() =>
      AIRichResponseDynamicMetadata._();
  @$core.pragma('dart2js:noInline')
  static AIRichResponseDynamicMetadata getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<AIRichResponseDynamicMetadata>(
          AIRichResponseDynamicMetadata.$_createMessage);
  static AIRichResponseDynamicMetadata? _defaultInstance;

  @$pb.TagNumber(1)
  AIRichResponseDynamicMetadata_AIRichResponseDynamicMetadataType get type =>
      $_getN(0);
  @$pb.TagNumber(1)
  set type(
          AIRichResponseDynamicMetadata_AIRichResponseDynamicMetadataType
              value) =>
      $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasType() => $_has(0);
  @$pb.TagNumber(1)
  void clearType() => $_clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get version => $_getI64(1);
  @$pb.TagNumber(2)
  set version($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasVersion() => $_has(1);
  @$pb.TagNumber(2)
  void clearVersion() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get uRL => $_getSZ(2);
  @$pb.TagNumber(3)
  set uRL($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasURL() => $_has(2);
  @$pb.TagNumber(3)
  void clearURL() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.int get loopCount => $_getIZ(3);
  @$pb.TagNumber(4)
  set loopCount($core.int value) => $_setUnsignedInt32(3, value);
  @$pb.TagNumber(4)
  $core.bool hasLoopCount() => $_has(3);
  @$pb.TagNumber(4)
  void clearLoopCount() => $_clearField(4);
}

enum AIRichResponseContentItemsMetadata_AIRichResponseContentItemMetadata_AIRichResponseContentItem {
  reelItem,
  notSet
}

class AIRichResponseContentItemsMetadata_AIRichResponseContentItemMetadata
    extends $pb.GeneratedMessage {
  factory AIRichResponseContentItemsMetadata_AIRichResponseContentItemMetadata({
    AIRichResponseContentItemsMetadata_AIRichResponseReelItem? reelItem,
  }) {
    final result =
        AIRichResponseContentItemsMetadata_AIRichResponseContentItemMetadata
            ._();
    if (reelItem != null) result.reelItem = reelItem;
    return result;
  }

  AIRichResponseContentItemsMetadata_AIRichResponseContentItemMetadata._();

  factory AIRichResponseContentItemsMetadata_AIRichResponseContentItemMetadata.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AIRichResponseContentItemsMetadata_AIRichResponseContentItemMetadata()
        ..mergeFromBuffer(data, registry);
  factory AIRichResponseContentItemsMetadata_AIRichResponseContentItemMetadata.fromJson(
          $core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AIRichResponseContentItemsMetadata_AIRichResponseContentItemMetadata()
        ..mergeFromJson(json, registry);

  static const $core.Map<$core.int,
          AIRichResponseContentItemsMetadata_AIRichResponseContentItemMetadata_AIRichResponseContentItem>
      _AIRichResponseContentItemsMetadata_AIRichResponseContentItemMetadata_AIRichResponseContentItemByTag =
      {
    1: AIRichResponseContentItemsMetadata_AIRichResponseContentItemMetadata_AIRichResponseContentItem
        .reelItem,
    0: AIRichResponseContentItemsMetadata_AIRichResponseContentItemMetadata_AIRichResponseContentItem
        .notSet
  };
  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames
          ? ''
          : 'AIRichResponseContentItemsMetadata.AIRichResponseContentItemMetadata',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAAICommonDeprecated'),
      createEmptyInstance:
          AIRichResponseContentItemsMetadata_AIRichResponseContentItemMetadata
              .$_createMessage)
    ..oo(0, [1])
    ..aOM<AIRichResponseContentItemsMetadata_AIRichResponseReelItem>(
        1, _omitFieldNames ? '' : 'reelItem',
        protoName: 'reelItem',
        subBuilder: AIRichResponseContentItemsMetadata_AIRichResponseReelItem
            .$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AIRichResponseContentItemsMetadata_AIRichResponseContentItemMetadata
      clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AIRichResponseContentItemsMetadata_AIRichResponseContentItemMetadata copyWith(
          void Function(
                  AIRichResponseContentItemsMetadata_AIRichResponseContentItemMetadata)
              updates) =>
      super.copyWith((message) => updates(message
              as AIRichResponseContentItemsMetadata_AIRichResponseContentItemMetadata))
          as AIRichResponseContentItemsMetadata_AIRichResponseContentItemMetadata;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use AIRichResponseContentItemsMetadata_AIRichResponseContentItemMetadata() / AIRichResponseContentItemsMetadata_AIRichResponseContentItemMetadata.new instead')
  static AIRichResponseContentItemsMetadata_AIRichResponseContentItemMetadata
      create() =>
          AIRichResponseContentItemsMetadata_AIRichResponseContentItemMetadata
              ._();
  static $pb.GeneratedMessage $_createMessage() =>
      AIRichResponseContentItemsMetadata_AIRichResponseContentItemMetadata._();
  @$core.override
  AIRichResponseContentItemsMetadata_AIRichResponseContentItemMetadata
      createEmptyInstance() =>
          AIRichResponseContentItemsMetadata_AIRichResponseContentItemMetadata
              ._();
  @$core.pragma('dart2js:noInline')
  static AIRichResponseContentItemsMetadata_AIRichResponseContentItemMetadata
      getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<
              AIRichResponseContentItemsMetadata_AIRichResponseContentItemMetadata>(
          AIRichResponseContentItemsMetadata_AIRichResponseContentItemMetadata
              .$_createMessage);
  static AIRichResponseContentItemsMetadata_AIRichResponseContentItemMetadata?
      _defaultInstance;

  @$pb.TagNumber(1)
  AIRichResponseContentItemsMetadata_AIRichResponseContentItemMetadata_AIRichResponseContentItem
      whichAIRichResponseContentItem() =>
          _AIRichResponseContentItemsMetadata_AIRichResponseContentItemMetadata_AIRichResponseContentItemByTag[
              $_whichOneof(0)]!;
  @$pb.TagNumber(1)
  void clearAIRichResponseContentItem() => $_clearField($_whichOneof(0));

  @$pb.TagNumber(1)
  AIRichResponseContentItemsMetadata_AIRichResponseReelItem get reelItem =>
      $_getN(0);
  @$pb.TagNumber(1)
  set reelItem(
          AIRichResponseContentItemsMetadata_AIRichResponseReelItem value) =>
      $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasReelItem() => $_has(0);
  @$pb.TagNumber(1)
  void clearReelItem() => $_clearField(1);
  @$pb.TagNumber(1)
  AIRichResponseContentItemsMetadata_AIRichResponseReelItem ensureReelItem() =>
      $_ensure(0);
}

class AIRichResponseContentItemsMetadata_AIRichResponseReelItem
    extends $pb.GeneratedMessage {
  factory AIRichResponseContentItemsMetadata_AIRichResponseReelItem({
    $core.String? title,
    $core.String? profileIconURL,
    $core.String? thumbnailURL,
    $core.String? videoURL,
  }) {
    final result =
        AIRichResponseContentItemsMetadata_AIRichResponseReelItem._();
    if (title != null) result.title = title;
    if (profileIconURL != null) result.profileIconURL = profileIconURL;
    if (thumbnailURL != null) result.thumbnailURL = thumbnailURL;
    if (videoURL != null) result.videoURL = videoURL;
    return result;
  }

  AIRichResponseContentItemsMetadata_AIRichResponseReelItem._();

  factory AIRichResponseContentItemsMetadata_AIRichResponseReelItem.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AIRichResponseContentItemsMetadata_AIRichResponseReelItem()
        ..mergeFromBuffer(data, registry);
  factory AIRichResponseContentItemsMetadata_AIRichResponseReelItem.fromJson(
          $core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AIRichResponseContentItemsMetadata_AIRichResponseReelItem()
        ..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames
          ? ''
          : 'AIRichResponseContentItemsMetadata.AIRichResponseReelItem',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAAICommonDeprecated'),
      createEmptyInstance:
          AIRichResponseContentItemsMetadata_AIRichResponseReelItem
              .$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'title')
    ..aOS(2, _omitFieldNames ? '' : 'profileIconURL',
        protoName: 'profileIconURL')
    ..aOS(3, _omitFieldNames ? '' : 'thumbnailURL', protoName: 'thumbnailURL')
    ..aOS(4, _omitFieldNames ? '' : 'videoURL', protoName: 'videoURL')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AIRichResponseContentItemsMetadata_AIRichResponseReelItem clone() =>
      deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AIRichResponseContentItemsMetadata_AIRichResponseReelItem copyWith(
          void Function(
                  AIRichResponseContentItemsMetadata_AIRichResponseReelItem)
              updates) =>
      super.copyWith((message) => updates(message
              as AIRichResponseContentItemsMetadata_AIRichResponseReelItem))
          as AIRichResponseContentItemsMetadata_AIRichResponseReelItem;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use AIRichResponseContentItemsMetadata_AIRichResponseReelItem() / AIRichResponseContentItemsMetadata_AIRichResponseReelItem.new instead')
  static AIRichResponseContentItemsMetadata_AIRichResponseReelItem create() =>
      AIRichResponseContentItemsMetadata_AIRichResponseReelItem._();
  static $pb.GeneratedMessage $_createMessage() =>
      AIRichResponseContentItemsMetadata_AIRichResponseReelItem._();
  @$core.override
  AIRichResponseContentItemsMetadata_AIRichResponseReelItem
      createEmptyInstance() =>
          AIRichResponseContentItemsMetadata_AIRichResponseReelItem._();
  @$core.pragma('dart2js:noInline')
  static AIRichResponseContentItemsMetadata_AIRichResponseReelItem
      getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<
              AIRichResponseContentItemsMetadata_AIRichResponseReelItem>(
          AIRichResponseContentItemsMetadata_AIRichResponseReelItem
              .$_createMessage);
  static AIRichResponseContentItemsMetadata_AIRichResponseReelItem?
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
  $core.String get profileIconURL => $_getSZ(1);
  @$pb.TagNumber(2)
  set profileIconURL($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasProfileIconURL() => $_has(1);
  @$pb.TagNumber(2)
  void clearProfileIconURL() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get thumbnailURL => $_getSZ(2);
  @$pb.TagNumber(3)
  set thumbnailURL($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasThumbnailURL() => $_has(2);
  @$pb.TagNumber(3)
  void clearThumbnailURL() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get videoURL => $_getSZ(3);
  @$pb.TagNumber(4)
  set videoURL($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasVideoURL() => $_has(3);
  @$pb.TagNumber(4)
  void clearVideoURL() => $_clearField(4);
}

class AIRichResponseContentItemsMetadata extends $pb.GeneratedMessage {
  factory AIRichResponseContentItemsMetadata({
    $core.Iterable<
            AIRichResponseContentItemsMetadata_AIRichResponseContentItemMetadata>?
        itemsMetadata,
    AIRichResponseContentItemsMetadata_ContentType? contentType,
  }) {
    final result = AIRichResponseContentItemsMetadata._();
    if (itemsMetadata != null) result.itemsMetadata.addAll(itemsMetadata);
    if (contentType != null) result.contentType = contentType;
    return result;
  }

  AIRichResponseContentItemsMetadata._();

  factory AIRichResponseContentItemsMetadata.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AIRichResponseContentItemsMetadata()..mergeFromBuffer(data, registry);
  factory AIRichResponseContentItemsMetadata.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AIRichResponseContentItemsMetadata()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'AIRichResponseContentItemsMetadata',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAAICommonDeprecated'),
      createEmptyInstance: AIRichResponseContentItemsMetadata.$_createMessage)
    ..pPM<AIRichResponseContentItemsMetadata_AIRichResponseContentItemMetadata>(
        1, _omitFieldNames ? '' : 'itemsMetadata',
        protoName: 'itemsMetadata',
        subBuilder:
            AIRichResponseContentItemsMetadata_AIRichResponseContentItemMetadata
                .$_createMessage)
    ..aE<AIRichResponseContentItemsMetadata_ContentType>(
        2, _omitFieldNames ? '' : 'contentType',
        protoName: 'contentType',
        enumValues: AIRichResponseContentItemsMetadata_ContentType.values)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AIRichResponseContentItemsMetadata clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AIRichResponseContentItemsMetadata copyWith(
          void Function(AIRichResponseContentItemsMetadata) updates) =>
      super.copyWith((message) =>
              updates(message as AIRichResponseContentItemsMetadata))
          as AIRichResponseContentItemsMetadata;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use AIRichResponseContentItemsMetadata() / AIRichResponseContentItemsMetadata.new instead')
  static AIRichResponseContentItemsMetadata create() =>
      AIRichResponseContentItemsMetadata._();
  static $pb.GeneratedMessage $_createMessage() =>
      AIRichResponseContentItemsMetadata._();
  @$core.override
  AIRichResponseContentItemsMetadata createEmptyInstance() =>
      AIRichResponseContentItemsMetadata._();
  @$core.pragma('dart2js:noInline')
  static AIRichResponseContentItemsMetadata getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<AIRichResponseContentItemsMetadata>(
          AIRichResponseContentItemsMetadata.$_createMessage);
  static AIRichResponseContentItemsMetadata? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<
          AIRichResponseContentItemsMetadata_AIRichResponseContentItemMetadata>
      get itemsMetadata => $_getList(0);

  @$pb.TagNumber(2)
  AIRichResponseContentItemsMetadata_ContentType get contentType => $_getN(1);
  @$pb.TagNumber(2)
  set contentType(AIRichResponseContentItemsMetadata_ContentType value) =>
      $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasContentType() => $_has(1);
  @$pb.TagNumber(2)
  void clearContentType() => $_clearField(2);
}

class AIRichResponseImageURL extends $pb.GeneratedMessage {
  factory AIRichResponseImageURL({
    $core.String? imagePreviewURL,
    $core.String? imageHighResURL,
    $core.String? sourceURL,
  }) {
    final result = AIRichResponseImageURL._();
    if (imagePreviewURL != null) result.imagePreviewURL = imagePreviewURL;
    if (imageHighResURL != null) result.imageHighResURL = imageHighResURL;
    if (sourceURL != null) result.sourceURL = sourceURL;
    return result;
  }

  AIRichResponseImageURL._();

  factory AIRichResponseImageURL.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AIRichResponseImageURL()..mergeFromBuffer(data, registry);
  factory AIRichResponseImageURL.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AIRichResponseImageURL()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'AIRichResponseImageURL',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAAICommonDeprecated'),
      createEmptyInstance: AIRichResponseImageURL.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'imagePreviewURL',
        protoName: 'imagePreviewURL')
    ..aOS(2, _omitFieldNames ? '' : 'imageHighResURL',
        protoName: 'imageHighResURL')
    ..aOS(3, _omitFieldNames ? '' : 'sourceURL', protoName: 'sourceURL')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AIRichResponseImageURL clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AIRichResponseImageURL copyWith(
          void Function(AIRichResponseImageURL) updates) =>
      super.copyWith((message) => updates(message as AIRichResponseImageURL))
          as AIRichResponseImageURL;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use AIRichResponseImageURL() / AIRichResponseImageURL.new instead')
  static AIRichResponseImageURL create() => AIRichResponseImageURL._();
  static $pb.GeneratedMessage $_createMessage() => AIRichResponseImageURL._();
  @$core.override
  AIRichResponseImageURL createEmptyInstance() => AIRichResponseImageURL._();
  @$core.pragma('dart2js:noInline')
  static AIRichResponseImageURL getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<AIRichResponseImageURL>(
          AIRichResponseImageURL.$_createMessage);
  static AIRichResponseImageURL? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get imagePreviewURL => $_getSZ(0);
  @$pb.TagNumber(1)
  set imagePreviewURL($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasImagePreviewURL() => $_has(0);
  @$pb.TagNumber(1)
  void clearImagePreviewURL() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get imageHighResURL => $_getSZ(1);
  @$pb.TagNumber(2)
  set imageHighResURL($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasImageHighResURL() => $_has(1);
  @$pb.TagNumber(2)
  void clearImageHighResURL() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get sourceURL => $_getSZ(2);
  @$pb.TagNumber(3)
  set sourceURL($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasSourceURL() => $_has(2);
  @$pb.TagNumber(3)
  void clearSourceURL() => $_clearField(3);
}

class AIRichResponseGridImageMetadata extends $pb.GeneratedMessage {
  factory AIRichResponseGridImageMetadata({
    AIRichResponseImageURL? gridImageURL,
    $core.Iterable<AIRichResponseImageURL>? imageURLs,
  }) {
    final result = AIRichResponseGridImageMetadata._();
    if (gridImageURL != null) result.gridImageURL = gridImageURL;
    if (imageURLs != null) result.imageURLs.addAll(imageURLs);
    return result;
  }

  AIRichResponseGridImageMetadata._();

  factory AIRichResponseGridImageMetadata.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AIRichResponseGridImageMetadata()..mergeFromBuffer(data, registry);
  factory AIRichResponseGridImageMetadata.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AIRichResponseGridImageMetadata()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'AIRichResponseGridImageMetadata',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAAICommonDeprecated'),
      createEmptyInstance: AIRichResponseGridImageMetadata.$_createMessage)
    ..aOM<AIRichResponseImageURL>(1, _omitFieldNames ? '' : 'gridImageURL',
        protoName: 'gridImageURL',
        subBuilder: AIRichResponseImageURL.$_createMessage)
    ..pPM<AIRichResponseImageURL>(2, _omitFieldNames ? '' : 'imageURLs',
        protoName: 'imageURLs',
        subBuilder: AIRichResponseImageURL.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AIRichResponseGridImageMetadata clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AIRichResponseGridImageMetadata copyWith(
          void Function(AIRichResponseGridImageMetadata) updates) =>
      super.copyWith(
              (message) => updates(message as AIRichResponseGridImageMetadata))
          as AIRichResponseGridImageMetadata;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use AIRichResponseGridImageMetadata() / AIRichResponseGridImageMetadata.new instead')
  static AIRichResponseGridImageMetadata create() =>
      AIRichResponseGridImageMetadata._();
  static $pb.GeneratedMessage $_createMessage() =>
      AIRichResponseGridImageMetadata._();
  @$core.override
  AIRichResponseGridImageMetadata createEmptyInstance() =>
      AIRichResponseGridImageMetadata._();
  @$core.pragma('dart2js:noInline')
  static AIRichResponseGridImageMetadata getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<AIRichResponseGridImageMetadata>(
          AIRichResponseGridImageMetadata.$_createMessage);
  static AIRichResponseGridImageMetadata? _defaultInstance;

  @$pb.TagNumber(1)
  AIRichResponseImageURL get gridImageURL => $_getN(0);
  @$pb.TagNumber(1)
  set gridImageURL(AIRichResponseImageURL value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasGridImageURL() => $_has(0);
  @$pb.TagNumber(1)
  void clearGridImageURL() => $_clearField(1);
  @$pb.TagNumber(1)
  AIRichResponseImageURL ensureGridImageURL() => $_ensure(0);

  @$pb.TagNumber(2)
  $pb.PbList<AIRichResponseImageURL> get imageURLs => $_getList(1);
}

class AIRichResponseTableMetadata_AIRichResponseTableRow
    extends $pb.GeneratedMessage {
  factory AIRichResponseTableMetadata_AIRichResponseTableRow({
    $core.Iterable<$core.String>? items,
    $core.bool? isHeading,
  }) {
    final result = AIRichResponseTableMetadata_AIRichResponseTableRow._();
    if (items != null) result.items.addAll(items);
    if (isHeading != null) result.isHeading = isHeading;
    return result;
  }

  AIRichResponseTableMetadata_AIRichResponseTableRow._();

  factory AIRichResponseTableMetadata_AIRichResponseTableRow.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AIRichResponseTableMetadata_AIRichResponseTableRow()
        ..mergeFromBuffer(data, registry);
  factory AIRichResponseTableMetadata_AIRichResponseTableRow.fromJson(
          $core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AIRichResponseTableMetadata_AIRichResponseTableRow()
        ..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames
          ? ''
          : 'AIRichResponseTableMetadata.AIRichResponseTableRow',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAAICommonDeprecated'),
      createEmptyInstance:
          AIRichResponseTableMetadata_AIRichResponseTableRow.$_createMessage)
    ..pPS(1, _omitFieldNames ? '' : 'items')
    ..aOB(2, _omitFieldNames ? '' : 'isHeading', protoName: 'isHeading')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AIRichResponseTableMetadata_AIRichResponseTableRow clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AIRichResponseTableMetadata_AIRichResponseTableRow copyWith(
          void Function(AIRichResponseTableMetadata_AIRichResponseTableRow)
              updates) =>
      super.copyWith((message) => updates(
              message as AIRichResponseTableMetadata_AIRichResponseTableRow))
          as AIRichResponseTableMetadata_AIRichResponseTableRow;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use AIRichResponseTableMetadata_AIRichResponseTableRow() / AIRichResponseTableMetadata_AIRichResponseTableRow.new instead')
  static AIRichResponseTableMetadata_AIRichResponseTableRow create() =>
      AIRichResponseTableMetadata_AIRichResponseTableRow._();
  static $pb.GeneratedMessage $_createMessage() =>
      AIRichResponseTableMetadata_AIRichResponseTableRow._();
  @$core.override
  AIRichResponseTableMetadata_AIRichResponseTableRow createEmptyInstance() =>
      AIRichResponseTableMetadata_AIRichResponseTableRow._();
  @$core.pragma('dart2js:noInline')
  static AIRichResponseTableMetadata_AIRichResponseTableRow getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<
              AIRichResponseTableMetadata_AIRichResponseTableRow>(
          AIRichResponseTableMetadata_AIRichResponseTableRow.$_createMessage);
  static AIRichResponseTableMetadata_AIRichResponseTableRow? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<$core.String> get items => $_getList(0);

  @$pb.TagNumber(2)
  $core.bool get isHeading => $_getBF(1);
  @$pb.TagNumber(2)
  set isHeading($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasIsHeading() => $_has(1);
  @$pb.TagNumber(2)
  void clearIsHeading() => $_clearField(2);
}

class AIRichResponseTableMetadata extends $pb.GeneratedMessage {
  factory AIRichResponseTableMetadata({
    $core.Iterable<AIRichResponseTableMetadata_AIRichResponseTableRow>? rows,
    $core.String? title,
  }) {
    final result = AIRichResponseTableMetadata._();
    if (rows != null) result.rows.addAll(rows);
    if (title != null) result.title = title;
    return result;
  }

  AIRichResponseTableMetadata._();

  factory AIRichResponseTableMetadata.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AIRichResponseTableMetadata()..mergeFromBuffer(data, registry);
  factory AIRichResponseTableMetadata.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AIRichResponseTableMetadata()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'AIRichResponseTableMetadata',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAAICommonDeprecated'),
      createEmptyInstance: AIRichResponseTableMetadata.$_createMessage)
    ..pPM<AIRichResponseTableMetadata_AIRichResponseTableRow>(
        1, _omitFieldNames ? '' : 'rows',
        subBuilder:
            AIRichResponseTableMetadata_AIRichResponseTableRow.$_createMessage)
    ..aOS(2, _omitFieldNames ? '' : 'title')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AIRichResponseTableMetadata clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AIRichResponseTableMetadata copyWith(
          void Function(AIRichResponseTableMetadata) updates) =>
      super.copyWith(
              (message) => updates(message as AIRichResponseTableMetadata))
          as AIRichResponseTableMetadata;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use AIRichResponseTableMetadata() / AIRichResponseTableMetadata.new instead')
  static AIRichResponseTableMetadata create() =>
      AIRichResponseTableMetadata._();
  static $pb.GeneratedMessage $_createMessage() =>
      AIRichResponseTableMetadata._();
  @$core.override
  AIRichResponseTableMetadata createEmptyInstance() =>
      AIRichResponseTableMetadata._();
  @$core.pragma('dart2js:noInline')
  static AIRichResponseTableMetadata getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<AIRichResponseTableMetadata>(
          AIRichResponseTableMetadata.$_createMessage);
  static AIRichResponseTableMetadata? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<AIRichResponseTableMetadata_AIRichResponseTableRow> get rows =>
      $_getList(0);

  @$pb.TagNumber(2)
  $core.String get title => $_getSZ(1);
  @$pb.TagNumber(2)
  set title($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasTitle() => $_has(1);
  @$pb.TagNumber(2)
  void clearTitle() => $_clearField(2);
}

class AIRichResponseLatexMetadata_AIRichResponseLatexExpression
    extends $pb.GeneratedMessage {
  factory AIRichResponseLatexMetadata_AIRichResponseLatexExpression({
    $core.String? latexExpression,
    $core.String? uRL,
    $core.double? width,
    $core.double? height,
    $core.double? fontHeight,
    $core.double? imageTopPadding,
    $core.double? imageLeadingPadding,
    $core.double? imageBottomPadding,
    $core.double? imageTrailingPadding,
  }) {
    final result =
        AIRichResponseLatexMetadata_AIRichResponseLatexExpression._();
    if (latexExpression != null) result.latexExpression = latexExpression;
    if (uRL != null) result.uRL = uRL;
    if (width != null) result.width = width;
    if (height != null) result.height = height;
    if (fontHeight != null) result.fontHeight = fontHeight;
    if (imageTopPadding != null) result.imageTopPadding = imageTopPadding;
    if (imageLeadingPadding != null)
      result.imageLeadingPadding = imageLeadingPadding;
    if (imageBottomPadding != null)
      result.imageBottomPadding = imageBottomPadding;
    if (imageTrailingPadding != null)
      result.imageTrailingPadding = imageTrailingPadding;
    return result;
  }

  AIRichResponseLatexMetadata_AIRichResponseLatexExpression._();

  factory AIRichResponseLatexMetadata_AIRichResponseLatexExpression.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AIRichResponseLatexMetadata_AIRichResponseLatexExpression()
        ..mergeFromBuffer(data, registry);
  factory AIRichResponseLatexMetadata_AIRichResponseLatexExpression.fromJson(
          $core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AIRichResponseLatexMetadata_AIRichResponseLatexExpression()
        ..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames
          ? ''
          : 'AIRichResponseLatexMetadata.AIRichResponseLatexExpression',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAAICommonDeprecated'),
      createEmptyInstance:
          AIRichResponseLatexMetadata_AIRichResponseLatexExpression
              .$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'latexExpression',
        protoName: 'latexExpression')
    ..aOS(2, _omitFieldNames ? '' : 'URL', protoName: 'URL')
    ..aD(3, _omitFieldNames ? '' : 'width')
    ..aD(4, _omitFieldNames ? '' : 'height')
    ..aD(5, _omitFieldNames ? '' : 'fontHeight', protoName: 'fontHeight')
    ..aD(6, _omitFieldNames ? '' : 'imageTopPadding',
        protoName: 'imageTopPadding')
    ..aD(7, _omitFieldNames ? '' : 'imageLeadingPadding',
        protoName: 'imageLeadingPadding')
    ..aD(8, _omitFieldNames ? '' : 'imageBottomPadding',
        protoName: 'imageBottomPadding')
    ..aD(9, _omitFieldNames ? '' : 'imageTrailingPadding',
        protoName: 'imageTrailingPadding')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AIRichResponseLatexMetadata_AIRichResponseLatexExpression clone() =>
      deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AIRichResponseLatexMetadata_AIRichResponseLatexExpression copyWith(
          void Function(
                  AIRichResponseLatexMetadata_AIRichResponseLatexExpression)
              updates) =>
      super.copyWith((message) => updates(message
              as AIRichResponseLatexMetadata_AIRichResponseLatexExpression))
          as AIRichResponseLatexMetadata_AIRichResponseLatexExpression;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use AIRichResponseLatexMetadata_AIRichResponseLatexExpression() / AIRichResponseLatexMetadata_AIRichResponseLatexExpression.new instead')
  static AIRichResponseLatexMetadata_AIRichResponseLatexExpression create() =>
      AIRichResponseLatexMetadata_AIRichResponseLatexExpression._();
  static $pb.GeneratedMessage $_createMessage() =>
      AIRichResponseLatexMetadata_AIRichResponseLatexExpression._();
  @$core.override
  AIRichResponseLatexMetadata_AIRichResponseLatexExpression
      createEmptyInstance() =>
          AIRichResponseLatexMetadata_AIRichResponseLatexExpression._();
  @$core.pragma('dart2js:noInline')
  static AIRichResponseLatexMetadata_AIRichResponseLatexExpression
      getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<
              AIRichResponseLatexMetadata_AIRichResponseLatexExpression>(
          AIRichResponseLatexMetadata_AIRichResponseLatexExpression
              .$_createMessage);
  static AIRichResponseLatexMetadata_AIRichResponseLatexExpression?
      _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get latexExpression => $_getSZ(0);
  @$pb.TagNumber(1)
  set latexExpression($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasLatexExpression() => $_has(0);
  @$pb.TagNumber(1)
  void clearLatexExpression() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get uRL => $_getSZ(1);
  @$pb.TagNumber(2)
  set uRL($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasURL() => $_has(1);
  @$pb.TagNumber(2)
  void clearURL() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.double get width => $_getN(2);
  @$pb.TagNumber(3)
  set width($core.double value) => $_setDouble(2, value);
  @$pb.TagNumber(3)
  $core.bool hasWidth() => $_has(2);
  @$pb.TagNumber(3)
  void clearWidth() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.double get height => $_getN(3);
  @$pb.TagNumber(4)
  set height($core.double value) => $_setDouble(3, value);
  @$pb.TagNumber(4)
  $core.bool hasHeight() => $_has(3);
  @$pb.TagNumber(4)
  void clearHeight() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.double get fontHeight => $_getN(4);
  @$pb.TagNumber(5)
  set fontHeight($core.double value) => $_setDouble(4, value);
  @$pb.TagNumber(5)
  $core.bool hasFontHeight() => $_has(4);
  @$pb.TagNumber(5)
  void clearFontHeight() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.double get imageTopPadding => $_getN(5);
  @$pb.TagNumber(6)
  set imageTopPadding($core.double value) => $_setDouble(5, value);
  @$pb.TagNumber(6)
  $core.bool hasImageTopPadding() => $_has(5);
  @$pb.TagNumber(6)
  void clearImageTopPadding() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.double get imageLeadingPadding => $_getN(6);
  @$pb.TagNumber(7)
  set imageLeadingPadding($core.double value) => $_setDouble(6, value);
  @$pb.TagNumber(7)
  $core.bool hasImageLeadingPadding() => $_has(6);
  @$pb.TagNumber(7)
  void clearImageLeadingPadding() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.double get imageBottomPadding => $_getN(7);
  @$pb.TagNumber(8)
  set imageBottomPadding($core.double value) => $_setDouble(7, value);
  @$pb.TagNumber(8)
  $core.bool hasImageBottomPadding() => $_has(7);
  @$pb.TagNumber(8)
  void clearImageBottomPadding() => $_clearField(8);

  @$pb.TagNumber(9)
  $core.double get imageTrailingPadding => $_getN(8);
  @$pb.TagNumber(9)
  set imageTrailingPadding($core.double value) => $_setDouble(8, value);
  @$pb.TagNumber(9)
  $core.bool hasImageTrailingPadding() => $_has(8);
  @$pb.TagNumber(9)
  void clearImageTrailingPadding() => $_clearField(9);
}

class AIRichResponseLatexMetadata extends $pb.GeneratedMessage {
  factory AIRichResponseLatexMetadata({
    $core.String? text,
    $core.Iterable<AIRichResponseLatexMetadata_AIRichResponseLatexExpression>?
        expressions,
  }) {
    final result = AIRichResponseLatexMetadata._();
    if (text != null) result.text = text;
    if (expressions != null) result.expressions.addAll(expressions);
    return result;
  }

  AIRichResponseLatexMetadata._();

  factory AIRichResponseLatexMetadata.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AIRichResponseLatexMetadata()..mergeFromBuffer(data, registry);
  factory AIRichResponseLatexMetadata.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AIRichResponseLatexMetadata()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'AIRichResponseLatexMetadata',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAAICommonDeprecated'),
      createEmptyInstance: AIRichResponseLatexMetadata.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'text')
    ..pPM<AIRichResponseLatexMetadata_AIRichResponseLatexExpression>(
        2, _omitFieldNames ? '' : 'expressions',
        subBuilder: AIRichResponseLatexMetadata_AIRichResponseLatexExpression
            .$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AIRichResponseLatexMetadata clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AIRichResponseLatexMetadata copyWith(
          void Function(AIRichResponseLatexMetadata) updates) =>
      super.copyWith(
              (message) => updates(message as AIRichResponseLatexMetadata))
          as AIRichResponseLatexMetadata;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use AIRichResponseLatexMetadata() / AIRichResponseLatexMetadata.new instead')
  static AIRichResponseLatexMetadata create() =>
      AIRichResponseLatexMetadata._();
  static $pb.GeneratedMessage $_createMessage() =>
      AIRichResponseLatexMetadata._();
  @$core.override
  AIRichResponseLatexMetadata createEmptyInstance() =>
      AIRichResponseLatexMetadata._();
  @$core.pragma('dart2js:noInline')
  static AIRichResponseLatexMetadata getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<AIRichResponseLatexMetadata>(
          AIRichResponseLatexMetadata.$_createMessage);
  static AIRichResponseLatexMetadata? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get text => $_getSZ(0);
  @$pb.TagNumber(1)
  set text($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasText() => $_has(0);
  @$pb.TagNumber(1)
  void clearText() => $_clearField(1);

  @$pb.TagNumber(2)
  $pb.PbList<AIRichResponseLatexMetadata_AIRichResponseLatexExpression>
      get expressions => $_getList(1);
}

class AIRichResponseMapMetadata_AIRichResponseMapAnnotation
    extends $pb.GeneratedMessage {
  factory AIRichResponseMapMetadata_AIRichResponseMapAnnotation({
    $core.int? annotationNumber,
    $core.double? latitude,
    $core.double? longitude,
    $core.String? title,
    $core.String? body,
  }) {
    final result = AIRichResponseMapMetadata_AIRichResponseMapAnnotation._();
    if (annotationNumber != null) result.annotationNumber = annotationNumber;
    if (latitude != null) result.latitude = latitude;
    if (longitude != null) result.longitude = longitude;
    if (title != null) result.title = title;
    if (body != null) result.body = body;
    return result;
  }

  AIRichResponseMapMetadata_AIRichResponseMapAnnotation._();

  factory AIRichResponseMapMetadata_AIRichResponseMapAnnotation.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AIRichResponseMapMetadata_AIRichResponseMapAnnotation()
        ..mergeFromBuffer(data, registry);
  factory AIRichResponseMapMetadata_AIRichResponseMapAnnotation.fromJson(
          $core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AIRichResponseMapMetadata_AIRichResponseMapAnnotation()
        ..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames
          ? ''
          : 'AIRichResponseMapMetadata.AIRichResponseMapAnnotation',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAAICommonDeprecated'),
      createEmptyInstance:
          AIRichResponseMapMetadata_AIRichResponseMapAnnotation.$_createMessage)
    ..aI(1, _omitFieldNames ? '' : 'annotationNumber',
        protoName: 'annotationNumber', fieldType: $pb.PbFieldType.OU3)
    ..aD(2, _omitFieldNames ? '' : 'latitude')
    ..aD(3, _omitFieldNames ? '' : 'longitude')
    ..aOS(4, _omitFieldNames ? '' : 'title')
    ..aOS(5, _omitFieldNames ? '' : 'body')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AIRichResponseMapMetadata_AIRichResponseMapAnnotation clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AIRichResponseMapMetadata_AIRichResponseMapAnnotation copyWith(
          void Function(AIRichResponseMapMetadata_AIRichResponseMapAnnotation)
              updates) =>
      super.copyWith((message) => updates(
              message as AIRichResponseMapMetadata_AIRichResponseMapAnnotation))
          as AIRichResponseMapMetadata_AIRichResponseMapAnnotation;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use AIRichResponseMapMetadata_AIRichResponseMapAnnotation() / AIRichResponseMapMetadata_AIRichResponseMapAnnotation.new instead')
  static AIRichResponseMapMetadata_AIRichResponseMapAnnotation create() =>
      AIRichResponseMapMetadata_AIRichResponseMapAnnotation._();
  static $pb.GeneratedMessage $_createMessage() =>
      AIRichResponseMapMetadata_AIRichResponseMapAnnotation._();
  @$core.override
  AIRichResponseMapMetadata_AIRichResponseMapAnnotation createEmptyInstance() =>
      AIRichResponseMapMetadata_AIRichResponseMapAnnotation._();
  @$core.pragma('dart2js:noInline')
  static AIRichResponseMapMetadata_AIRichResponseMapAnnotation getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<
              AIRichResponseMapMetadata_AIRichResponseMapAnnotation>(
          AIRichResponseMapMetadata_AIRichResponseMapAnnotation
              .$_createMessage);
  static AIRichResponseMapMetadata_AIRichResponseMapAnnotation?
      _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get annotationNumber => $_getIZ(0);
  @$pb.TagNumber(1)
  set annotationNumber($core.int value) => $_setUnsignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasAnnotationNumber() => $_has(0);
  @$pb.TagNumber(1)
  void clearAnnotationNumber() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.double get latitude => $_getN(1);
  @$pb.TagNumber(2)
  set latitude($core.double value) => $_setDouble(1, value);
  @$pb.TagNumber(2)
  $core.bool hasLatitude() => $_has(1);
  @$pb.TagNumber(2)
  void clearLatitude() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.double get longitude => $_getN(2);
  @$pb.TagNumber(3)
  set longitude($core.double value) => $_setDouble(2, value);
  @$pb.TagNumber(3)
  $core.bool hasLongitude() => $_has(2);
  @$pb.TagNumber(3)
  void clearLongitude() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get title => $_getSZ(3);
  @$pb.TagNumber(4)
  set title($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasTitle() => $_has(3);
  @$pb.TagNumber(4)
  void clearTitle() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get body => $_getSZ(4);
  @$pb.TagNumber(5)
  set body($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasBody() => $_has(4);
  @$pb.TagNumber(5)
  void clearBody() => $_clearField(5);
}

class AIRichResponseMapMetadata extends $pb.GeneratedMessage {
  factory AIRichResponseMapMetadata({
    $core.double? centerLatitude,
    $core.double? centerLongitude,
    $core.double? latitudeDelta,
    $core.double? longitudeDelta,
    $core.Iterable<AIRichResponseMapMetadata_AIRichResponseMapAnnotation>?
        annotations,
    $core.bool? showInfoList,
  }) {
    final result = AIRichResponseMapMetadata._();
    if (centerLatitude != null) result.centerLatitude = centerLatitude;
    if (centerLongitude != null) result.centerLongitude = centerLongitude;
    if (latitudeDelta != null) result.latitudeDelta = latitudeDelta;
    if (longitudeDelta != null) result.longitudeDelta = longitudeDelta;
    if (annotations != null) result.annotations.addAll(annotations);
    if (showInfoList != null) result.showInfoList = showInfoList;
    return result;
  }

  AIRichResponseMapMetadata._();

  factory AIRichResponseMapMetadata.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AIRichResponseMapMetadata()..mergeFromBuffer(data, registry);
  factory AIRichResponseMapMetadata.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AIRichResponseMapMetadata()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'AIRichResponseMapMetadata',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAAICommonDeprecated'),
      createEmptyInstance: AIRichResponseMapMetadata.$_createMessage)
    ..aD(1, _omitFieldNames ? '' : 'centerLatitude',
        protoName: 'centerLatitude')
    ..aD(2, _omitFieldNames ? '' : 'centerLongitude',
        protoName: 'centerLongitude')
    ..aD(3, _omitFieldNames ? '' : 'latitudeDelta', protoName: 'latitudeDelta')
    ..aD(4, _omitFieldNames ? '' : 'longitudeDelta',
        protoName: 'longitudeDelta')
    ..pPM<AIRichResponseMapMetadata_AIRichResponseMapAnnotation>(
        5, _omitFieldNames ? '' : 'annotations',
        subBuilder: AIRichResponseMapMetadata_AIRichResponseMapAnnotation
            .$_createMessage)
    ..aOB(6, _omitFieldNames ? '' : 'showInfoList', protoName: 'showInfoList')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AIRichResponseMapMetadata clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AIRichResponseMapMetadata copyWith(
          void Function(AIRichResponseMapMetadata) updates) =>
      super.copyWith((message) => updates(message as AIRichResponseMapMetadata))
          as AIRichResponseMapMetadata;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use AIRichResponseMapMetadata() / AIRichResponseMapMetadata.new instead')
  static AIRichResponseMapMetadata create() => AIRichResponseMapMetadata._();
  static $pb.GeneratedMessage $_createMessage() =>
      AIRichResponseMapMetadata._();
  @$core.override
  AIRichResponseMapMetadata createEmptyInstance() =>
      AIRichResponseMapMetadata._();
  @$core.pragma('dart2js:noInline')
  static AIRichResponseMapMetadata getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<AIRichResponseMapMetadata>(
          AIRichResponseMapMetadata.$_createMessage);
  static AIRichResponseMapMetadata? _defaultInstance;

  @$pb.TagNumber(1)
  $core.double get centerLatitude => $_getN(0);
  @$pb.TagNumber(1)
  set centerLatitude($core.double value) => $_setDouble(0, value);
  @$pb.TagNumber(1)
  $core.bool hasCenterLatitude() => $_has(0);
  @$pb.TagNumber(1)
  void clearCenterLatitude() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.double get centerLongitude => $_getN(1);
  @$pb.TagNumber(2)
  set centerLongitude($core.double value) => $_setDouble(1, value);
  @$pb.TagNumber(2)
  $core.bool hasCenterLongitude() => $_has(1);
  @$pb.TagNumber(2)
  void clearCenterLongitude() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.double get latitudeDelta => $_getN(2);
  @$pb.TagNumber(3)
  set latitudeDelta($core.double value) => $_setDouble(2, value);
  @$pb.TagNumber(3)
  $core.bool hasLatitudeDelta() => $_has(2);
  @$pb.TagNumber(3)
  void clearLatitudeDelta() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.double get longitudeDelta => $_getN(3);
  @$pb.TagNumber(4)
  set longitudeDelta($core.double value) => $_setDouble(3, value);
  @$pb.TagNumber(4)
  $core.bool hasLongitudeDelta() => $_has(3);
  @$pb.TagNumber(4)
  void clearLongitudeDelta() => $_clearField(4);

  @$pb.TagNumber(5)
  $pb.PbList<AIRichResponseMapMetadata_AIRichResponseMapAnnotation>
      get annotations => $_getList(4);

  @$pb.TagNumber(6)
  $core.bool get showInfoList => $_getBF(5);
  @$pb.TagNumber(6)
  set showInfoList($core.bool value) => $_setBool(5, value);
  @$pb.TagNumber(6)
  $core.bool hasShowInfoList() => $_has(5);
  @$pb.TagNumber(6)
  void clearShowInfoList() => $_clearField(6);
}

class AIRichResponseSubMessage extends $pb.GeneratedMessage {
  factory AIRichResponseSubMessage({
    AIRichResponseSubMessageType? messageType,
    AIRichResponseGridImageMetadata? gridImageMetadata,
    $core.String? messageText,
    AIRichResponseInlineImageMetadata? imageMetadata,
    AIRichResponseCodeMetadata? codeMetadata,
    AIRichResponseTableMetadata? tableMetadata,
    AIRichResponseDynamicMetadata? dynamicMetadata,
    AIRichResponseLatexMetadata? latexMetadata,
    AIRichResponseMapMetadata? mapMetadata,
    AIRichResponseContentItemsMetadata? contentItemsMetadata,
  }) {
    final result = AIRichResponseSubMessage._();
    if (messageType != null) result.messageType = messageType;
    if (gridImageMetadata != null) result.gridImageMetadata = gridImageMetadata;
    if (messageText != null) result.messageText = messageText;
    if (imageMetadata != null) result.imageMetadata = imageMetadata;
    if (codeMetadata != null) result.codeMetadata = codeMetadata;
    if (tableMetadata != null) result.tableMetadata = tableMetadata;
    if (dynamicMetadata != null) result.dynamicMetadata = dynamicMetadata;
    if (latexMetadata != null) result.latexMetadata = latexMetadata;
    if (mapMetadata != null) result.mapMetadata = mapMetadata;
    if (contentItemsMetadata != null)
      result.contentItemsMetadata = contentItemsMetadata;
    return result;
  }

  AIRichResponseSubMessage._();

  factory AIRichResponseSubMessage.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AIRichResponseSubMessage()..mergeFromBuffer(data, registry);
  factory AIRichResponseSubMessage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AIRichResponseSubMessage()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'AIRichResponseSubMessage',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAAICommonDeprecated'),
      createEmptyInstance: AIRichResponseSubMessage.$_createMessage)
    ..aE<AIRichResponseSubMessageType>(1, _omitFieldNames ? '' : 'messageType',
        protoName: 'messageType',
        enumValues: AIRichResponseSubMessageType.values)
    ..aOM<AIRichResponseGridImageMetadata>(
        2, _omitFieldNames ? '' : 'gridImageMetadata',
        protoName: 'gridImageMetadata',
        subBuilder: AIRichResponseGridImageMetadata.$_createMessage)
    ..aOS(3, _omitFieldNames ? '' : 'messageText', protoName: 'messageText')
    ..aOM<AIRichResponseInlineImageMetadata>(
        4, _omitFieldNames ? '' : 'imageMetadata',
        protoName: 'imageMetadata',
        subBuilder: AIRichResponseInlineImageMetadata.$_createMessage)
    ..aOM<AIRichResponseCodeMetadata>(5, _omitFieldNames ? '' : 'codeMetadata',
        protoName: 'codeMetadata',
        subBuilder: AIRichResponseCodeMetadata.$_createMessage)
    ..aOM<AIRichResponseTableMetadata>(
        6, _omitFieldNames ? '' : 'tableMetadata',
        protoName: 'tableMetadata',
        subBuilder: AIRichResponseTableMetadata.$_createMessage)
    ..aOM<AIRichResponseDynamicMetadata>(
        7, _omitFieldNames ? '' : 'dynamicMetadata',
        protoName: 'dynamicMetadata',
        subBuilder: AIRichResponseDynamicMetadata.$_createMessage)
    ..aOM<AIRichResponseLatexMetadata>(
        8, _omitFieldNames ? '' : 'latexMetadata',
        protoName: 'latexMetadata',
        subBuilder: AIRichResponseLatexMetadata.$_createMessage)
    ..aOM<AIRichResponseMapMetadata>(9, _omitFieldNames ? '' : 'mapMetadata',
        protoName: 'mapMetadata',
        subBuilder: AIRichResponseMapMetadata.$_createMessage)
    ..aOM<AIRichResponseContentItemsMetadata>(
        10, _omitFieldNames ? '' : 'contentItemsMetadata',
        protoName: 'contentItemsMetadata',
        subBuilder: AIRichResponseContentItemsMetadata.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AIRichResponseSubMessage clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AIRichResponseSubMessage copyWith(
          void Function(AIRichResponseSubMessage) updates) =>
      super.copyWith((message) => updates(message as AIRichResponseSubMessage))
          as AIRichResponseSubMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use AIRichResponseSubMessage() / AIRichResponseSubMessage.new instead')
  static AIRichResponseSubMessage create() => AIRichResponseSubMessage._();
  static $pb.GeneratedMessage $_createMessage() => AIRichResponseSubMessage._();
  @$core.override
  AIRichResponseSubMessage createEmptyInstance() =>
      AIRichResponseSubMessage._();
  @$core.pragma('dart2js:noInline')
  static AIRichResponseSubMessage getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<AIRichResponseSubMessage>(
          AIRichResponseSubMessage.$_createMessage);
  static AIRichResponseSubMessage? _defaultInstance;

  @$pb.TagNumber(1)
  AIRichResponseSubMessageType get messageType => $_getN(0);
  @$pb.TagNumber(1)
  set messageType(AIRichResponseSubMessageType value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasMessageType() => $_has(0);
  @$pb.TagNumber(1)
  void clearMessageType() => $_clearField(1);

  @$pb.TagNumber(2)
  AIRichResponseGridImageMetadata get gridImageMetadata => $_getN(1);
  @$pb.TagNumber(2)
  set gridImageMetadata(AIRichResponseGridImageMetadata value) =>
      $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasGridImageMetadata() => $_has(1);
  @$pb.TagNumber(2)
  void clearGridImageMetadata() => $_clearField(2);
  @$pb.TagNumber(2)
  AIRichResponseGridImageMetadata ensureGridImageMetadata() => $_ensure(1);

  @$pb.TagNumber(3)
  $core.String get messageText => $_getSZ(2);
  @$pb.TagNumber(3)
  set messageText($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasMessageText() => $_has(2);
  @$pb.TagNumber(3)
  void clearMessageText() => $_clearField(3);

  @$pb.TagNumber(4)
  AIRichResponseInlineImageMetadata get imageMetadata => $_getN(3);
  @$pb.TagNumber(4)
  set imageMetadata(AIRichResponseInlineImageMetadata value) =>
      $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasImageMetadata() => $_has(3);
  @$pb.TagNumber(4)
  void clearImageMetadata() => $_clearField(4);
  @$pb.TagNumber(4)
  AIRichResponseInlineImageMetadata ensureImageMetadata() => $_ensure(3);

  @$pb.TagNumber(5)
  AIRichResponseCodeMetadata get codeMetadata => $_getN(4);
  @$pb.TagNumber(5)
  set codeMetadata(AIRichResponseCodeMetadata value) => $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasCodeMetadata() => $_has(4);
  @$pb.TagNumber(5)
  void clearCodeMetadata() => $_clearField(5);
  @$pb.TagNumber(5)
  AIRichResponseCodeMetadata ensureCodeMetadata() => $_ensure(4);

  @$pb.TagNumber(6)
  AIRichResponseTableMetadata get tableMetadata => $_getN(5);
  @$pb.TagNumber(6)
  set tableMetadata(AIRichResponseTableMetadata value) => $_setField(6, value);
  @$pb.TagNumber(6)
  $core.bool hasTableMetadata() => $_has(5);
  @$pb.TagNumber(6)
  void clearTableMetadata() => $_clearField(6);
  @$pb.TagNumber(6)
  AIRichResponseTableMetadata ensureTableMetadata() => $_ensure(5);

  @$pb.TagNumber(7)
  AIRichResponseDynamicMetadata get dynamicMetadata => $_getN(6);
  @$pb.TagNumber(7)
  set dynamicMetadata(AIRichResponseDynamicMetadata value) =>
      $_setField(7, value);
  @$pb.TagNumber(7)
  $core.bool hasDynamicMetadata() => $_has(6);
  @$pb.TagNumber(7)
  void clearDynamicMetadata() => $_clearField(7);
  @$pb.TagNumber(7)
  AIRichResponseDynamicMetadata ensureDynamicMetadata() => $_ensure(6);

  @$pb.TagNumber(8)
  AIRichResponseLatexMetadata get latexMetadata => $_getN(7);
  @$pb.TagNumber(8)
  set latexMetadata(AIRichResponseLatexMetadata value) => $_setField(8, value);
  @$pb.TagNumber(8)
  $core.bool hasLatexMetadata() => $_has(7);
  @$pb.TagNumber(8)
  void clearLatexMetadata() => $_clearField(8);
  @$pb.TagNumber(8)
  AIRichResponseLatexMetadata ensureLatexMetadata() => $_ensure(7);

  @$pb.TagNumber(9)
  AIRichResponseMapMetadata get mapMetadata => $_getN(8);
  @$pb.TagNumber(9)
  set mapMetadata(AIRichResponseMapMetadata value) => $_setField(9, value);
  @$pb.TagNumber(9)
  $core.bool hasMapMetadata() => $_has(8);
  @$pb.TagNumber(9)
  void clearMapMetadata() => $_clearField(9);
  @$pb.TagNumber(9)
  AIRichResponseMapMetadata ensureMapMetadata() => $_ensure(8);

  @$pb.TagNumber(10)
  AIRichResponseContentItemsMetadata get contentItemsMetadata => $_getN(9);
  @$pb.TagNumber(10)
  set contentItemsMetadata(AIRichResponseContentItemsMetadata value) =>
      $_setField(10, value);
  @$pb.TagNumber(10)
  $core.bool hasContentItemsMetadata() => $_has(9);
  @$pb.TagNumber(10)
  void clearContentItemsMetadata() => $_clearField(10);
  @$pb.TagNumber(10)
  AIRichResponseContentItemsMetadata ensureContentItemsMetadata() =>
      $_ensure(9);
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
