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

import 'package:protobuf/protobuf.dart' as $pb;

class AIRichResponseMessageType extends $pb.ProtobufEnum {
  static const AIRichResponseMessageType AI_RICH_RESPONSE_TYPE_UNKNOWN =
      AIRichResponseMessageType._(
          0, _omitEnumNames ? '' : 'AI_RICH_RESPONSE_TYPE_UNKNOWN');
  static const AIRichResponseMessageType AI_RICH_RESPONSE_TYPE_STANDARD =
      AIRichResponseMessageType._(
          1, _omitEnumNames ? '' : 'AI_RICH_RESPONSE_TYPE_STANDARD');

  static const $core.List<AIRichResponseMessageType> values =
      <AIRichResponseMessageType>[
    AI_RICH_RESPONSE_TYPE_UNKNOWN,
    AI_RICH_RESPONSE_TYPE_STANDARD,
  ];

  static final $core.List<AIRichResponseMessageType?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 1);
  static AIRichResponseMessageType? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const AIRichResponseMessageType._(super.value, super.name);
}

class AIRichResponseSubMessageType extends $pb.ProtobufEnum {
  static const AIRichResponseSubMessageType AI_RICH_RESPONSE_UNKNOWN =
      AIRichResponseSubMessageType._(
          0, _omitEnumNames ? '' : 'AI_RICH_RESPONSE_UNKNOWN');
  static const AIRichResponseSubMessageType AI_RICH_RESPONSE_GRID_IMAGE =
      AIRichResponseSubMessageType._(
          1, _omitEnumNames ? '' : 'AI_RICH_RESPONSE_GRID_IMAGE');
  static const AIRichResponseSubMessageType AI_RICH_RESPONSE_TEXT =
      AIRichResponseSubMessageType._(
          2, _omitEnumNames ? '' : 'AI_RICH_RESPONSE_TEXT');
  static const AIRichResponseSubMessageType AI_RICH_RESPONSE_INLINE_IMAGE =
      AIRichResponseSubMessageType._(
          3, _omitEnumNames ? '' : 'AI_RICH_RESPONSE_INLINE_IMAGE');
  static const AIRichResponseSubMessageType AI_RICH_RESPONSE_TABLE =
      AIRichResponseSubMessageType._(
          4, _omitEnumNames ? '' : 'AI_RICH_RESPONSE_TABLE');
  static const AIRichResponseSubMessageType AI_RICH_RESPONSE_CODE =
      AIRichResponseSubMessageType._(
          5, _omitEnumNames ? '' : 'AI_RICH_RESPONSE_CODE');
  static const AIRichResponseSubMessageType AI_RICH_RESPONSE_DYNAMIC =
      AIRichResponseSubMessageType._(
          6, _omitEnumNames ? '' : 'AI_RICH_RESPONSE_DYNAMIC');
  static const AIRichResponseSubMessageType AI_RICH_RESPONSE_MAP =
      AIRichResponseSubMessageType._(
          7, _omitEnumNames ? '' : 'AI_RICH_RESPONSE_MAP');
  static const AIRichResponseSubMessageType AI_RICH_RESPONSE_LATEX =
      AIRichResponseSubMessageType._(
          8, _omitEnumNames ? '' : 'AI_RICH_RESPONSE_LATEX');
  static const AIRichResponseSubMessageType AI_RICH_RESPONSE_CONTENT_ITEMS =
      AIRichResponseSubMessageType._(
          9, _omitEnumNames ? '' : 'AI_RICH_RESPONSE_CONTENT_ITEMS');

  static const $core.List<AIRichResponseSubMessageType> values =
      <AIRichResponseSubMessageType>[
    AI_RICH_RESPONSE_UNKNOWN,
    AI_RICH_RESPONSE_GRID_IMAGE,
    AI_RICH_RESPONSE_TEXT,
    AI_RICH_RESPONSE_INLINE_IMAGE,
    AI_RICH_RESPONSE_TABLE,
    AI_RICH_RESPONSE_CODE,
    AI_RICH_RESPONSE_DYNAMIC,
    AI_RICH_RESPONSE_MAP,
    AI_RICH_RESPONSE_LATEX,
    AI_RICH_RESPONSE_CONTENT_ITEMS,
  ];

  static final $core.List<AIRichResponseSubMessageType?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 9);
  static AIRichResponseSubMessageType? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const AIRichResponseSubMessageType._(super.value, super.name);
}

