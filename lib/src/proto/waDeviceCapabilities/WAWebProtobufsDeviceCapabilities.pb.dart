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

import 'package:fixnum/fixnum.dart' as $fixnum;
import 'package:protobuf/protobuf.dart' as $pb;

import 'WAWebProtobufsDeviceCapabilities.pbenum.dart';

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

export 'WAWebProtobufsDeviceCapabilities.pbenum.dart';

class DeviceCapabilities_ReverseHistorySync extends $pb.GeneratedMessage {
  factory DeviceCapabilities_ReverseHistorySync({
    $core.Iterable<DeviceCapabilities_ReverseHistorySync_Product>?
        enabledProducts,
  }) {
    final result = DeviceCapabilities_ReverseHistorySync._();
    if (enabledProducts != null) result.enabledProducts.addAll(enabledProducts);
    return result;
  }

  DeviceCapabilities_ReverseHistorySync._();

  factory DeviceCapabilities_ReverseHistorySync.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeviceCapabilities_ReverseHistorySync()..mergeFromBuffer(data, registry);
  factory DeviceCapabilities_ReverseHistorySync.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeviceCapabilities_ReverseHistorySync()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DeviceCapabilities.ReverseHistorySync',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufsDeviceCapabilities'),
      createEmptyInstance:
          DeviceCapabilities_ReverseHistorySync.$_createMessage)
    ..pPE<DeviceCapabilities_ReverseHistorySync_Product>(
        1, _omitFieldNames ? '' : 'enabledProducts',
        protoName: 'enabledProducts',
        enumValues: DeviceCapabilities_ReverseHistorySync_Product.values)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeviceCapabilities_ReverseHistorySync clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeviceCapabilities_ReverseHistorySync copyWith(
          void Function(DeviceCapabilities_ReverseHistorySync) updates) =>
      super.copyWith((message) =>
              updates(message as DeviceCapabilities_ReverseHistorySync))
          as DeviceCapabilities_ReverseHistorySync;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use DeviceCapabilities_ReverseHistorySync() / DeviceCapabilities_ReverseHistorySync.new instead')
  static DeviceCapabilities_ReverseHistorySync create() =>
      DeviceCapabilities_ReverseHistorySync._();
  static $pb.GeneratedMessage $_createMessage() =>
      DeviceCapabilities_ReverseHistorySync._();
  @$core.override
  DeviceCapabilities_ReverseHistorySync createEmptyInstance() =>
      DeviceCapabilities_ReverseHistorySync._();
  @$core.pragma('dart2js:noInline')
  static DeviceCapabilities_ReverseHistorySync getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<
              DeviceCapabilities_ReverseHistorySync>(
          DeviceCapabilities_ReverseHistorySync.$_createMessage);
  static DeviceCapabilities_ReverseHistorySync? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<DeviceCapabilities_ReverseHistorySync_Product>
      get enabledProducts => $_getList(0);
}

class DeviceCapabilities_AiThread extends $pb.GeneratedMessage {
  factory DeviceCapabilities_AiThread({
    DeviceCapabilities_AiThread_SupportLevel? supportLevel,
  }) {
    final result = DeviceCapabilities_AiThread._();
    if (supportLevel != null) result.supportLevel = supportLevel;
    return result;
  }

  DeviceCapabilities_AiThread._();

  factory DeviceCapabilities_AiThread.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeviceCapabilities_AiThread()..mergeFromBuffer(data, registry);
  factory DeviceCapabilities_AiThread.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeviceCapabilities_AiThread()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DeviceCapabilities.AiThread',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufsDeviceCapabilities'),
      createEmptyInstance: DeviceCapabilities_AiThread.$_createMessage)
    ..aE<DeviceCapabilities_AiThread_SupportLevel>(
        1, _omitFieldNames ? '' : 'supportLevel',
        protoName: 'supportLevel',
        enumValues: DeviceCapabilities_AiThread_SupportLevel.values)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeviceCapabilities_AiThread clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeviceCapabilities_AiThread copyWith(
          void Function(DeviceCapabilities_AiThread) updates) =>
      super.copyWith(
              (message) => updates(message as DeviceCapabilities_AiThread))
          as DeviceCapabilities_AiThread;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use DeviceCapabilities_AiThread() / DeviceCapabilities_AiThread.new instead')
  static DeviceCapabilities_AiThread create() =>
      DeviceCapabilities_AiThread._();
  static $pb.GeneratedMessage $_createMessage() =>
      DeviceCapabilities_AiThread._();
  @$core.override
  DeviceCapabilities_AiThread createEmptyInstance() =>
      DeviceCapabilities_AiThread._();
  @$core.pragma('dart2js:noInline')
  static DeviceCapabilities_AiThread getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<DeviceCapabilities_AiThread>(
          DeviceCapabilities_AiThread.$_createMessage);
  static DeviceCapabilities_AiThread? _defaultInstance;

  @$pb.TagNumber(1)
  DeviceCapabilities_AiThread_SupportLevel get supportLevel => $_getN(0);
  @$pb.TagNumber(1)
  set supportLevel(DeviceCapabilities_AiThread_SupportLevel value) =>
      $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasSupportLevel() => $_has(0);
  @$pb.TagNumber(1)
  void clearSupportLevel() => $_clearField(1);
}

class DeviceCapabilities_DraftSync extends $pb.GeneratedMessage {
  factory DeviceCapabilities_DraftSync({
    $core.int? version,
  }) {
    final result = DeviceCapabilities_DraftSync._();
    if (version != null) result.version = version;
    return result;
  }

  DeviceCapabilities_DraftSync._();

  factory DeviceCapabilities_DraftSync.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeviceCapabilities_DraftSync()..mergeFromBuffer(data, registry);
  factory DeviceCapabilities_DraftSync.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeviceCapabilities_DraftSync()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DeviceCapabilities.DraftSync',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufsDeviceCapabilities'),
      createEmptyInstance: DeviceCapabilities_DraftSync.$_createMessage)
    ..aI(1, _omitFieldNames ? '' : 'version', fieldType: $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeviceCapabilities_DraftSync clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeviceCapabilities_DraftSync copyWith(
          void Function(DeviceCapabilities_DraftSync) updates) =>
      super.copyWith(
              (message) => updates(message as DeviceCapabilities_DraftSync))
          as DeviceCapabilities_DraftSync;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use DeviceCapabilities_DraftSync() / DeviceCapabilities_DraftSync.new instead')
  static DeviceCapabilities_DraftSync create() =>
      DeviceCapabilities_DraftSync._();
  static $pb.GeneratedMessage $_createMessage() =>
      DeviceCapabilities_DraftSync._();
  @$core.override
  DeviceCapabilities_DraftSync createEmptyInstance() =>
      DeviceCapabilities_DraftSync._();
  @$core.pragma('dart2js:noInline')
  static DeviceCapabilities_DraftSync getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<DeviceCapabilities_DraftSync>(
          DeviceCapabilities_DraftSync.$_createMessage);
  static DeviceCapabilities_DraftSync? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get version => $_getIZ(0);
  @$pb.TagNumber(1)
  set version($core.int value) => $_setUnsignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasVersion() => $_has(0);
  @$pb.TagNumber(1)
  void clearVersion() => $_clearField(1);
}

class DeviceCapabilities_AiMuseJarvisGzip extends $pb.GeneratedMessage {
  factory DeviceCapabilities_AiMuseJarvisGzip({
    $core.int? supportVersion,
  }) {
    final result = DeviceCapabilities_AiMuseJarvisGzip._();
    if (supportVersion != null) result.supportVersion = supportVersion;
    return result;
  }

