// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'app_settings_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

AppSettings _$AppSettingsFromJson(Map<String, dynamic> json) {
  return _AppSettings.fromJson(json);
}

/// @nodoc
mixin _$AppSettings {
  String get id => throw _privateConstructorUsedError; // Singleton ID
  bool get maintenanceMode => throw _privateConstructorUsedError;
  String? get maintenanceMessage => throw _privateConstructorUsedError;
  bool get allowNewRegistrations => throw _privateConstructorUsedError;
  List<String> get featuredContentIds =>
      throw _privateConstructorUsedError; // e.g., Lesson IDs, 3D Model IDs
  bool get enableGeminiAI => throw _privateConstructorUsedError;
  bool get enableRevenueCat => throw _privateConstructorUsedError;
  bool get enableDiscussionForums => throw _privateConstructorUsedError;
  bool get enableLeaderboard => throw _privateConstructorUsedError;
  DateTime? get lastUpdatedAt => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $AppSettingsCopyWith<AppSettings> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AppSettingsCopyWith<$Res> {
  factory $AppSettingsCopyWith(
          AppSettings value, $Res Function(AppSettings) then) =
      _$AppSettingsCopyWithImpl<$Res, AppSettings>;
  @useResult
  $Res call(
      {String id,
      bool maintenanceMode,
      String? maintenanceMessage,
      bool allowNewRegistrations,
      List<String> featuredContentIds,
      bool enableGeminiAI,
      bool enableRevenueCat,
      bool enableDiscussionForums,
      bool enableLeaderboard,
      DateTime? lastUpdatedAt});
}

/// @nodoc
class _$AppSettingsCopyWithImpl<$Res, $Val extends AppSettings>
    implements $AppSettingsCopyWith<$Res> {
  _$AppSettingsCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? maintenanceMode = null,
    Object? maintenanceMessage = freezed,
    Object? allowNewRegistrations = null,
    Object? featuredContentIds = null,
    Object? enableGeminiAI = null,
    Object? enableRevenueCat = null,
    Object? enableDiscussionForums = null,
    Object? enableLeaderboard = null,
    Object? lastUpdatedAt = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      maintenanceMode: null == maintenanceMode
          ? _value.maintenanceMode
          : maintenanceMode // ignore: cast_nullable_to_non_nullable
              as bool,
      maintenanceMessage: freezed == maintenanceMessage
          ? _value.maintenanceMessage
          : maintenanceMessage // ignore: cast_nullable_to_non_nullable
              as String?,
      allowNewRegistrations: null == allowNewRegistrations
          ? _value.allowNewRegistrations
          : allowNewRegistrations // ignore: cast_nullable_to_non_nullable
              as bool,
      featuredContentIds: null == featuredContentIds
          ? _value.featuredContentIds
          : featuredContentIds // ignore: cast_nullable_to_non_nullable
              as List<String>,
      enableGeminiAI: null == enableGeminiAI
          ? _value.enableGeminiAI
          : enableGeminiAI // ignore: cast_nullable_to_non_nullable
              as bool,
      enableRevenueCat: null == enableRevenueCat
          ? _value.enableRevenueCat
          : enableRevenueCat // ignore: cast_nullable_to_non_nullable
              as bool,
      enableDiscussionForums: null == enableDiscussionForums
          ? _value.enableDiscussionForums
          : enableDiscussionForums // ignore: cast_nullable_to_non_nullable
              as bool,
      enableLeaderboard: null == enableLeaderboard
          ? _value.enableLeaderboard
          : enableLeaderboard // ignore: cast_nullable_to_non_nullable
              as bool,
      lastUpdatedAt: freezed == lastUpdatedAt
          ? _value.lastUpdatedAt
          : lastUpdatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$AppSettingsImplCopyWith<$Res>
    implements $AppSettingsCopyWith<$Res> {
  factory _$$AppSettingsImplCopyWith(
          _$AppSettingsImpl value, $Res Function(_$AppSettingsImpl) then) =
      __$$AppSettingsImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      bool maintenanceMode,
      String? maintenanceMessage,
      bool allowNewRegistrations,
      List<String> featuredContentIds,
      bool enableGeminiAI,
      bool enableRevenueCat,
      bool enableDiscussionForums,
      bool enableLeaderboard,
      DateTime? lastUpdatedAt});
}

