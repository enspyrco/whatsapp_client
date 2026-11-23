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

import 'WAStatusAttributions.pbenum.dart';

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

export 'WAStatusAttributions.pbenum.dart';

class StatusAttribution_AiCreatedAttribution extends $pb.GeneratedMessage {
  factory StatusAttribution_AiCreatedAttribution({
    StatusAttribution_AiCreatedAttribution_Source? source,
  }) {
    final result = StatusAttribution_AiCreatedAttribution._();
    if (source != null) result.source = source;
    return result;
  }

  StatusAttribution_AiCreatedAttribution._();

  factory StatusAttribution_AiCreatedAttribution.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      StatusAttribution_AiCreatedAttribution()..mergeFromBuffer(data, registry);
  factory StatusAttribution_AiCreatedAttribution.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      StatusAttribution_AiCreatedAttribution()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'StatusAttribution.AiCreatedAttribution',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAStatusAttributions'),
      createEmptyInstance:
          StatusAttribution_AiCreatedAttribution.$_createMessage)
    ..aE<StatusAttribution_AiCreatedAttribution_Source>(
        1, _omitFieldNames ? '' : 'source',
        enumValues: StatusAttribution_AiCreatedAttribution_Source.values)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  StatusAttribution_AiCreatedAttribution clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  StatusAttribution_AiCreatedAttribution copyWith(
          void Function(StatusAttribution_AiCreatedAttribution) updates) =>
      super.copyWith((message) =>
              updates(message as StatusAttribution_AiCreatedAttribution))
          as StatusAttribution_AiCreatedAttribution;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use StatusAttribution_AiCreatedAttribution() / StatusAttribution_AiCreatedAttribution.new instead')
  static StatusAttribution_AiCreatedAttribution create() =>
      StatusAttribution_AiCreatedAttribution._();
  static $pb.GeneratedMessage $_createMessage() =>
      StatusAttribution_AiCreatedAttribution._();
  @$core.override
  StatusAttribution_AiCreatedAttribution createEmptyInstance() =>
      StatusAttribution_AiCreatedAttribution._();
  @$core.pragma('dart2js:noInline')
  static StatusAttribution_AiCreatedAttribution getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<
              StatusAttribution_AiCreatedAttribution>(
          StatusAttribution_AiCreatedAttribution.$_createMessage);
  static StatusAttribution_AiCreatedAttribution? _defaultInstance;

  @$pb.TagNumber(1)
  StatusAttribution_AiCreatedAttribution_Source get source => $_getN(0);
  @$pb.TagNumber(1)
  set source(StatusAttribution_AiCreatedAttribution_Source value) =>
      $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasSource() => $_has(0);
  @$pb.TagNumber(1)
  void clearSource() => $_clearField(1);
}

class StatusAttribution_RLAttribution extends $pb.GeneratedMessage {
  factory StatusAttribution_RLAttribution({
    StatusAttribution_RLAttribution_Source? source,
  }) {
    final result = StatusAttribution_RLAttribution._();
    if (source != null) result.source = source;
    return result;
  }

  StatusAttribution_RLAttribution._();

  factory StatusAttribution_RLAttribution.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      StatusAttribution_RLAttribution()..mergeFromBuffer(data, registry);
  factory StatusAttribution_RLAttribution.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      StatusAttribution_RLAttribution()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'StatusAttribution.RLAttribution',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAStatusAttributions'),
      createEmptyInstance: StatusAttribution_RLAttribution.$_createMessage)
    ..aE<StatusAttribution_RLAttribution_Source>(
        1, _omitFieldNames ? '' : 'source',
        enumValues: StatusAttribution_RLAttribution_Source.values)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  StatusAttribution_RLAttribution clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  StatusAttribution_RLAttribution copyWith(
          void Function(StatusAttribution_RLAttribution) updates) =>
      super.copyWith(
              (message) => updates(message as StatusAttribution_RLAttribution))
          as StatusAttribution_RLAttribution;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use StatusAttribution_RLAttribution() / StatusAttribution_RLAttribution.new instead')
  static StatusAttribution_RLAttribution create() =>
      StatusAttribution_RLAttribution._();
  static $pb.GeneratedMessage $_createMessage() =>
      StatusAttribution_RLAttribution._();
  @$core.override
  StatusAttribution_RLAttribution createEmptyInstance() =>
      StatusAttribution_RLAttribution._();
  @$core.pragma('dart2js:noInline')
  static StatusAttribution_RLAttribution getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<StatusAttribution_RLAttribution>(
          StatusAttribution_RLAttribution.$_createMessage);
  static StatusAttribution_RLAttribution? _defaultInstance;

  @$pb.TagNumber(1)
  StatusAttribution_RLAttribution_Source get source => $_getN(0);
  @$pb.TagNumber(1)
  set source(StatusAttribution_RLAttribution_Source value) =>
      $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasSource() => $_has(0);
  @$pb.TagNumber(1)
  void clearSource() => $_clearField(1);
}