class AIRichResponseInlineImageMetadata_AIRichResponseImageAlignment
    extends $pb.ProtobufEnum {
  static const AIRichResponseInlineImageMetadata_AIRichResponseImageAlignment
      AI_RICH_RESPONSE_IMAGE_LAYOUT_LEADING_ALIGNED =
      AIRichResponseInlineImageMetadata_AIRichResponseImageAlignment._(
          0,
          _omitEnumNames
              ? ''
              : 'AI_RICH_RESPONSE_IMAGE_LAYOUT_LEADING_ALIGNED');
  static const AIRichResponseInlineImageMetadata_AIRichResponseImageAlignment
      AI_RICH_RESPONSE_IMAGE_LAYOUT_TRAILING_ALIGNED =
      AIRichResponseInlineImageMetadata_AIRichResponseImageAlignment._(
          1,
          _omitEnumNames
              ? ''
              : 'AI_RICH_RESPONSE_IMAGE_LAYOUT_TRAILING_ALIGNED');
  static const AIRichResponseInlineImageMetadata_AIRichResponseImageAlignment
      AI_RICH_RESPONSE_IMAGE_LAYOUT_CENTER_ALIGNED =
      AIRichResponseInlineImageMetadata_AIRichResponseImageAlignment._(2,
          _omitEnumNames ? '' : 'AI_RICH_RESPONSE_IMAGE_LAYOUT_CENTER_ALIGNED');

  static const $core
      .List<AIRichResponseInlineImageMetadata_AIRichResponseImageAlignment>
      values = <AIRichResponseInlineImageMetadata_AIRichResponseImageAlignment>[
    AI_RICH_RESPONSE_IMAGE_LAYOUT_LEADING_ALIGNED,
    AI_RICH_RESPONSE_IMAGE_LAYOUT_TRAILING_ALIGNED,
    AI_RICH_RESPONSE_IMAGE_LAYOUT_CENTER_ALIGNED,
  ];

  static final $core
      .List<AIRichResponseInlineImageMetadata_AIRichResponseImageAlignment?>
      _byValue = $pb.ProtobufEnum.$_initByValueList(values, 2);
  static AIRichResponseInlineImageMetadata_AIRichResponseImageAlignment?
      valueOf($core.int value) =>
          value < 0 || value >= _byValue.length ? null : _byValue[value];

  const AIRichResponseInlineImageMetadata_AIRichResponseImageAlignment._(
      super.value, super.name);
}

