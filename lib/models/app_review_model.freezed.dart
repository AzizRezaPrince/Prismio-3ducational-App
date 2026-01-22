// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'app_review_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

AppReview _$AppReviewFromJson(Map<String, dynamic> json) {
  return _AppReview.fromJson(json);
}

/// @nodoc
mixin _$AppReview {
  String get id => throw _privateConstructorUsedError;
  String get userId => throw _privateConstructorUsedError;
  double get rating => throw _privateConstructorUsedError; // 1.0 to 5.0
  String? get reviewText => throw _privateConstructorUsedError;
  DateTime? get submittedAt => throw _privateConstructorUsedError;
  String? get appVersion => throw _privateConstructorUsedError;
  String? get deviceModel => throw _privateConstructorUsedError;
  bool get isPublic =>
      throw _privateConstructorUsedError; // If the review is visible to other users
  String? get adminResponse => throw _privateConstructorUsedError;
  DateTime? get adminResponseAt => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $AppReviewCopyWith<AppReview> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AppReviewCopyWith<$Res> {
  factory $AppReviewCopyWith(AppReview value, $Res Function(AppReview) then) =
      _$AppReviewCopyWithImpl<$Res, AppReview>;
  @useResult
  $Res call(
      {String id,
      String userId,
      double rating,
      String? reviewText,
      DateTime? submittedAt,
      String? appVersion,
      String? deviceModel,
      bool isPublic,
      String? adminResponse,
      DateTime? adminResponseAt});
}

/// @nodoc
class _$AppReviewCopyWithImpl<$Res, $Val extends AppReview>
    implements $AppReviewCopyWith<$Res> {
  _$AppReviewCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? userId = null,
    Object? rating = null,
    Object? reviewText = freezed,
    Object? submittedAt = freezed,
    Object? appVersion = freezed,
    Object? deviceModel = freezed,
    Object? isPublic = null,
    Object? adminResponse = freezed,
    Object? adminResponseAt = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      userId: null == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String,
      rating: null == rating
          ? _value.rating
          : rating // ignore: cast_nullable_to_non_nullable
              as double,
      reviewText: freezed == reviewText
          ? _value.reviewText
          : reviewText // ignore: cast_nullable_to_non_nullable
              as String?,
      submittedAt: freezed == submittedAt
          ? _value.submittedAt
          : submittedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      appVersion: freezed == appVersion
          ? _value.appVersion
          : appVersion // ignore: cast_nullable_to_non_nullable
              as String?,
      deviceModel: freezed == deviceModel
          ? _value.deviceModel
          : deviceModel // ignore: cast_nullable_to_non_nullable
              as String?,
      isPublic: null == isPublic
          ? _value.isPublic
          : isPublic // ignore: cast_nullable_to_non_nullable
              as bool,
      adminResponse: freezed == adminResponse
          ? _value.adminResponse
          : adminResponse // ignore: cast_nullable_to_non_nullable
              as String?,
      adminResponseAt: freezed == adminResponseAt
          ? _value.adminResponseAt
          : adminResponseAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$AppReviewImplCopyWith<$Res>
    implements $AppReviewCopyWith<$Res> {
  factory _$$AppReviewImplCopyWith(
          _$AppReviewImpl value, $Res Function(_$AppReviewImpl) then) =
      __$$AppReviewImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String userId,
      double rating,
      String? reviewText,
      DateTime? submittedAt,
      String? appVersion,
      String? deviceModel,
      bool isPublic,
      String? adminResponse,
      DateTime? adminResponseAt});
}