  DeviceCapabilities_AiMuseJarvisGzip._();

  factory DeviceCapabilities_AiMuseJarvisGzip.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeviceCapabilities_AiMuseJarvisGzip()..mergeFromBuffer(data, registry);
  factory DeviceCapabilities_AiMuseJarvisGzip.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeviceCapabilities_AiMuseJarvisGzip()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DeviceCapabilities.AiMuseJarvisGzip',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufsDeviceCapabilities'),
      createEmptyInstance: DeviceCapabilities_AiMuseJarvisGzip.$_createMessage)
    ..aI(1, _omitFieldNames ? '' : 'supportVersion',
        protoName: 'supportVersion', fieldType: $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeviceCapabilities_AiMuseJarvisGzip clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeviceCapabilities_AiMuseJarvisGzip copyWith(
          void Function(DeviceCapabilities_AiMuseJarvisGzip) updates) =>
      super.copyWith((message) =>
              updates(message as DeviceCapabilities_AiMuseJarvisGzip))
          as DeviceCapabilities_AiMuseJarvisGzip;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use DeviceCapabilities_AiMuseJarvisGzip() / DeviceCapabilities_AiMuseJarvisGzip.new instead')
  static DeviceCapabilities_AiMuseJarvisGzip create() =>
      DeviceCapabilities_AiMuseJarvisGzip._();
  static $pb.GeneratedMessage $_createMessage() =>
      DeviceCapabilities_AiMuseJarvisGzip._();
  @$core.override
  DeviceCapabilities_AiMuseJarvisGzip createEmptyInstance() =>
      DeviceCapabilities_AiMuseJarvisGzip._();
  @$core.pragma('dart2js:noInline')
  static DeviceCapabilities_AiMuseJarvisGzip getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<
              DeviceCapabilities_AiMuseJarvisGzip>(
          DeviceCapabilities_AiMuseJarvisGzip.$_createMessage);
  static DeviceCapabilities_AiMuseJarvisGzip? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get supportVersion => $_getIZ(0);
  @$pb.TagNumber(1)
  set supportVersion($core.int value) => $_setUnsignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSupportVersion() => $_has(0);
  @$pb.TagNumber(1)
  void clearSupportVersion() => $_clearField(1);
}

class DeviceCapabilities_RecentConversationsOnDemand
    extends $pb.GeneratedMessage {
  factory DeviceCapabilities_RecentConversationsOnDemand({
    $core.bool? supported,
  }) {
    final result = DeviceCapabilities_RecentConversationsOnDemand._();
    if (supported != null) result.supported = supported;
    return result;
  }

  DeviceCapabilities_RecentConversationsOnDemand._();

  factory DeviceCapabilities_RecentConversationsOnDemand.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeviceCapabilities_RecentConversationsOnDemand()
        ..mergeFromBuffer(data, registry);
  factory DeviceCapabilities_RecentConversationsOnDemand.fromJson(
          $core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeviceCapabilities_RecentConversationsOnDemand()
        ..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DeviceCapabilities.RecentConversationsOnDemand',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufsDeviceCapabilities'),
      createEmptyInstance:
          DeviceCapabilities_RecentConversationsOnDemand.$_createMessage)
    ..aOB(1, _omitFieldNames ? '' : 'supported')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeviceCapabilities_RecentConversationsOnDemand clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeviceCapabilities_RecentConversationsOnDemand copyWith(
          void Function(DeviceCapabilities_RecentConversationsOnDemand)
              updates) =>
      super.copyWith((message) => updates(
              message as DeviceCapabilities_RecentConversationsOnDemand))
          as DeviceCapabilities_RecentConversationsOnDemand;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use DeviceCapabilities_RecentConversationsOnDemand() / DeviceCapabilities_RecentConversationsOnDemand.new instead')
  static DeviceCapabilities_RecentConversationsOnDemand create() =>
      DeviceCapabilities_RecentConversationsOnDemand._();
  static $pb.GeneratedMessage $_createMessage() =>
      DeviceCapabilities_RecentConversationsOnDemand._();
  @$core.override
  DeviceCapabilities_RecentConversationsOnDemand createEmptyInstance() =>
      DeviceCapabilities_RecentConversationsOnDemand._();
  @$core.pragma('dart2js:noInline')
  static DeviceCapabilities_RecentConversationsOnDemand getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<
              DeviceCapabilities_RecentConversationsOnDemand>(
          DeviceCapabilities_RecentConversationsOnDemand.$_createMessage);
  static DeviceCapabilities_RecentConversationsOnDemand? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get supported => $_getBF(0);
  @$pb.TagNumber(1)
  set supported($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSupported() => $_has(0);
  @$pb.TagNumber(1)
  void clearSupported() => $_clearField(1);
}

class DeviceCapabilities_PhoneNumberSharing extends $pb.GeneratedMessage {
  factory DeviceCapabilities_PhoneNumberSharing({
    $core.bool? phoneSharingSupported,
  }) {
    final result = DeviceCapabilities_PhoneNumberSharing._();
    if (phoneSharingSupported != null)
      result.phoneSharingSupported = phoneSharingSupported;
    return result;
  }

  DeviceCapabilities_PhoneNumberSharing._();

  factory DeviceCapabilities_PhoneNumberSharing.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeviceCapabilities_PhoneNumberSharing()..mergeFromBuffer(data, registry);
  factory DeviceCapabilities_PhoneNumberSharing.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeviceCapabilities_PhoneNumberSharing()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DeviceCapabilities.PhoneNumberSharing',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufsDeviceCapabilities'),
      createEmptyInstance:
          DeviceCapabilities_PhoneNumberSharing.$_createMessage)
    ..aOB(1, _omitFieldNames ? '' : 'phoneSharingSupported',
        protoName: 'phoneSharingSupported')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeviceCapabilities_PhoneNumberSharing clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeviceCapabilities_PhoneNumberSharing copyWith(
          void Function(DeviceCapabilities_PhoneNumberSharing) updates) =>
      super.copyWith((message) =>
              updates(message as DeviceCapabilities_PhoneNumberSharing))
          as DeviceCapabilities_PhoneNumberSharing;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use DeviceCapabilities_PhoneNumberSharing() / DeviceCapabilities_PhoneNumberSharing.new instead')
  static DeviceCapabilities_PhoneNumberSharing create() =>
      DeviceCapabilities_PhoneNumberSharing._();
  static $pb.GeneratedMessage $_createMessage() =>
      DeviceCapabilities_PhoneNumberSharing._();
  @$core.override
  DeviceCapabilities_PhoneNumberSharing createEmptyInstance() =>
      DeviceCapabilities_PhoneNumberSharing._();
  @$core.pragma('dart2js:noInline')
  static DeviceCapabilities_PhoneNumberSharing getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<
              DeviceCapabilities_PhoneNumberSharing>(
          DeviceCapabilities_PhoneNumberSharing.$_createMessage);
  static DeviceCapabilities_PhoneNumberSharing? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get phoneSharingSupported => $_getBF(0);
  @$pb.TagNumber(1)
  set phoneSharingSupported($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasPhoneSharingSupported() => $_has(0);
  @$pb.TagNumber(1)
  void clearPhoneSharingSupported() => $_clearField(1);
}

class DeviceCapabilities_BizAiWebOnboarding extends $pb.GeneratedMessage {
  factory DeviceCapabilities_BizAiWebOnboarding({
    $core.int? version,
  }) {
    final result = DeviceCapabilities_BizAiWebOnboarding._();
    if (version != null) result.version = version;
    return result;
  }

  DeviceCapabilities_BizAiWebOnboarding._();