/// @nodoc
class __$$AppSettingsImplCopyWithImpl<$Res>
    extends _$AppSettingsCopyWithImpl<$Res, _$AppSettingsImpl>
    implements _$$AppSettingsImplCopyWith<$Res> {
  __$$AppSettingsImplCopyWithImpl(
      _$AppSettingsImpl _value, $Res Function(_$AppSettingsImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? maintenanceMode = null,
    Object? maintenanceMessage = freezed,
    Object? allowNewRegistrations = null,
    Object? featuredContentIds = null,
    Object? enableGeminiAI = null,
    Object? enableRevenueCat = null,
    Object? enableDiscussionForums = null,
    Object? enableLeaderboard = null,
    Object? lastUpdatedAt = freezed,
  }) {
    return _then(_$AppSettingsImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      maintenanceMode: null == maintenanceMode
          ? _value.maintenanceMode
          : maintenanceMode // ignore: cast_nullable_to_non_nullable
              as bool,
      maintenanceMessage: freezed == maintenanceMessage
          ? _value.maintenanceMessage
          : maintenanceMessage // ignore: cast_nullable_to_non_nullable
              as String?,
      allowNewRegistrations: null == allowNewRegistrations
          ? _value.allowNewRegistrations
          : allowNewRegistrations // ignore: cast_nullable_to_non_nullable
              as bool,
      featuredContentIds: null == featuredContentIds
          ? _value._featuredContentIds
          : featuredContentIds // ignore: cast_nullable_to_non_nullable
              as List<String>,
      enableGeminiAI: null == enableGeminiAI
          ? _value.enableGeminiAI
          : enableGeminiAI // ignore: cast_nullable_to_non_nullable
              as bool,
      enableRevenueCat: null == enableRevenueCat
          ? _value.enableRevenueCat
          : enableRevenueCat // ignore: cast_nullable_to_non_nullable
              as bool,
      enableDiscussionForums: null == enableDiscussionForums
          ? _value.enableDiscussionForums
          : enableDiscussionForums // ignore: cast_nullable_to_non_nullable
              as bool,
      enableLeaderboard: null == enableLeaderboard
          ? _value.enableLeaderboard
          : enableLeaderboard // ignore: cast_nullable_to_non_nullable
              as bool,
      lastUpdatedAt: freezed == lastUpdatedAt
          ? _value.lastUpdatedAt
          : lastUpdatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$AppSettingsImpl implements _AppSettings {
  const _$AppSettingsImpl(
      {this.id = 'global_settings',
      this.maintenanceMode = false,
      this.maintenanceMessage,
      this.allowNewRegistrations = false,
      final List<String> featuredContentIds = const [],
      this.enableGeminiAI = false,
      this.enableRevenueCat = false,
      this.enableDiscussionForums = false,
      this.enableLeaderboard = false,
      this.lastUpdatedAt})
      : _featuredContentIds = featuredContentIds;

  factory _$AppSettingsImpl.fromJson(Map<String, dynamic> json) =>
      _$$AppSettingsImplFromJson(json);

  @override
  @JsonKey()
  final String id;
// Singleton ID
  @override
  @JsonKey()
  final bool maintenanceMode;
  @override
  final String? maintenanceMessage;
  @override
  @JsonKey()
  final bool allowNewRegistrations;
  final List<String> _featuredContentIds;
  @override
  @JsonKey()
  List<String> get featuredContentIds {
    if (_featuredContentIds is EqualUnmodifiableListView)
      return _featuredContentIds;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_featuredContentIds);
  }

// e.g., Lesson IDs, 3D Model IDs
  @override
  @JsonKey()
  final bool enableGeminiAI;
  @override
  @JsonKey()
  final bool enableRevenueCat;
  @override
  @JsonKey()
  final bool enableDiscussionForums;
  @override
  @JsonKey()
  final bool enableLeaderboard;
  @override
  final DateTime? lastUpdatedAt;

  @override
  String toString() {
    return 'AppSettings(id: $id, maintenanceMode: $maintenanceMode, maintenanceMessage: $maintenanceMessage, allowNewRegistrations: $allowNewRegistrations, featuredContentIds: $featuredContentIds, enableGeminiAI: $enableGeminiAI, enableRevenueCat: $enableRevenueCat, enableDiscussionForums: $enableDiscussionForums, enableLeaderboard: $enableLeaderboard, lastUpdatedAt: $lastUpdatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AppSettingsImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.maintenanceMode, maintenanceMode) ||
                other.maintenanceMode == maintenanceMode) &&
            (identical(other.maintenanceMessage, maintenanceMessage) ||
                other.maintenanceMessage == maintenanceMessage) &&
            (identical(other.allowNewRegistrations, allowNewRegistrations) ||
                other.allowNewRegistrations == allowNewRegistrations) &&
            const DeepCollectionEquality()
                .equals(other._featuredContentIds, _featuredContentIds) &&
            (identical(other.enableGeminiAI, enableGeminiAI) ||
                other.enableGeminiAI == enableGeminiAI) &&
            (identical(other.enableRevenueCat, enableRevenueCat) ||
                other.enableRevenueCat == enableRevenueCat) &&
            (identical(other.enableDiscussionForums, enableDiscussionForums) ||
                other.enableDiscussionForums == enableDiscussionForums) &&
            (identical(other.enableLeaderboard, enableLeaderboard) ||
                other.enableLeaderboard == enableLeaderboard) &&
            (identical(other.lastUpdatedAt, lastUpdatedAt) ||
                other.lastUpdatedAt == lastUpdatedAt));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      maintenanceMode,
      maintenanceMessage,
      allowNewRegistrations,
      const DeepCollectionEquality().hash(_featuredContentIds),
      enableGeminiAI,
      enableRevenueCat,
      enableDiscussionForums,
      enableLeaderboard,
      lastUpdatedAt);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$AppSettingsImplCopyWith<_$AppSettingsImpl> get copyWith =>
      __$$AppSettingsImplCopyWithImpl<_$AppSettingsImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AppSettingsImplToJson(
      this,
    );
  }
}

abstract class _AppSettings implements AppSettings {
  const factory _AppSettings(
      {final String id,
      final bool maintenanceMode,
      final String? maintenanceMessage,
      final bool allowNewRegistrations,
      final List<String> featuredContentIds,
      final bool enableGeminiAI,
      final bool enableRevenueCat,
      final bool enableDiscussionForums,
      final bool enableLeaderboard,
      final DateTime? lastUpdatedAt}) = _$AppSettingsImpl;

  factory _AppSettings.fromJson(Map<String, dynamic> json) =
      _$AppSettingsImpl.fromJson;

  @override
  String get id;
  @override // Singleton ID
  bool get maintenanceMode;
  @override
  String? get maintenanceMessage;
  @override
  bool get allowNewRegistrations;
  @override
  List<String> get featuredContentIds;
  @override // e.g., Lesson IDs, 3D Model IDs
  bool get enableGeminiAI;
  @override
  bool get enableRevenueCat;
  @override
  bool get enableDiscussionForums;
  @override
  bool get enableLeaderboard;
  @override
  DateTime? get lastUpdatedAt;
  @override
  @JsonKey(ignore: true)
  _$$AppSettingsImplCopyWith<_$AppSettingsImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