class StatusAttribution_ExternalShare extends $pb.GeneratedMessage {
  factory StatusAttribution_ExternalShare({
    $core.String? actionURL,
    StatusAttribution_ExternalShare_Source? source,
    $core.int? duration,
    $core.String? actionFallbackURL,
  }) {
    final result = StatusAttribution_ExternalShare._();
    if (actionURL != null) result.actionURL = actionURL;
    if (source != null) result.source = source;
    if (duration != null) result.duration = duration;
    if (actionFallbackURL != null) result.actionFallbackURL = actionFallbackURL;
    return result;
  }

  StatusAttribution_ExternalShare._();

  factory StatusAttribution_ExternalShare.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      StatusAttribution_ExternalShare()..mergeFromBuffer(data, registry);
  factory StatusAttribution_ExternalShare.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      StatusAttribution_ExternalShare()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'StatusAttribution.ExternalShare',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAStatusAttributions'),
      createEmptyInstance: StatusAttribution_ExternalShare.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'actionURL', protoName: 'actionURL')
    ..aE<StatusAttribution_ExternalShare_Source>(
        2, _omitFieldNames ? '' : 'source',
        enumValues: StatusAttribution_ExternalShare_Source.values)
    ..aI(3, _omitFieldNames ? '' : 'duration')
    ..aOS(4, _omitFieldNames ? '' : 'actionFallbackURL',
        protoName: 'actionFallbackURL')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  StatusAttribution_ExternalShare clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  StatusAttribution_ExternalShare copyWith(
          void Function(StatusAttribution_ExternalShare) updates) =>
      super.copyWith(
              (message) => updates(message as StatusAttribution_ExternalShare))
          as StatusAttribution_ExternalShare;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use StatusAttribution_ExternalShare() / StatusAttribution_ExternalShare.new instead')
  static StatusAttribution_ExternalShare create() =>
      StatusAttribution_ExternalShare._();
  static $pb.GeneratedMessage $_createMessage() =>
      StatusAttribution_ExternalShare._();
  @$core.override
  StatusAttribution_ExternalShare createEmptyInstance() =>
      StatusAttribution_ExternalShare._();
  @$core.pragma('dart2js:noInline')
  static StatusAttribution_ExternalShare getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<StatusAttribution_ExternalShare>(
          StatusAttribution_ExternalShare.$_createMessage);
  static StatusAttribution_ExternalShare? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get actionURL => $_getSZ(0);
  @$pb.TagNumber(1)
  set actionURL($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasActionURL() => $_has(0);
  @$pb.TagNumber(1)
  void clearActionURL() => $_clearField(1);

  @$pb.TagNumber(2)
  StatusAttribution_ExternalShare_Source get source => $_getN(1);
  @$pb.TagNumber(2)
  set source(StatusAttribution_ExternalShare_Source value) =>
      $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasSource() => $_has(1);
  @$pb.TagNumber(2)
  void clearSource() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.int get duration => $_getIZ(2);
  @$pb.TagNumber(3)
  set duration($core.int value) => $_setSignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasDuration() => $_has(2);
  @$pb.TagNumber(3)
  void clearDuration() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get actionFallbackURL => $_getSZ(3);
  @$pb.TagNumber(4)
  set actionFallbackURL($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasActionFallbackURL() => $_has(3);
  @$pb.TagNumber(4)
  void clearActionFallbackURL() => $_clearField(4);
}

class StatusAttribution_StatusReshare_Metadata extends $pb.GeneratedMessage {
  factory StatusAttribution_StatusReshare_Metadata({
    $core.int? duration,
    $core.String? channelJID,
    $core.int? channelMessageID,
    $core.bool? hasMultipleReshares,
  }) {
    final result = StatusAttribution_StatusReshare_Metadata._();
    if (duration != null) result.duration = duration;
    if (channelJID != null) result.channelJID = channelJID;
    if (channelMessageID != null) result.channelMessageID = channelMessageID;
    if (hasMultipleReshares != null)
      result.hasMultipleReshares = hasMultipleReshares;
    return result;
  }

  StatusAttribution_StatusReshare_Metadata._();

  factory StatusAttribution_StatusReshare_Metadata.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      StatusAttribution_StatusReshare_Metadata()
        ..mergeFromBuffer(data, registry);
  factory StatusAttribution_StatusReshare_Metadata.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      StatusAttribution_StatusReshare_Metadata()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'StatusAttribution.StatusReshare.Metadata',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAStatusAttributions'),
      createEmptyInstance:
          StatusAttribution_StatusReshare_Metadata.$_createMessage)
    ..aI(1, _omitFieldNames ? '' : 'duration')
    ..aOS(2, _omitFieldNames ? '' : 'channelJID', protoName: 'channelJID')
    ..aI(3, _omitFieldNames ? '' : 'channelMessageID',
        protoName: 'channelMessageID')
    ..aOB(4, _omitFieldNames ? '' : 'hasMultipleReshares',
        protoName: 'hasMultipleReshares')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  StatusAttribution_StatusReshare_Metadata clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  StatusAttribution_StatusReshare_Metadata copyWith(
          void Function(StatusAttribution_StatusReshare_Metadata) updates) =>
      super.copyWith((message) =>
              updates(message as StatusAttribution_StatusReshare_Metadata))
          as StatusAttribution_StatusReshare_Metadata;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use StatusAttribution_StatusReshare_Metadata() / StatusAttribution_StatusReshare_Metadata.new instead')
  static StatusAttribution_StatusReshare_Metadata create() =>
      StatusAttribution_StatusReshare_Metadata._();
  static $pb.GeneratedMessage $_createMessage() =>
      StatusAttribution_StatusReshare_Metadata._();
  @$core.override
  StatusAttribution_StatusReshare_Metadata createEmptyInstance() =>
      StatusAttribution_StatusReshare_Metadata._();
  @$core.pragma('dart2js:noInline')
  static StatusAttribution_StatusReshare_Metadata getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<
              StatusAttribution_StatusReshare_Metadata>(
          StatusAttribution_StatusReshare_Metadata.$_createMessage);
  static StatusAttribution_StatusReshare_Metadata? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get duration => $_getIZ(0);
  @$pb.TagNumber(1)
  set duration($core.int value) => $_setSignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasDuration() => $_has(0);
  @$pb.TagNumber(1)
  void clearDuration() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get channelJID => $_getSZ(1);
  @$pb.TagNumber(2)
  set channelJID($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasChannelJID() => $_has(1);
  @$pb.TagNumber(2)
  void clearChannelJID() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.int get channelMessageID => $_getIZ(2);
  @$pb.TagNumber(3)
  set channelMessageID($core.int value) => $_setSignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasChannelMessageID() => $_has(2);
  @$pb.TagNumber(3)
  void clearChannelMessageID() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.bool get hasMultipleReshares => $_getBF(3);
  @$pb.TagNumber(4)
  set hasMultipleReshares($core.bool value) => $_setBool(3, value);
  @$pb.TagNumber(4)
  $core.bool hasHasMultipleReshares() => $_has(3);
  @$pb.TagNumber(4)
  void clearHasMultipleReshares() => $_clearField(4);
}

class StatusAttribution_StatusReshare extends $pb.GeneratedMessage {
  factory StatusAttribution_StatusReshare({
    StatusAttribution_StatusReshare_Source? source,
    StatusAttribution_StatusReshare_Metadata? metadata,
  }) {
    final result = StatusAttribution_StatusReshare._();
    if (source != null) result.source = source;
    if (metadata != null) result.metadata = metadata;
    return result;
  }

  StatusAttribution_StatusReshare._();

  factory StatusAttribution_StatusReshare.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      StatusAttribution_StatusReshare()..mergeFromBuffer(data, registry);
  factory StatusAttribution_StatusReshare.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      StatusAttribution_StatusReshare()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'StatusAttribution.StatusReshare',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAStatusAttributions'),
      createEmptyInstance: StatusAttribution_StatusReshare.$_createMessage)
    ..aE<StatusAttribution_StatusReshare_Source>(
        1, _omitFieldNames ? '' : 'source',
        enumValues: StatusAttribution_StatusReshare_Source.values)
    ..aOM<StatusAttribution_StatusReshare_Metadata>(
        2, _omitFieldNames ? '' : 'metadata',
        subBuilder: StatusAttribution_StatusReshare_Metadata.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  StatusAttribution_StatusReshare clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  StatusAttribution_StatusReshare copyWith(
          void Function(StatusAttribution_StatusReshare) updates) =>
      super.copyWith(
              (message) => updates(message as StatusAttribution_StatusReshare))
          as StatusAttribution_StatusReshare;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use StatusAttribution_StatusReshare() / StatusAttribution_StatusReshare.new instead')
  static StatusAttribution_StatusReshare create() =>
      StatusAttribution_StatusReshare._();
  static $pb.GeneratedMessage $_createMessage() =>
      StatusAttribution_StatusReshare._();
  @$core.override
  StatusAttribution_StatusReshare createEmptyInstance() =>
      StatusAttribution_StatusReshare._();
  @$core.pragma('dart2js:noInline')
  static StatusAttribution_StatusReshare getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<StatusAttribution_StatusReshare>(
          StatusAttribution_StatusReshare.$_createMessage);
  static StatusAttribution_StatusReshare? _defaultInstance;

  @$pb.TagNumber(1)
  StatusAttribution_StatusReshare_Source get source => $_getN(0);
  @$pb.TagNumber(1)
  set source(StatusAttribution_StatusReshare_Source value) =>
      $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasSource() => $_has(0);
  @$pb.TagNumber(1)
  void clearSource() => $_clearField(1);

  @$pb.TagNumber(2)
  StatusAttribution_StatusReshare_Metadata get metadata => $_getN(1);
  @$pb.TagNumber(2)
  set metadata(StatusAttribution_StatusReshare_Metadata value) =>
      $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasMetadata() => $_has(1);
  @$pb.TagNumber(2)
  void clearMetadata() => $_clearField(2);
  @$pb.TagNumber(2)
  StatusAttribution_StatusReshare_Metadata ensureMetadata() => $_ensure(1);
}

class StatusAttribution_GroupStatus extends $pb.GeneratedMessage {
  factory StatusAttribution_GroupStatus({
    $core.String? authorJID,
  }) {
    final result = StatusAttribution_GroupStatus._();
    if (authorJID != null) result.authorJID = authorJID;
    return result;
  }

  StatusAttribution_GroupStatus._();

  factory StatusAttribution_GroupStatus.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      StatusAttribution_GroupStatus()..mergeFromBuffer(data, registry);
  factory StatusAttribution_GroupStatus.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      StatusAttribution_GroupStatus()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'StatusAttribution.GroupStatus',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAStatusAttributions'),
      createEmptyInstance: StatusAttribution_GroupStatus.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'authorJID', protoName: 'authorJID')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  StatusAttribution_GroupStatus clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  StatusAttribution_GroupStatus copyWith(
          void Function(StatusAttribution_GroupStatus) updates) =>
      super.copyWith(
              (message) => updates(message as StatusAttribution_GroupStatus))
          as StatusAttribution_GroupStatus;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use StatusAttribution_GroupStatus() / StatusAttribution_GroupStatus.new instead')
  static StatusAttribution_GroupStatus create() =>
      StatusAttribution_GroupStatus._();
  static $pb.GeneratedMessage $_createMessage() =>
      StatusAttribution_GroupStatus._();
  @$core.override
  StatusAttribution_GroupStatus createEmptyInstance() =>
      StatusAttribution_GroupStatus._();
  @$core.pragma('dart2js:noInline')
  static StatusAttribution_GroupStatus getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<StatusAttribution_GroupStatus>(
          StatusAttribution_GroupStatus.$_createMessage);
  static StatusAttribution_GroupStatus? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get authorJID => $_getSZ(0);
  @$pb.TagNumber(1)
  set authorJID($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasAuthorJID() => $_has(0);
  @$pb.TagNumber(1)
  void clearAuthorJID() => $_clearField(1);
}

class StatusAttribution_Music extends $pb.GeneratedMessage {
  factory StatusAttribution_Music({
    $core.String? authorName,
    $core.String? songID,
    $core.String? title,
    $core.String? author,
    $core.String? artistAttribution,
    $core.bool? isExplicit,
  }) {
    final result = StatusAttribution_Music._();
    if (authorName != null) result.authorName = authorName;
    if (songID != null) result.songID = songID;
    if (title != null) result.title = title;
    if (author != null) result.author = author;
    if (artistAttribution != null) result.artistAttribution = artistAttribution;
    if (isExplicit != null) result.isExplicit = isExplicit;
    return result;
  }

  StatusAttribution_Music._();

  factory StatusAttribution_Music.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      StatusAttribution_Music()..mergeFromBuffer(data, registry);
  factory StatusAttribution_Music.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      StatusAttribution_Music()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'StatusAttribution.Music',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAStatusAttributions'),
      createEmptyInstance: StatusAttribution_Music.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'authorName', protoName: 'authorName')
    ..aOS(2, _omitFieldNames ? '' : 'songID', protoName: 'songID')
    ..aOS(3, _omitFieldNames ? '' : 'title')
    ..aOS(4, _omitFieldNames ? '' : 'author')
    ..aOS(5, _omitFieldNames ? '' : 'artistAttribution',
        protoName: 'artistAttribution')
    ..aOB(6, _omitFieldNames ? '' : 'isExplicit', protoName: 'isExplicit')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  StatusAttribution_Music clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  StatusAttribution_Music copyWith(
          void Function(StatusAttribution_Music) updates) =>
      super.copyWith((message) => updates(message as StatusAttribution_Music))
          as StatusAttribution_Music;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use StatusAttribution_Music() / StatusAttribution_Music.new instead')
  static StatusAttribution_Music create() => StatusAttribution_Music._();
  static $pb.GeneratedMessage $_createMessage() => StatusAttribution_Music._();
  @$core.override
  StatusAttribution_Music createEmptyInstance() => StatusAttribution_Music._();
  @$core.pragma('dart2js:noInline')
  static StatusAttribution_Music getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<StatusAttribution_Music>(
          StatusAttribution_Music.$_createMessage);
  static StatusAttribution_Music? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get authorName => $_getSZ(0);
  @$pb.TagNumber(1)
  set authorName($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasAuthorName() => $_has(0);
  @$pb.TagNumber(1)
  void clearAuthorName() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get songID => $_getSZ(1);
  @$pb.TagNumber(2)
  set songID($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasSongID() => $_has(1);
  @$pb.TagNumber(2)
  void clearSongID() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get title => $_getSZ(2);
  @$pb.TagNumber(3)
  set title($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasTitle() => $_has(2);
  @$pb.TagNumber(3)
  void clearTitle() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get author => $_getSZ(3);
  @$pb.TagNumber(4)
  set author($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasAuthor() => $_has(3);
  @$pb.TagNumber(4)
  void clearAuthor() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get artistAttribution => $_getSZ(4);
  @$pb.TagNumber(5)
  set artistAttribution($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasArtistAttribution() => $_has(4);
  @$pb.TagNumber(5)
  void clearArtistAttribution() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.bool get isExplicit => $_getBF(5);
  @$pb.TagNumber(6)
  set isExplicit($core.bool value) => $_setBool(5, value);
  @$pb.TagNumber(6)
  $core.bool hasIsExplicit() => $_has(5);
  @$pb.TagNumber(6)
  void clearIsExplicit() => $_clearField(6);
}

enum StatusAttribution_AttributionData {
  statusReshare,
  externalShare,
  music,
  groupStatus,
  rlAttribution,
  aiCreatedAttribution,
  notSet
}

class StatusAttribution extends $pb.GeneratedMessage {
  factory StatusAttribution({
    StatusAttribution_Type? type,
    $core.String? actionURL,
    StatusAttribution_StatusReshare? statusReshare,
    StatusAttribution_ExternalShare? externalShare,
    StatusAttribution_Music? music,
    StatusAttribution_GroupStatus? groupStatus,
    StatusAttribution_RLAttribution? rlAttribution,
    StatusAttribution_AiCreatedAttribution? aiCreatedAttribution,
  }) {
    final result = StatusAttribution._();
    if (type != null) result.type = type;
    if (actionURL != null) result.actionURL = actionURL;
    if (statusReshare != null) result.statusReshare = statusReshare;
    if (externalShare != null) result.externalShare = externalShare;
    if (music != null) result.music = music;
    if (groupStatus != null) result.groupStatus = groupStatus;
    if (rlAttribution != null) result.rlAttribution = rlAttribution;
    if (aiCreatedAttribution != null)
      result.aiCreatedAttribution = aiCreatedAttribution;
    return result;
  }

  StatusAttribution._();

  factory StatusAttribution.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      StatusAttribution()..mergeFromBuffer(data, registry);
  factory StatusAttribution.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      StatusAttribution()..mergeFromJson(json, registry);

  static const $core.Map<$core.int, StatusAttribution_AttributionData>
      _StatusAttribution_AttributionDataByTag = {
    3: StatusAttribution_AttributionData.statusReshare,
    4: StatusAttribution_AttributionData.externalShare,
    5: StatusAttribution_AttributionData.music,
    6: StatusAttribution_AttributionData.groupStatus,
    7: StatusAttribution_AttributionData.rlAttribution,
    8: StatusAttribution_AttributionData.aiCreatedAttribution,
    0: StatusAttribution_AttributionData.notSet
  };
  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'StatusAttribution',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAStatusAttributions'),
      createEmptyInstance: StatusAttribution.$_createMessage)
    ..oo(0, [3, 4, 5, 6, 7, 8])
    ..aE<StatusAttribution_Type>(1, _omitFieldNames ? '' : 'type',
        enumValues: StatusAttribution_Type.values)
    ..aOS(2, _omitFieldNames ? '' : 'actionURL', protoName: 'actionURL')
    ..aOM<StatusAttribution_StatusReshare>(
        3, _omitFieldNames ? '' : 'statusReshare',
        protoName: 'statusReshare',
        subBuilder: StatusAttribution_StatusReshare.$_createMessage)
    ..aOM<StatusAttribution_ExternalShare>(
        4, _omitFieldNames ? '' : 'externalShare',
        protoName: 'externalShare',
        subBuilder: StatusAttribution_ExternalShare.$_createMessage)
    ..aOM<StatusAttribution_Music>(5, _omitFieldNames ? '' : 'music',
        subBuilder: StatusAttribution_Music.$_createMessage)
    ..aOM<StatusAttribution_GroupStatus>(
        6, _omitFieldNames ? '' : 'groupStatus',
        protoName: 'groupStatus',
        subBuilder: StatusAttribution_GroupStatus.$_createMessage)
    ..aOM<StatusAttribution_RLAttribution>(
        7, _omitFieldNames ? '' : 'rlAttribution',
        protoName: 'rlAttribution',
        subBuilder: StatusAttribution_RLAttribution.$_createMessage)
    ..aOM<StatusAttribution_AiCreatedAttribution>(
        8, _omitFieldNames ? '' : 'aiCreatedAttribution',
        protoName: 'aiCreatedAttribution',
        subBuilder: StatusAttribution_AiCreatedAttribution.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  StatusAttribution clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  StatusAttribution copyWith(void Function(StatusAttribution) updates) =>
      super.copyWith((message) => updates(message as StatusAttribution))
          as StatusAttribution;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use StatusAttribution() / StatusAttribution.new instead')
  static StatusAttribution create() => StatusAttribution._();
  static $pb.GeneratedMessage $_createMessage() => StatusAttribution._();
  @$core.override
  StatusAttribution createEmptyInstance() => StatusAttribution._();
  @$core.pragma('dart2js:noInline')
  static StatusAttribution getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<StatusAttribution>(
          StatusAttribution.$_createMessage);
  static StatusAttribution? _defaultInstance;

  @$pb.TagNumber(3)
  @$pb.TagNumber(4)
  @$pb.TagNumber(5)
  @$pb.TagNumber(6)
  @$pb.TagNumber(7)
  @$pb.TagNumber(8)
  StatusAttribution_AttributionData whichAttributionData() =>
      _StatusAttribution_AttributionDataByTag[$_whichOneof(0)]!;
  @$pb.TagNumber(3)
  @$pb.TagNumber(4)
  @$pb.TagNumber(5)
  @$pb.TagNumber(6)
  @$pb.TagNumber(7)
  @$pb.TagNumber(8)
  void clearAttributionData() => $_clearField($_whichOneof(0));

  @$pb.TagNumber(1)
  StatusAttribution_Type get type => $_getN(0);
  @$pb.TagNumber(1)
  set type(StatusAttribution_Type value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasType() => $_has(0);
  @$pb.TagNumber(1)
  void clearType() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get actionURL => $_getSZ(1);
  @$pb.TagNumber(2)
  set actionURL($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasActionURL() => $_has(1);
  @$pb.TagNumber(2)
  void clearActionURL() => $_clearField(2);

  @$pb.TagNumber(3)
  StatusAttribution_StatusReshare get statusReshare => $_getN(2);
  @$pb.TagNumber(3)
  set statusReshare(StatusAttribution_StatusReshare value) =>
      $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasStatusReshare() => $_has(2);
  @$pb.TagNumber(3)
  void clearStatusReshare() => $_clearField(3);
  @$pb.TagNumber(3)
  StatusAttribution_StatusReshare ensureStatusReshare() => $_ensure(2);

  @$pb.TagNumber(4)
  StatusAttribution_ExternalShare get externalShare => $_getN(3);
  @$pb.TagNumber(4)
  set externalShare(StatusAttribution_ExternalShare value) =>
      $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasExternalShare() => $_has(3);
  @$pb.TagNumber(4)
  void clearExternalShare() => $_clearField(4);
  @$pb.TagNumber(4)
  StatusAttribution_ExternalShare ensureExternalShare() => $_ensure(3);

  @$pb.TagNumber(5)
  StatusAttribution_Music get music => $_getN(4);
  @$pb.TagNumber(5)
  set music(StatusAttribution_Music value) => $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasMusic() => $_has(4);
  @$pb.TagNumber(5)
  void clearMusic() => $_clearField(5);
  @$pb.TagNumber(5)
  StatusAttribution_Music ensureMusic() => $_ensure(4);

  @$pb.TagNumber(6)
  StatusAttribution_GroupStatus get groupStatus => $_getN(5);
  @$pb.TagNumber(6)
  set groupStatus(StatusAttribution_GroupStatus value) => $_setField(6, value);
  @$pb.TagNumber(6)
  $core.bool hasGroupStatus() => $_has(5);
  @$pb.TagNumber(6)
  void clearGroupStatus() => $_clearField(6);
  @$pb.TagNumber(6)
  StatusAttribution_GroupStatus ensureGroupStatus() => $_ensure(5);

  @$pb.TagNumber(7)
  StatusAttribution_RLAttribution get rlAttribution => $_getN(6);
  @$pb.TagNumber(7)
  set rlAttribution(StatusAttribution_RLAttribution value) =>
      $_setField(7, value);
  @$pb.TagNumber(7)
  $core.bool hasRlAttribution() => $_has(6);
  @$pb.TagNumber(7)
  void clearRlAttribution() => $_clearField(7);
  @$pb.TagNumber(7)
  StatusAttribution_RLAttribution ensureRlAttribution() => $_ensure(6);

  @$pb.TagNumber(8)
  StatusAttribution_AiCreatedAttribution get aiCreatedAttribution => $_getN(7);
  @$pb.TagNumber(8)
  set aiCreatedAttribution(StatusAttribution_AiCreatedAttribution value) =>
      $_setField(8, value);
  @$pb.TagNumber(8)
  $core.bool hasAiCreatedAttribution() => $_has(7);
  @$pb.TagNumber(8)
  void clearAiCreatedAttribution() => $_clearField(8);
  @$pb.TagNumber(8)
  StatusAttribution_AiCreatedAttribution ensureAiCreatedAttribution() =>
      $_ensure(7);
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