  factory DeviceCapabilities_BizAiWebOnboarding.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeviceCapabilities_BizAiWebOnboarding()..mergeFromBuffer(data, registry);
  factory DeviceCapabilities_BizAiWebOnboarding.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeviceCapabilities_BizAiWebOnboarding()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DeviceCapabilities.BizAiWebOnboarding',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufsDeviceCapabilities'),
      createEmptyInstance:
          DeviceCapabilities_BizAiWebOnboarding.$_createMessage)
    ..aI(1, _omitFieldNames ? '' : 'version', fieldType: $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeviceCapabilities_BizAiWebOnboarding clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeviceCapabilities_BizAiWebOnboarding copyWith(
          void Function(DeviceCapabilities_BizAiWebOnboarding) updates) =>
      super.copyWith((message) =>
              updates(message as DeviceCapabilities_BizAiWebOnboarding))
          as DeviceCapabilities_BizAiWebOnboarding;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use DeviceCapabilities_BizAiWebOnboarding() / DeviceCapabilities_BizAiWebOnboarding.new instead')
  static DeviceCapabilities_BizAiWebOnboarding create() =>
      DeviceCapabilities_BizAiWebOnboarding._();
  static $pb.GeneratedMessage $_createMessage() =>
      DeviceCapabilities_BizAiWebOnboarding._();
  @$core.override
  DeviceCapabilities_BizAiWebOnboarding createEmptyInstance() =>
      DeviceCapabilities_BizAiWebOnboarding._();
  @$core.pragma('dart2js:noInline')
  static DeviceCapabilities_BizAiWebOnboarding getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<
              DeviceCapabilities_BizAiWebOnboarding>(
          DeviceCapabilities_BizAiWebOnboarding.$_createMessage);
  static DeviceCapabilities_BizAiWebOnboarding? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get version => $_getIZ(0);
  @$pb.TagNumber(1)
  set version($core.int value) => $_setUnsignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasVersion() => $_has(0);
  @$pb.TagNumber(1)
  void clearVersion() => $_clearField(1);
}

class DeviceCapabilities_HostWriteMutationSupport extends $pb.GeneratedMessage {
  factory DeviceCapabilities_HostWriteMutationSupport({
    $core.Iterable<$core.String>? mutationNames,
  }) {
    final result = DeviceCapabilities_HostWriteMutationSupport._();
    if (mutationNames != null) result.mutationNames.addAll(mutationNames);
    return result;
  }

  DeviceCapabilities_HostWriteMutationSupport._();

  factory DeviceCapabilities_HostWriteMutationSupport.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeviceCapabilities_HostWriteMutationSupport()
        ..mergeFromBuffer(data, registry);
  factory DeviceCapabilities_HostWriteMutationSupport.fromJson(
          $core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeviceCapabilities_HostWriteMutationSupport()
        ..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DeviceCapabilities.HostWriteMutationSupport',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufsDeviceCapabilities'),
      createEmptyInstance:
          DeviceCapabilities_HostWriteMutationSupport.$_createMessage)
    ..pPS(1, _omitFieldNames ? '' : 'mutationNames', protoName: 'mutationNames')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeviceCapabilities_HostWriteMutationSupport clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeviceCapabilities_HostWriteMutationSupport copyWith(
          void Function(DeviceCapabilities_HostWriteMutationSupport) updates) =>
      super.copyWith((message) =>
              updates(message as DeviceCapabilities_HostWriteMutationSupport))
          as DeviceCapabilities_HostWriteMutationSupport;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use DeviceCapabilities_HostWriteMutationSupport() / DeviceCapabilities_HostWriteMutationSupport.new instead')
  static DeviceCapabilities_HostWriteMutationSupport create() =>
      DeviceCapabilities_HostWriteMutationSupport._();
  static $pb.GeneratedMessage $_createMessage() =>
      DeviceCapabilities_HostWriteMutationSupport._();
  @$core.override
  DeviceCapabilities_HostWriteMutationSupport createEmptyInstance() =>
      DeviceCapabilities_HostWriteMutationSupport._();
  @$core.pragma('dart2js:noInline')
  static DeviceCapabilities_HostWriteMutationSupport getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<
              DeviceCapabilities_HostWriteMutationSupport>(
          DeviceCapabilities_HostWriteMutationSupport.$_createMessage);
  static DeviceCapabilities_HostWriteMutationSupport? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<$core.String> get mutationNames => $_getList(0);
}

class DeviceCapabilities_NewsletterChatsMigration extends $pb.GeneratedMessage {
  factory DeviceCapabilities_NewsletterChatsMigration({
    $core.bool? effectiveMigrated,
    $fixnum.Int64? countdownEndsAt,
    $core.bool? rolledBack,
    $core.bool? channelsFolder,
  }) {
    final result = DeviceCapabilities_NewsletterChatsMigration._();
    if (effectiveMigrated != null) result.effectiveMigrated = effectiveMigrated;
    if (countdownEndsAt != null) result.countdownEndsAt = countdownEndsAt;
    if (rolledBack != null) result.rolledBack = rolledBack;
    if (channelsFolder != null) result.channelsFolder = channelsFolder;
    return result;
  }

  DeviceCapabilities_NewsletterChatsMigration._();