class AIRichResponseCodeMetadata_AIRichResponseCodeHighlightType
    extends $pb.ProtobufEnum {
  static const AIRichResponseCodeMetadata_AIRichResponseCodeHighlightType
      AI_RICH_RESPONSE_CODE_HIGHLIGHT_DEFAULT =
      AIRichResponseCodeMetadata_AIRichResponseCodeHighlightType._(
          0, _omitEnumNames ? '' : 'AI_RICH_RESPONSE_CODE_HIGHLIGHT_DEFAULT');
  static const AIRichResponseCodeMetadata_AIRichResponseCodeHighlightType
      AI_RICH_RESPONSE_CODE_HIGHLIGHT_KEYWORD =
      AIRichResponseCodeMetadata_AIRichResponseCodeHighlightType._(
          1, _omitEnumNames ? '' : 'AI_RICH_RESPONSE_CODE_HIGHLIGHT_KEYWORD');
  static const AIRichResponseCodeMetadata_AIRichResponseCodeHighlightType
      AI_RICH_RESPONSE_CODE_HIGHLIGHT_METHOD =
      AIRichResponseCodeMetadata_AIRichResponseCodeHighlightType._(
          2, _omitEnumNames ? '' : 'AI_RICH_RESPONSE_CODE_HIGHLIGHT_METHOD');
  static const AIRichResponseCodeMetadata_AIRichResponseCodeHighlightType
      AI_RICH_RESPONSE_CODE_HIGHLIGHT_STRING =
      AIRichResponseCodeMetadata_AIRichResponseCodeHighlightType._(
          3, _omitEnumNames ? '' : 'AI_RICH_RESPONSE_CODE_HIGHLIGHT_STRING');
  static const AIRichResponseCodeMetadata_AIRichResponseCodeHighlightType
      AI_RICH_RESPONSE_CODE_HIGHLIGHT_NUMBER =
      AIRichResponseCodeMetadata_AIRichResponseCodeHighlightType._(
          4, _omitEnumNames ? '' : 'AI_RICH_RESPONSE_CODE_HIGHLIGHT_NUMBER');
  static const AIRichResponseCodeMetadata_AIRichResponseCodeHighlightType
      AI_RICH_RESPONSE_CODE_HIGHLIGHT_COMMENT =
      AIRichResponseCodeMetadata_AIRichResponseCodeHighlightType._(
          5, _omitEnumNames ? '' : 'AI_RICH_RESPONSE_CODE_HIGHLIGHT_COMMENT');

  static const $core
      .List<AIRichResponseCodeMetadata_AIRichResponseCodeHighlightType>
      values = <AIRichResponseCodeMetadata_AIRichResponseCodeHighlightType>[
    AI_RICH_RESPONSE_CODE_HIGHLIGHT_DEFAULT,
    AI_RICH_RESPONSE_CODE_HIGHLIGHT_KEYWORD,
    AI_RICH_RESPONSE_CODE_HIGHLIGHT_METHOD,
    AI_RICH_RESPONSE_CODE_HIGHLIGHT_STRING,
    AI_RICH_RESPONSE_CODE_HIGHLIGHT_NUMBER,
    AI_RICH_RESPONSE_CODE_HIGHLIGHT_COMMENT,
  ];

  static final $core
      .List<AIRichResponseCodeMetadata_AIRichResponseCodeHighlightType?>
      _byValue = $pb.ProtobufEnum.$_initByValueList(values, 5);
  static AIRichResponseCodeMetadata_AIRichResponseCodeHighlightType? valueOf(
          $core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const AIRichResponseCodeMetadata_AIRichResponseCodeHighlightType._(
      super.value, super.name);
}

class AIRichResponseDynamicMetadata_AIRichResponseDynamicMetadataType
    extends $pb.ProtobufEnum {
  static const AIRichResponseDynamicMetadata_AIRichResponseDynamicMetadataType
      AI_RICH_RESPONSE_DYNAMIC_METADATA_TYPE_UNKNOWN =
      AIRichResponseDynamicMetadata_AIRichResponseDynamicMetadataType._(
          0,
          _omitEnumNames
              ? ''
              : 'AI_RICH_RESPONSE_DYNAMIC_METADATA_TYPE_UNKNOWN');
  static const AIRichResponseDynamicMetadata_AIRichResponseDynamicMetadataType
      AI_RICH_RESPONSE_DYNAMIC_METADATA_TYPE_IMAGE =
      AIRichResponseDynamicMetadata_AIRichResponseDynamicMetadataType._(1,
          _omitEnumNames ? '' : 'AI_RICH_RESPONSE_DYNAMIC_METADATA_TYPE_IMAGE');
  static const AIRichResponseDynamicMetadata_AIRichResponseDynamicMetadataType
      AI_RICH_RESPONSE_DYNAMIC_METADATA_TYPE_GIF =
      AIRichResponseDynamicMetadata_AIRichResponseDynamicMetadataType._(2,
          _omitEnumNames ? '' : 'AI_RICH_RESPONSE_DYNAMIC_METADATA_TYPE_GIF');

  static const $core
      .List<AIRichResponseDynamicMetadata_AIRichResponseDynamicMetadataType>
      values =
      <AIRichResponseDynamicMetadata_AIRichResponseDynamicMetadataType>[
    AI_RICH_RESPONSE_DYNAMIC_METADATA_TYPE_UNKNOWN,
    AI_RICH_RESPONSE_DYNAMIC_METADATA_TYPE_IMAGE,
    AI_RICH_RESPONSE_DYNAMIC_METADATA_TYPE_GIF,
  ];

  static final $core
      .List<AIRichResponseDynamicMetadata_AIRichResponseDynamicMetadataType?>
      _byValue = $pb.ProtobufEnum.$_initByValueList(values, 2);
  static AIRichResponseDynamicMetadata_AIRichResponseDynamicMetadataType?
      valueOf($core.int value) =>
          value < 0 || value >= _byValue.length ? null : _byValue[value];

  const AIRichResponseDynamicMetadata_AIRichResponseDynamicMetadataType._(
      super.value, super.name);
}

class AIRichResponseContentItemsMetadata_ContentType extends $pb.ProtobufEnum {
  static const AIRichResponseContentItemsMetadata_ContentType DEFAULT =
      AIRichResponseContentItemsMetadata_ContentType._(
          0, _omitEnumNames ? '' : 'DEFAULT');
  static const AIRichResponseContentItemsMetadata_ContentType CAROUSEL =
      AIRichResponseContentItemsMetadata_ContentType._(
          1, _omitEnumNames ? '' : 'CAROUSEL');

  static const $core.List<AIRichResponseContentItemsMetadata_ContentType>
      values = <AIRichResponseContentItemsMetadata_ContentType>[
    DEFAULT,
    CAROUSEL,
  ];

  static final $core.List<AIRichResponseContentItemsMetadata_ContentType?>
      _byValue = $pb.ProtobufEnum.$_initByValueList(values, 1);
  static AIRichResponseContentItemsMetadata_ContentType? valueOf(
          $core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const AIRichResponseContentItemsMetadata_ContentType._(
      super.value, super.name);
}

const $core.bool _omitEnumNames =
    $core.bool.fromEnvironment('protobuf.omit_enum_names');