/// @nodoc
class __$$AppReviewImplCopyWithImpl<$Res>
    extends _$AppReviewCopyWithImpl<$Res, _$AppReviewImpl>
    implements _$$AppReviewImplCopyWith<$Res> {
  __$$AppReviewImplCopyWithImpl(
      _$AppReviewImpl _value, $Res Function(_$AppReviewImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? userId = null,
    Object? rating = null,
    Object? reviewText = freezed,
    Object? submittedAt = freezed,
    Object? appVersion = freezed,
    Object? deviceModel = freezed,
    Object? isPublic = null,
    Object? adminResponse = freezed,
    Object? adminResponseAt = freezed,
  }) {
    return _then(_$AppReviewImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      userId: null == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String,
      rating: null == rating
          ? _value.rating
          : rating // ignore: cast_nullable_to_non_nullable
              as double,
      reviewText: freezed == reviewText
          ? _value.reviewText
          : reviewText // ignore: cast_nullable_to_non_nullable
              as String?,
      submittedAt: freezed == submittedAt
          ? _value.submittedAt
          : submittedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      appVersion: freezed == appVersion
          ? _value.appVersion
          : appVersion // ignore: cast_nullable_to_non_nullable
              as String?,
      deviceModel: freezed == deviceModel
          ? _value.deviceModel
          : deviceModel // ignore: cast_nullable_to_non_nullable
              as String?,
      isPublic: null == isPublic
          ? _value.isPublic
          : isPublic // ignore: cast_nullable_to_non_nullable
              as bool,
      adminResponse: freezed == adminResponse
          ? _value.adminResponse
          : adminResponse // ignore: cast_nullable_to_non_nullable
              as String?,
      adminResponseAt: freezed == adminResponseAt
          ? _value.adminResponseAt
          : adminResponseAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$AppReviewImpl implements _AppReview {
  const _$AppReviewImpl(
      {required this.id,
      required this.userId,
      required this.rating,
      this.reviewText,
      this.submittedAt,
      this.appVersion,
      this.deviceModel,
      this.isPublic = false,
      this.adminResponse,
      this.adminResponseAt});

  factory _$AppReviewImpl.fromJson(Map<String, dynamic> json) =>
      _$$AppReviewImplFromJson(json);

  @override
  final String id;
  @override
  final String userId;
  @override
  final double rating;
// 1.0 to 5.0
  @override
  final String? reviewText;
  @override
  final DateTime? submittedAt;
  @override
  final String? appVersion;
  @override
  final String? deviceModel;
  @override
  @JsonKey()
  final bool isPublic;
// If the review is visible to other users
  @override
  final String? adminResponse;
  @override
  final DateTime? adminResponseAt;

  @override
  String toString() {
    return 'AppReview(id: $id, userId: $userId, rating: $rating, reviewText: $reviewText, submittedAt: $submittedAt, appVersion: $appVersion, deviceModel: $deviceModel, isPublic: $isPublic, adminResponse: $adminResponse, adminResponseAt: $adminResponseAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AppReviewImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.rating, rating) || other.rating == rating) &&
            (identical(other.reviewText, reviewText) ||
                other.reviewText == reviewText) &&
            (identical(other.submittedAt, submittedAt) ||
                other.submittedAt == submittedAt) &&
            (identical(other.appVersion, appVersion) ||
                other.appVersion == appVersion) &&
            (identical(other.deviceModel, deviceModel) ||
                other.deviceModel == deviceModel) &&
            (identical(other.isPublic, isPublic) ||
                other.isPublic == isPublic) &&
            (identical(other.adminResponse, adminResponse) ||
                other.adminResponse == adminResponse) &&
            (identical(other.adminResponseAt, adminResponseAt) ||
                other.adminResponseAt == adminResponseAt));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      userId,
      rating,
      reviewText,
      submittedAt,
      appVersion,
      deviceModel,
      isPublic,
      adminResponse,
      adminResponseAt);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$AppReviewImplCopyWith<_$AppReviewImpl> get copyWith =>
      __$$AppReviewImplCopyWithImpl<_$AppReviewImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AppReviewImplToJson(
      this,
    );
  }
}

abstract class _AppReview implements AppReview {
  const factory _AppReview(
      {required final String id,
      required final String userId,
      required final double rating,
      final String? reviewText,
      final DateTime? submittedAt,
      final String? appVersion,
      final String? deviceModel,
      final bool isPublic,
      final String? adminResponse,
      final DateTime? adminResponseAt}) = _$AppReviewImpl;

  factory _AppReview.fromJson(Map<String, dynamic> json) =
      _$AppReviewImpl.fromJson;

  @override
  String get id;
  @override
  String get userId;
  @override
  double get rating;
  @override // 1.0 to 5.0
  String? get reviewText;
  @override
  DateTime? get submittedAt;
  @override
  String? get appVersion;
  @override
  String? get deviceModel;
  @override
  bool get isPublic;
  @override // If the review is visible to other users
  String? get adminResponse;
  @override
  DateTime? get adminResponseAt;
  @override
  @JsonKey(ignore: true)
  _$$AppReviewImplCopyWith<_$AppReviewImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