  factory DeviceCapabilities_NewsletterChatsMigration.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeviceCapabilities_NewsletterChatsMigration()
        ..mergeFromBuffer(data, registry);
  factory DeviceCapabilities_NewsletterChatsMigration.fromJson(
          $core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeviceCapabilities_NewsletterChatsMigration()
        ..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DeviceCapabilities.NewsletterChatsMigration',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufsDeviceCapabilities'),
      createEmptyInstance:
          DeviceCapabilities_NewsletterChatsMigration.$_createMessage)
    ..aOB(1, _omitFieldNames ? '' : 'effectiveMigrated',
        protoName: 'effectiveMigrated')
    ..aInt64(2, _omitFieldNames ? '' : 'countdownEndsAt',
        protoName: 'countdownEndsAt')
    ..aOB(3, _omitFieldNames ? '' : 'rolledBack', protoName: 'rolledBack')
    ..aOB(4, _omitFieldNames ? '' : 'channelsFolder',
        protoName: 'channelsFolder')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeviceCapabilities_NewsletterChatsMigration clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeviceCapabilities_NewsletterChatsMigration copyWith(
          void Function(DeviceCapabilities_NewsletterChatsMigration) updates) =>
      super.copyWith((message) =>
              updates(message as DeviceCapabilities_NewsletterChatsMigration))
          as DeviceCapabilities_NewsletterChatsMigration;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use DeviceCapabilities_NewsletterChatsMigration() / DeviceCapabilities_NewsletterChatsMigration.new instead')
  static DeviceCapabilities_NewsletterChatsMigration create() =>
      DeviceCapabilities_NewsletterChatsMigration._();
  static $pb.GeneratedMessage $_createMessage() =>
      DeviceCapabilities_NewsletterChatsMigration._();
  @$core.override
  DeviceCapabilities_NewsletterChatsMigration createEmptyInstance() =>
      DeviceCapabilities_NewsletterChatsMigration._();
  @$core.pragma('dart2js:noInline')
  static DeviceCapabilities_NewsletterChatsMigration getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<
              DeviceCapabilities_NewsletterChatsMigration>(
          DeviceCapabilities_NewsletterChatsMigration.$_createMessage);
  static DeviceCapabilities_NewsletterChatsMigration? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get effectiveMigrated => $_getBF(0);
  @$pb.TagNumber(1)
  set effectiveMigrated($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasEffectiveMigrated() => $_has(0);
  @$pb.TagNumber(1)
  void clearEffectiveMigrated() => $_clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get countdownEndsAt => $_getI64(1);
  @$pb.TagNumber(2)
  set countdownEndsAt($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasCountdownEndsAt() => $_has(1);
  @$pb.TagNumber(2)
  void clearCountdownEndsAt() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.bool get rolledBack => $_getBF(2);
  @$pb.TagNumber(3)
  set rolledBack($core.bool value) => $_setBool(2, value);
  @$pb.TagNumber(3)
  $core.bool hasRolledBack() => $_has(2);
  @$pb.TagNumber(3)
  void clearRolledBack() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.bool get channelsFolder => $_getBF(3);
  @$pb.TagNumber(4)
  set channelsFolder($core.bool value) => $_setBool(3, value);
  @$pb.TagNumber(4)
  $core.bool hasChannelsFolder() => $_has(3);
  @$pb.TagNumber(4)
  void clearChannelsFolder() => $_clearField(4);
}

class DeviceCapabilities_ContactRefresh extends $pb.GeneratedMessage {
  factory DeviceCapabilities_ContactRefresh({
    $core.bool? refreshSupported,
  }) {
    final result = DeviceCapabilities_ContactRefresh._();
    if (refreshSupported != null) result.refreshSupported = refreshSupported;
    return result;
  }

  DeviceCapabilities_ContactRefresh._();

  factory DeviceCapabilities_ContactRefresh.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeviceCapabilities_ContactRefresh()..mergeFromBuffer(data, registry);
  factory DeviceCapabilities_ContactRefresh.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeviceCapabilities_ContactRefresh()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DeviceCapabilities.ContactRefresh',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufsDeviceCapabilities'),
      createEmptyInstance: DeviceCapabilities_ContactRefresh.$_createMessage)
    ..aOB(1, _omitFieldNames ? '' : 'refreshSupported',
        protoName: 'refreshSupported')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeviceCapabilities_ContactRefresh clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeviceCapabilities_ContactRefresh copyWith(
          void Function(DeviceCapabilities_ContactRefresh) updates) =>
      super.copyWith((message) =>
              updates(message as DeviceCapabilities_ContactRefresh))
          as DeviceCapabilities_ContactRefresh;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use DeviceCapabilities_ContactRefresh() / DeviceCapabilities_ContactRefresh.new instead')
  static DeviceCapabilities_ContactRefresh create() =>
      DeviceCapabilities_ContactRefresh._();
  static $pb.GeneratedMessage $_createMessage() =>
      DeviceCapabilities_ContactRefresh._();
  @$core.override
  DeviceCapabilities_ContactRefresh createEmptyInstance() =>
      DeviceCapabilities_ContactRefresh._();
  @$core.pragma('dart2js:noInline')
  static DeviceCapabilities_ContactRefresh getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<DeviceCapabilities_ContactRefresh>(
          DeviceCapabilities_ContactRefresh.$_createMessage);
  static DeviceCapabilities_ContactRefresh? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get refreshSupported => $_getBF(0);
  @$pb.TagNumber(1)
  set refreshSupported($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasRefreshSupported() => $_has(0);
  @$pb.TagNumber(1)
  void clearRefreshSupported() => $_clearField(1);
}

class DeviceCapabilities_BizAiSettingsSync extends $pb.GeneratedMessage {
  factory DeviceCapabilities_BizAiSettingsSync({
    $core.bool? handoffRemovalTimingEnabled,
  }) {
    final result = DeviceCapabilities_BizAiSettingsSync._();
    if (handoffRemovalTimingEnabled != null)
      result.handoffRemovalTimingEnabled = handoffRemovalTimingEnabled;
    return result;
  }

  DeviceCapabilities_BizAiSettingsSync._();

  factory DeviceCapabilities_BizAiSettingsSync.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeviceCapabilities_BizAiSettingsSync()..mergeFromBuffer(data, registry);
  factory DeviceCapabilities_BizAiSettingsSync.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeviceCapabilities_BizAiSettingsSync()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DeviceCapabilities.BizAiSettingsSync',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufsDeviceCapabilities'),
      createEmptyInstance: DeviceCapabilities_BizAiSettingsSync.$_createMessage)
    ..aOB(1, _omitFieldNames ? '' : 'handoffRemovalTimingEnabled',
        protoName: 'handoffRemovalTimingEnabled')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeviceCapabilities_BizAiSettingsSync clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeviceCapabilities_BizAiSettingsSync copyWith(
          void Function(DeviceCapabilities_BizAiSettingsSync) updates) =>
      super.copyWith((message) =>
              updates(message as DeviceCapabilities_BizAiSettingsSync))
          as DeviceCapabilities_BizAiSettingsSync;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use DeviceCapabilities_BizAiSettingsSync() / DeviceCapabilities_BizAiSettingsSync.new instead')
  static DeviceCapabilities_BizAiSettingsSync create() =>
      DeviceCapabilities_BizAiSettingsSync._();
  static $pb.GeneratedMessage $_createMessage() =>
      DeviceCapabilities_BizAiSettingsSync._();
  @$core.override
  DeviceCapabilities_BizAiSettingsSync createEmptyInstance() =>
      DeviceCapabilities_BizAiSettingsSync._();
  @$core.pragma('dart2js:noInline')
  static DeviceCapabilities_BizAiSettingsSync getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<
              DeviceCapabilities_BizAiSettingsSync>(
          DeviceCapabilities_BizAiSettingsSync.$_createMessage);
  static DeviceCapabilities_BizAiSettingsSync? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get handoffRemovalTimingEnabled => $_getBF(0);
  @$pb.TagNumber(1)
  set handoffRemovalTimingEnabled($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasHandoffRemovalTimingEnabled() => $_has(0);
  @$pb.TagNumber(1)
  void clearHandoffRemovalTimingEnabled() => $_clearField(1);
}

class DeviceCapabilities_AiFbidMigration extends $pb.GeneratedMessage {
  factory DeviceCapabilities_AiFbidMigration({
    $fixnum.Int64? chatDbMigrationTimestamp,
    $core.int? supportVersion,
  }) {
    final result = DeviceCapabilities_AiFbidMigration._();
    if (chatDbMigrationTimestamp != null)
      result.chatDbMigrationTimestamp = chatDbMigrationTimestamp;
    if (supportVersion != null) result.supportVersion = supportVersion;
    return result;
  }

  DeviceCapabilities_AiFbidMigration._();

  factory DeviceCapabilities_AiFbidMigration.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeviceCapabilities_AiFbidMigration()..mergeFromBuffer(data, registry);
  factory DeviceCapabilities_AiFbidMigration.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeviceCapabilities_AiFbidMigration()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DeviceCapabilities.AiFbidMigration',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufsDeviceCapabilities'),
      createEmptyInstance: DeviceCapabilities_AiFbidMigration.$_createMessage)
    ..a<$fixnum.Int64>(1, _omitFieldNames ? '' : 'chatDbMigrationTimestamp',
        $pb.PbFieldType.OU6,
        protoName: 'chatDbMigrationTimestamp',
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aI(2, _omitFieldNames ? '' : 'supportVersion',
        protoName: 'supportVersion', fieldType: $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeviceCapabilities_AiFbidMigration clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeviceCapabilities_AiFbidMigration copyWith(
          void Function(DeviceCapabilities_AiFbidMigration) updates) =>
      super.copyWith((message) =>
              updates(message as DeviceCapabilities_AiFbidMigration))
          as DeviceCapabilities_AiFbidMigration;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use DeviceCapabilities_AiFbidMigration() / DeviceCapabilities_AiFbidMigration.new instead')
  static DeviceCapabilities_AiFbidMigration create() =>
      DeviceCapabilities_AiFbidMigration._();
  static $pb.GeneratedMessage $_createMessage() =>
      DeviceCapabilities_AiFbidMigration._();
  @$core.override
  DeviceCapabilities_AiFbidMigration createEmptyInstance() =>
      DeviceCapabilities_AiFbidMigration._();
  @$core.pragma('dart2js:noInline')
  static DeviceCapabilities_AiFbidMigration getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<DeviceCapabilities_AiFbidMigration>(
          DeviceCapabilities_AiFbidMigration.$_createMessage);
  static DeviceCapabilities_AiFbidMigration? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get chatDbMigrationTimestamp => $_getI64(0);
  @$pb.TagNumber(1)
  set chatDbMigrationTimestamp($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasChatDbMigrationTimestamp() => $_has(0);
  @$pb.TagNumber(1)
  void clearChatDbMigrationTimestamp() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get supportVersion => $_getIZ(1);
  @$pb.TagNumber(2)
  set supportVersion($core.int value) => $_setUnsignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasSupportVersion() => $_has(1);
  @$pb.TagNumber(2)
  void clearSupportVersion() => $_clearField(2);
}

class DeviceCapabilities_UserHasAvatar extends $pb.GeneratedMessage {
  factory DeviceCapabilities_UserHasAvatar({
    $core.bool? userHasAvatar,
  }) {
    final result = DeviceCapabilities_UserHasAvatar._();
    if (userHasAvatar != null) result.userHasAvatar = userHasAvatar;
    return result;
  }

  DeviceCapabilities_UserHasAvatar._();

  factory DeviceCapabilities_UserHasAvatar.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeviceCapabilities_UserHasAvatar()..mergeFromBuffer(data, registry);
  factory DeviceCapabilities_UserHasAvatar.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeviceCapabilities_UserHasAvatar()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DeviceCapabilities.UserHasAvatar',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufsDeviceCapabilities'),
      createEmptyInstance: DeviceCapabilities_UserHasAvatar.$_createMessage)
    ..aOB(1, _omitFieldNames ? '' : 'userHasAvatar', protoName: 'userHasAvatar')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeviceCapabilities_UserHasAvatar clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeviceCapabilities_UserHasAvatar copyWith(
          void Function(DeviceCapabilities_UserHasAvatar) updates) =>
      super.copyWith(
              (message) => updates(message as DeviceCapabilities_UserHasAvatar))
          as DeviceCapabilities_UserHasAvatar;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use DeviceCapabilities_UserHasAvatar() / DeviceCapabilities_UserHasAvatar.new instead')
  static DeviceCapabilities_UserHasAvatar create() =>
      DeviceCapabilities_UserHasAvatar._();
  static $pb.GeneratedMessage $_createMessage() =>
      DeviceCapabilities_UserHasAvatar._();
  @$core.override
  DeviceCapabilities_UserHasAvatar createEmptyInstance() =>
      DeviceCapabilities_UserHasAvatar._();
  @$core.pragma('dart2js:noInline')
  static DeviceCapabilities_UserHasAvatar getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<DeviceCapabilities_UserHasAvatar>(
          DeviceCapabilities_UserHasAvatar.$_createMessage);
  static DeviceCapabilities_UserHasAvatar? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get userHasAvatar => $_getBF(0);
  @$pb.TagNumber(1)
  set userHasAvatar($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasUserHasAvatar() => $_has(0);
  @$pb.TagNumber(1)
  void clearUserHasAvatar() => $_clearField(1);
}

class DeviceCapabilities_BusinessBroadcast extends $pb.GeneratedMessage {
  factory DeviceCapabilities_BusinessBroadcast({
    $core.bool? importListEnabled,
    $core.bool? companionSupportEnabled,
    $core.bool? campaignSyncEnabled,
    $core.bool? insightsSyncEnabled,
    $core.int? recipientLimit,
    $core.bool? proCompanionSupportEnabled,
  }) {
    final result = DeviceCapabilities_BusinessBroadcast._();
    if (importListEnabled != null) result.importListEnabled = importListEnabled;
    if (companionSupportEnabled != null)
      result.companionSupportEnabled = companionSupportEnabled;
    if (campaignSyncEnabled != null)
      result.campaignSyncEnabled = campaignSyncEnabled;
    if (insightsSyncEnabled != null)
      result.insightsSyncEnabled = insightsSyncEnabled;
    if (recipientLimit != null) result.recipientLimit = recipientLimit;
    if (proCompanionSupportEnabled != null)
      result.proCompanionSupportEnabled = proCompanionSupportEnabled;
    return result;
  }

  DeviceCapabilities_BusinessBroadcast._();

  factory DeviceCapabilities_BusinessBroadcast.fromBuffer(
          $core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeviceCapabilities_BusinessBroadcast()..mergeFromBuffer(data, registry);
  factory DeviceCapabilities_BusinessBroadcast.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeviceCapabilities_BusinessBroadcast()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DeviceCapabilities.BusinessBroadcast',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufsDeviceCapabilities'),
      createEmptyInstance: DeviceCapabilities_BusinessBroadcast.$_createMessage)
    ..aOB(1, _omitFieldNames ? '' : 'importListEnabled',
        protoName: 'importListEnabled')
    ..aOB(2, _omitFieldNames ? '' : 'companionSupportEnabled',
        protoName: 'companionSupportEnabled')
    ..aOB(3, _omitFieldNames ? '' : 'campaignSyncEnabled',
        protoName: 'campaignSyncEnabled')
    ..aOB(4, _omitFieldNames ? '' : 'insightsSyncEnabled',
        protoName: 'insightsSyncEnabled')
    ..aI(5, _omitFieldNames ? '' : 'recipientLimit',
        protoName: 'recipientLimit')
    ..aOB(6, _omitFieldNames ? '' : 'proCompanionSupportEnabled',
        protoName: 'proCompanionSupportEnabled')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeviceCapabilities_BusinessBroadcast clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeviceCapabilities_BusinessBroadcast copyWith(
          void Function(DeviceCapabilities_BusinessBroadcast) updates) =>
      super.copyWith((message) =>
              updates(message as DeviceCapabilities_BusinessBroadcast))
          as DeviceCapabilities_BusinessBroadcast;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use DeviceCapabilities_BusinessBroadcast() / DeviceCapabilities_BusinessBroadcast.new instead')
  static DeviceCapabilities_BusinessBroadcast create() =>
      DeviceCapabilities_BusinessBroadcast._();
  static $pb.GeneratedMessage $_createMessage() =>
      DeviceCapabilities_BusinessBroadcast._();
  @$core.override
  DeviceCapabilities_BusinessBroadcast createEmptyInstance() =>
      DeviceCapabilities_BusinessBroadcast._();
  @$core.pragma('dart2js:noInline')
  static DeviceCapabilities_BusinessBroadcast getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<
              DeviceCapabilities_BusinessBroadcast>(
          DeviceCapabilities_BusinessBroadcast.$_createMessage);
  static DeviceCapabilities_BusinessBroadcast? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get importListEnabled => $_getBF(0);
  @$pb.TagNumber(1)
  set importListEnabled($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasImportListEnabled() => $_has(0);
  @$pb.TagNumber(1)
  void clearImportListEnabled() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.bool get companionSupportEnabled => $_getBF(1);
  @$pb.TagNumber(2)
  set companionSupportEnabled($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasCompanionSupportEnabled() => $_has(1);
  @$pb.TagNumber(2)
  void clearCompanionSupportEnabled() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.bool get campaignSyncEnabled => $_getBF(2);
  @$pb.TagNumber(3)
  set campaignSyncEnabled($core.bool value) => $_setBool(2, value);
  @$pb.TagNumber(3)
  $core.bool hasCampaignSyncEnabled() => $_has(2);
  @$pb.TagNumber(3)
  void clearCampaignSyncEnabled() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.bool get insightsSyncEnabled => $_getBF(3);
  @$pb.TagNumber(4)
  set insightsSyncEnabled($core.bool value) => $_setBool(3, value);
  @$pb.TagNumber(4)
  $core.bool hasInsightsSyncEnabled() => $_has(3);
  @$pb.TagNumber(4)
  void clearInsightsSyncEnabled() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.int get recipientLimit => $_getIZ(4);
  @$pb.TagNumber(5)
  set recipientLimit($core.int value) => $_setSignedInt32(4, value);
  @$pb.TagNumber(5)
  $core.bool hasRecipientLimit() => $_has(4);
  @$pb.TagNumber(5)
  void clearRecipientLimit() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.bool get proCompanionSupportEnabled => $_getBF(5);
  @$pb.TagNumber(6)
  set proCompanionSupportEnabled($core.bool value) => $_setBool(5, value);
  @$pb.TagNumber(6)
  $core.bool hasProCompanionSupportEnabled() => $_has(5);
  @$pb.TagNumber(6)
  void clearProCompanionSupportEnabled() => $_clearField(6);
}

class DeviceCapabilities_LIDMigration extends $pb.GeneratedMessage {
  factory DeviceCapabilities_LIDMigration({
    $fixnum.Int64? chatDbMigrationTimestamp,
  }) {
    final result = DeviceCapabilities_LIDMigration._();
    if (chatDbMigrationTimestamp != null)
      result.chatDbMigrationTimestamp = chatDbMigrationTimestamp;
    return result;
  }

  DeviceCapabilities_LIDMigration._();

  factory DeviceCapabilities_LIDMigration.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeviceCapabilities_LIDMigration()..mergeFromBuffer(data, registry);
  factory DeviceCapabilities_LIDMigration.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeviceCapabilities_LIDMigration()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DeviceCapabilities.LIDMigration',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufsDeviceCapabilities'),
      createEmptyInstance: DeviceCapabilities_LIDMigration.$_createMessage)
    ..a<$fixnum.Int64>(1, _omitFieldNames ? '' : 'chatDbMigrationTimestamp',
        $pb.PbFieldType.OU6,
        protoName: 'chatDbMigrationTimestamp',
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeviceCapabilities_LIDMigration clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeviceCapabilities_LIDMigration copyWith(
          void Function(DeviceCapabilities_LIDMigration) updates) =>
      super.copyWith(
              (message) => updates(message as DeviceCapabilities_LIDMigration))
          as DeviceCapabilities_LIDMigration;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use DeviceCapabilities_LIDMigration() / DeviceCapabilities_LIDMigration.new instead')
  static DeviceCapabilities_LIDMigration create() =>
      DeviceCapabilities_LIDMigration._();
  static $pb.GeneratedMessage $_createMessage() =>
      DeviceCapabilities_LIDMigration._();
  @$core.override
  DeviceCapabilities_LIDMigration createEmptyInstance() =>
      DeviceCapabilities_LIDMigration._();
  @$core.pragma('dart2js:noInline')
  static DeviceCapabilities_LIDMigration getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<DeviceCapabilities_LIDMigration>(
          DeviceCapabilities_LIDMigration.$_createMessage);
  static DeviceCapabilities_LIDMigration? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get chatDbMigrationTimestamp => $_getI64(0);
  @$pb.TagNumber(1)
  set chatDbMigrationTimestamp($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasChatDbMigrationTimestamp() => $_has(0);
  @$pb.TagNumber(1)
  void clearChatDbMigrationTimestamp() => $_clearField(1);
}

class DeviceCapabilities extends $pb.GeneratedMessage {
  factory DeviceCapabilities({
    DeviceCapabilities_ChatLockSupportLevel? chatLockSupportLevel,
    DeviceCapabilities_LIDMigration? lidMigration,
    DeviceCapabilities_BusinessBroadcast? businessBroadcast,
    DeviceCapabilities_UserHasAvatar? userHasAvatar,
    DeviceCapabilities_MemberNameTagPrimarySupport? memberNameTagPrimarySupport,
    DeviceCapabilities_AiThread? aiThread,
    DeviceCapabilities_AiFbidMigration? aiFbidMigration,
    DeviceCapabilities_BizAiSettingsSync? bizAiSettingsSync,
    DeviceCapabilities_ContactRefresh? contactRefresh,
    DeviceCapabilities_ReverseHistorySync? reverseHistorySync,
    DeviceCapabilities_NewsletterChatsMigration? newsletterChatsMigration,
    DeviceCapabilities_HostWriteMutationSupport? hostWriteMutationSupport,
    DeviceCapabilities_BizAiWebOnboarding? bizAiWebOnboarding,
    DeviceCapabilities_PhoneNumberSharing? phoneNumberSharing,
    DeviceCapabilities_RecentConversationsOnDemand? recentConversationsOnDemand,
    DeviceCapabilities_AiMuseJarvisGzip? aiMuseJarvisGzip,
    DeviceCapabilities_DraftSync? draftSync,
  }) {
    final result = DeviceCapabilities._();
    if (chatLockSupportLevel != null)
      result.chatLockSupportLevel = chatLockSupportLevel;
    if (lidMigration != null) result.lidMigration = lidMigration;
    if (businessBroadcast != null) result.businessBroadcast = businessBroadcast;
    if (userHasAvatar != null) result.userHasAvatar = userHasAvatar;
    if (memberNameTagPrimarySupport != null)
      result.memberNameTagPrimarySupport = memberNameTagPrimarySupport;
    if (aiThread != null) result.aiThread = aiThread;
    if (aiFbidMigration != null) result.aiFbidMigration = aiFbidMigration;
    if (bizAiSettingsSync != null) result.bizAiSettingsSync = bizAiSettingsSync;
    if (contactRefresh != null) result.contactRefresh = contactRefresh;
    if (reverseHistorySync != null)
      result.reverseHistorySync = reverseHistorySync;
    if (newsletterChatsMigration != null)
      result.newsletterChatsMigration = newsletterChatsMigration;
    if (hostWriteMutationSupport != null)
      result.hostWriteMutationSupport = hostWriteMutationSupport;
    if (bizAiWebOnboarding != null)
      result.bizAiWebOnboarding = bizAiWebOnboarding;
    if (phoneNumberSharing != null)
      result.phoneNumberSharing = phoneNumberSharing;
    if (recentConversationsOnDemand != null)
      result.recentConversationsOnDemand = recentConversationsOnDemand;
    if (aiMuseJarvisGzip != null) result.aiMuseJarvisGzip = aiMuseJarvisGzip;
    if (draftSync != null) result.draftSync = draftSync;
    return result;
  }

  DeviceCapabilities._();

  factory DeviceCapabilities.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeviceCapabilities()..mergeFromBuffer(data, registry);
  factory DeviceCapabilities.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeviceCapabilities()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DeviceCapabilities',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'WAWebProtobufsDeviceCapabilities'),
      createEmptyInstance: DeviceCapabilities.$_createMessage)
    ..aE<DeviceCapabilities_ChatLockSupportLevel>(
        1, _omitFieldNames ? '' : 'chatLockSupportLevel',
        protoName: 'chatLockSupportLevel',
        enumValues: DeviceCapabilities_ChatLockSupportLevel.values)
    ..aOM<DeviceCapabilities_LIDMigration>(
        2, _omitFieldNames ? '' : 'lidMigration',
        protoName: 'lidMigration',
        subBuilder: DeviceCapabilities_LIDMigration.$_createMessage)
    ..aOM<DeviceCapabilities_BusinessBroadcast>(
        3, _omitFieldNames ? '' : 'businessBroadcast',
        protoName: 'businessBroadcast',
        subBuilder: DeviceCapabilities_BusinessBroadcast.$_createMessage)
    ..aOM<DeviceCapabilities_UserHasAvatar>(
        4, _omitFieldNames ? '' : 'userHasAvatar',
        protoName: 'userHasAvatar',
        subBuilder: DeviceCapabilities_UserHasAvatar.$_createMessage)
    ..aE<DeviceCapabilities_MemberNameTagPrimarySupport>(
        5, _omitFieldNames ? '' : 'memberNameTagPrimarySupport',
        protoName: 'memberNameTagPrimarySupport',
        enumValues: DeviceCapabilities_MemberNameTagPrimarySupport.values)
    ..aOM<DeviceCapabilities_AiThread>(6, _omitFieldNames ? '' : 'aiThread',
        protoName: 'aiThread',
        subBuilder: DeviceCapabilities_AiThread.$_createMessage)
    ..aOM<DeviceCapabilities_AiFbidMigration>(
        7, _omitFieldNames ? '' : 'aiFbidMigration',
        protoName: 'aiFbidMigration',
        subBuilder: DeviceCapabilities_AiFbidMigration.$_createMessage)
    ..aOM<DeviceCapabilities_BizAiSettingsSync>(
        8, _omitFieldNames ? '' : 'bizAiSettingsSync',
        protoName: 'bizAiSettingsSync',
        subBuilder: DeviceCapabilities_BizAiSettingsSync.$_createMessage)
    ..aOM<DeviceCapabilities_ContactRefresh>(
        9, _omitFieldNames ? '' : 'contactRefresh',
        protoName: 'contactRefresh',
        subBuilder: DeviceCapabilities_ContactRefresh.$_createMessage)
    ..aOM<DeviceCapabilities_ReverseHistorySync>(
        10, _omitFieldNames ? '' : 'reverseHistorySync',
        protoName: 'reverseHistorySync',
        subBuilder: DeviceCapabilities_ReverseHistorySync.$_createMessage)
    ..aOM<DeviceCapabilities_NewsletterChatsMigration>(
        11, _omitFieldNames ? '' : 'newsletterChatsMigration',
        protoName: 'newsletterChatsMigration',
        subBuilder: DeviceCapabilities_NewsletterChatsMigration.$_createMessage)
    ..aOM<DeviceCapabilities_HostWriteMutationSupport>(
        12, _omitFieldNames ? '' : 'hostWriteMutationSupport',
        protoName: 'hostWriteMutationSupport',
        subBuilder: DeviceCapabilities_HostWriteMutationSupport.$_createMessage)
    ..aOM<DeviceCapabilities_BizAiWebOnboarding>(
        13, _omitFieldNames ? '' : 'bizAiWebOnboarding',
        protoName: 'bizAiWebOnboarding',
        subBuilder: DeviceCapabilities_BizAiWebOnboarding.$_createMessage)
    ..aOM<DeviceCapabilities_PhoneNumberSharing>(
        14, _omitFieldNames ? '' : 'phoneNumberSharing',
        protoName: 'phoneNumberSharing',
        subBuilder: DeviceCapabilities_PhoneNumberSharing.$_createMessage)
    ..aOM<DeviceCapabilities_RecentConversationsOnDemand>(
        15, _omitFieldNames ? '' : 'recentConversationsOnDemand',
        protoName: 'recentConversationsOnDemand',
        subBuilder:
            DeviceCapabilities_RecentConversationsOnDemand.$_createMessage)
    ..aOM<DeviceCapabilities_AiMuseJarvisGzip>(
        16, _omitFieldNames ? '' : 'aiMuseJarvisGzip',
        protoName: 'aiMuseJarvisGzip',
        subBuilder: DeviceCapabilities_AiMuseJarvisGzip.$_createMessage)
    ..aOM<DeviceCapabilities_DraftSync>(17, _omitFieldNames ? '' : 'draftSync',
        protoName: 'draftSync',
        subBuilder: DeviceCapabilities_DraftSync.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeviceCapabilities clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeviceCapabilities copyWith(void Function(DeviceCapabilities) updates) =>
      super.copyWith((message) => updates(message as DeviceCapabilities))
          as DeviceCapabilities;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use DeviceCapabilities() / DeviceCapabilities.new instead')
  static DeviceCapabilities create() => DeviceCapabilities._();
  static $pb.GeneratedMessage $_createMessage() => DeviceCapabilities._();
  @$core.override
  DeviceCapabilities createEmptyInstance() => DeviceCapabilities._();
  @$core.pragma('dart2js:noInline')
  static DeviceCapabilities getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<DeviceCapabilities>(
          DeviceCapabilities.$_createMessage);
  static DeviceCapabilities? _defaultInstance;

  @$pb.TagNumber(1)
  DeviceCapabilities_ChatLockSupportLevel get chatLockSupportLevel => $_getN(0);
  @$pb.TagNumber(1)
  set chatLockSupportLevel(DeviceCapabilities_ChatLockSupportLevel value) =>
      $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasChatLockSupportLevel() => $_has(0);
  @$pb.TagNumber(1)
  void clearChatLockSupportLevel() => $_clearField(1);

  @$pb.TagNumber(2)
  DeviceCapabilities_LIDMigration get lidMigration => $_getN(1);
  @$pb.TagNumber(2)
  set lidMigration(DeviceCapabilities_LIDMigration value) =>
      $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasLidMigration() => $_has(1);
  @$pb.TagNumber(2)
  void clearLidMigration() => $_clearField(2);
  @$pb.TagNumber(2)
  DeviceCapabilities_LIDMigration ensureLidMigration() => $_ensure(1);

  @$pb.TagNumber(3)
  DeviceCapabilities_BusinessBroadcast get businessBroadcast => $_getN(2);
  @$pb.TagNumber(3)
  set businessBroadcast(DeviceCapabilities_BusinessBroadcast value) =>
      $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasBusinessBroadcast() => $_has(2);
  @$pb.TagNumber(3)
  void clearBusinessBroadcast() => $_clearField(3);
  @$pb.TagNumber(3)
  DeviceCapabilities_BusinessBroadcast ensureBusinessBroadcast() => $_ensure(2);

  @$pb.TagNumber(4)
  DeviceCapabilities_UserHasAvatar get userHasAvatar => $_getN(3);
  @$pb.TagNumber(4)
  set userHasAvatar(DeviceCapabilities_UserHasAvatar value) =>
      $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasUserHasAvatar() => $_has(3);
  @$pb.TagNumber(4)
  void clearUserHasAvatar() => $_clearField(4);
  @$pb.TagNumber(4)
  DeviceCapabilities_UserHasAvatar ensureUserHasAvatar() => $_ensure(3);

  @$pb.TagNumber(5)
  DeviceCapabilities_MemberNameTagPrimarySupport
      get memberNameTagPrimarySupport => $_getN(4);
  @$pb.TagNumber(5)
  set memberNameTagPrimarySupport(
          DeviceCapabilities_MemberNameTagPrimarySupport value) =>
      $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasMemberNameTagPrimarySupport() => $_has(4);
  @$pb.TagNumber(5)
  void clearMemberNameTagPrimarySupport() => $_clearField(5);

  @$pb.TagNumber(6)
  DeviceCapabilities_AiThread get aiThread => $_getN(5);
  @$pb.TagNumber(6)
  set aiThread(DeviceCapabilities_AiThread value) => $_setField(6, value);
  @$pb.TagNumber(6)
  $core.bool hasAiThread() => $_has(5);
  @$pb.TagNumber(6)
  void clearAiThread() => $_clearField(6);
  @$pb.TagNumber(6)
  DeviceCapabilities_AiThread ensureAiThread() => $_ensure(5);

  @$pb.TagNumber(7)
  DeviceCapabilities_AiFbidMigration get aiFbidMigration => $_getN(6);
  @$pb.TagNumber(7)
  set aiFbidMigration(DeviceCapabilities_AiFbidMigration value) =>
      $_setField(7, value);
  @$pb.TagNumber(7)
  $core.bool hasAiFbidMigration() => $_has(6);
  @$pb.TagNumber(7)
  void clearAiFbidMigration() => $_clearField(7);
  @$pb.TagNumber(7)
  DeviceCapabilities_AiFbidMigration ensureAiFbidMigration() => $_ensure(6);

  @$pb.TagNumber(8)
  DeviceCapabilities_BizAiSettingsSync get bizAiSettingsSync => $_getN(7);
  @$pb.TagNumber(8)
  set bizAiSettingsSync(DeviceCapabilities_BizAiSettingsSync value) =>
      $_setField(8, value);
  @$pb.TagNumber(8)
  $core.bool hasBizAiSettingsSync() => $_has(7);
  @$pb.TagNumber(8)
  void clearBizAiSettingsSync() => $_clearField(8);
  @$pb.TagNumber(8)
  DeviceCapabilities_BizAiSettingsSync ensureBizAiSettingsSync() => $_ensure(7);

  @$pb.TagNumber(9)
  DeviceCapabilities_ContactRefresh get contactRefresh => $_getN(8);
  @$pb.TagNumber(9)
  set contactRefresh(DeviceCapabilities_ContactRefresh value) =>
      $_setField(9, value);
  @$pb.TagNumber(9)
  $core.bool hasContactRefresh() => $_has(8);
  @$pb.TagNumber(9)
  void clearContactRefresh() => $_clearField(9);
  @$pb.TagNumber(9)
  DeviceCapabilities_ContactRefresh ensureContactRefresh() => $_ensure(8);

  @$pb.TagNumber(10)
  DeviceCapabilities_ReverseHistorySync get reverseHistorySync => $_getN(9);
  @$pb.TagNumber(10)
  set reverseHistorySync(DeviceCapabilities_ReverseHistorySync value) =>
      $_setField(10, value);
  @$pb.TagNumber(10)
  $core.bool hasReverseHistorySync() => $_has(9);
  @$pb.TagNumber(10)
  void clearReverseHistorySync() => $_clearField(10);
  @$pb.TagNumber(10)
  DeviceCapabilities_ReverseHistorySync ensureReverseHistorySync() =>
      $_ensure(9);

  @$pb.TagNumber(11)
  DeviceCapabilities_NewsletterChatsMigration get newsletterChatsMigration =>
      $_getN(10);
  @$pb.TagNumber(11)
  set newsletterChatsMigration(
          DeviceCapabilities_NewsletterChatsMigration value) =>
      $_setField(11, value);
  @$pb.TagNumber(11)
  $core.bool hasNewsletterChatsMigration() => $_has(10);
  @$pb.TagNumber(11)
  void clearNewsletterChatsMigration() => $_clearField(11);
  @$pb.TagNumber(11)
  DeviceCapabilities_NewsletterChatsMigration
      ensureNewsletterChatsMigration() => $_ensure(10);

  @$pb.TagNumber(12)
  DeviceCapabilities_HostWriteMutationSupport get hostWriteMutationSupport =>
      $_getN(11);
  @$pb.TagNumber(12)
  set hostWriteMutationSupport(
          DeviceCapabilities_HostWriteMutationSupport value) =>
      $_setField(12, value);
  @$pb.TagNumber(12)
  $core.bool hasHostWriteMutationSupport() => $_has(11);
  @$pb.TagNumber(12)
  void clearHostWriteMutationSupport() => $_clearField(12);
  @$pb.TagNumber(12)
  DeviceCapabilities_HostWriteMutationSupport
      ensureHostWriteMutationSupport() => $_ensure(11);

  @$pb.TagNumber(13)
  DeviceCapabilities_BizAiWebOnboarding get bizAiWebOnboarding => $_getN(12);
  @$pb.TagNumber(13)
  set bizAiWebOnboarding(DeviceCapabilities_BizAiWebOnboarding value) =>
      $_setField(13, value);
  @$pb.TagNumber(13)
  $core.bool hasBizAiWebOnboarding() => $_has(12);
  @$pb.TagNumber(13)
  void clearBizAiWebOnboarding() => $_clearField(13);
  @$pb.TagNumber(13)
  DeviceCapabilities_BizAiWebOnboarding ensureBizAiWebOnboarding() =>
      $_ensure(12);

  @$pb.TagNumber(14)
  DeviceCapabilities_PhoneNumberSharing get phoneNumberSharing => $_getN(13);
  @$pb.TagNumber(14)
  set phoneNumberSharing(DeviceCapabilities_PhoneNumberSharing value) =>
      $_setField(14, value);
  @$pb.TagNumber(14)
  $core.bool hasPhoneNumberSharing() => $_has(13);
  @$pb.TagNumber(14)
  void clearPhoneNumberSharing() => $_clearField(14);
  @$pb.TagNumber(14)
  DeviceCapabilities_PhoneNumberSharing ensurePhoneNumberSharing() =>
      $_ensure(13);

  @$pb.TagNumber(15)
  DeviceCapabilities_RecentConversationsOnDemand
      get recentConversationsOnDemand => $_getN(14);
  @$pb.TagNumber(15)
  set recentConversationsOnDemand(
          DeviceCapabilities_RecentConversationsOnDemand value) =>
      $_setField(15, value);
  @$pb.TagNumber(15)
  $core.bool hasRecentConversationsOnDemand() => $_has(14);
  @$pb.TagNumber(15)
  void clearRecentConversationsOnDemand() => $_clearField(15);
  @$pb.TagNumber(15)
  DeviceCapabilities_RecentConversationsOnDemand
      ensureRecentConversationsOnDemand() => $_ensure(14);

  @$pb.TagNumber(16)
  DeviceCapabilities_AiMuseJarvisGzip get aiMuseJarvisGzip => $_getN(15);
  @$pb.TagNumber(16)
  set aiMuseJarvisGzip(DeviceCapabilities_AiMuseJarvisGzip value) =>
      $_setField(16, value);
  @$pb.TagNumber(16)
  $core.bool hasAiMuseJarvisGzip() => $_has(15);
  @$pb.TagNumber(16)
  void clearAiMuseJarvisGzip() => $_clearField(16);
  @$pb.TagNumber(16)
  DeviceCapabilities_AiMuseJarvisGzip ensureAiMuseJarvisGzip() => $_ensure(15);

  @$pb.TagNumber(17)
  DeviceCapabilities_DraftSync get draftSync => $_getN(16);
  @$pb.TagNumber(17)
  set draftSync(DeviceCapabilities_DraftSync value) => $_setField(17, value);
  @$pb.TagNumber(17)
  $core.bool hasDraftSync() => $_has(16);
  @$pb.TagNumber(17)
  void clearDraftSync() => $_clearField(17);
  @$pb.TagNumber(17)
  DeviceCapabilities_DraftSync ensureDraftSync() => $_ensure(16);
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
