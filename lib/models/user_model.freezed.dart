// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

UserModel _$UserModelFromJson(Map<String, dynamic> json) {
  return _UserModel.fromJson(json);
}

/// @nodoc
mixin _$UserModel {
  String get id => throw _privateConstructorUsedError;
  String get email => throw _privateConstructorUsedError;
  String get username => throw _privateConstructorUsedError;
  String get role =>
      throw _privateConstructorUsedError; // 'student', 'educator', 'admin'
  String? get name => throw _privateConstructorUsedError;
  String? get profileImageUrl => throw _privateConstructorUsedError;
  String? get bio => throw _privateConstructorUsedError;
  String? get website => throw _privateConstructorUsedError;
  List<String> get enrolledClassIds => throw _privateConstructorUsedError;
  List<String> get completedLessonIds => throw _privateConstructorUsedError;
  List<String> get completedQuizIds => throw _privateConstructorUsedError;
  int get totalPoints => throw _privateConstructorUsedError;
  List<String> get achievements => throw _privateConstructorUsedError;
  bool get isPremium => throw _privateConstructorUsedError;
  DateTime? get createdAt => throw _privateConstructorUsedError;
  DateTime? get updatedAt => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $UserModelCopyWith<UserModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UserModelCopyWith<$Res> {
  factory $UserModelCopyWith(UserModel value, $Res Function(UserModel) then) =
      _$UserModelCopyWithImpl<$Res, UserModel>;
  @useResult
  $Res call(
      {String id,
      String email,
      String username,
      String role,
      String? name,
      String? profileImageUrl,
      String? bio,
      String? website,
      List<String> enrolledClassIds,
      List<String> completedLessonIds,
      List<String> completedQuizIds,
      int totalPoints,
      List<String> achievements,
      bool isPremium,
      DateTime? createdAt,
      DateTime? updatedAt});
}

/// @nodoc
class _$UserModelCopyWithImpl<$Res, $Val extends UserModel>
    implements $UserModelCopyWith<$Res> {
  _$UserModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? email = null,
    Object? username = null,
    Object? role = null,
    Object? name = freezed,
    Object? profileImageUrl = freezed,
    Object? bio = freezed,
    Object? website = freezed,
    Object? enrolledClassIds = null,
    Object? completedLessonIds = null,
    Object? completedQuizIds = null,
    Object? totalPoints = null,
    Object? achievements = null,
    Object? isPremium = null,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      email: null == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
      username: null == username
          ? _value.username
          : username // ignore: cast_nullable_to_non_nullable
              as String,
      role: null == role
          ? _value.role
          : role // ignore: cast_nullable_to_non_nullable
              as String,
      name: freezed == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String?,
      profileImageUrl: freezed == profileImageUrl
          ? _value.profileImageUrl
          : profileImageUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      bio: freezed == bio
          ? _value.bio
          : bio // ignore: cast_nullable_to_non_nullable
              as String?,
      website: freezed == website
          ? _value.website
          : website // ignore: cast_nullable_to_non_nullable
              as String?,
      enrolledClassIds: null == enrolledClassIds
          ? _value.enrolledClassIds
          : enrolledClassIds // ignore: cast_nullable_to_non_nullable
              as List<String>,
      completedLessonIds: null == completedLessonIds
          ? _value.completedLessonIds
          : completedLessonIds // ignore: cast_nullable_to_non_nullable
              as List<String>,
      completedQuizIds: null == completedQuizIds
          ? _value.completedQuizIds
          : completedQuizIds // ignore: cast_nullable_to_non_nullable
              as List<String>,
      totalPoints: null == totalPoints
          ? _value.totalPoints
          : totalPoints // ignore: cast_nullable_to_non_nullable
              as int,
      achievements: null == achievements
          ? _value.achievements
          : achievements // ignore: cast_nullable_to_non_nullable
              as List<String>,
      isPremium: null == isPremium
          ? _value.isPremium
          : isPremium // ignore: cast_nullable_to_non_nullable
              as bool,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$UserModelImplCopyWith<$Res>
    implements $UserModelCopyWith<$Res> {
  factory _$$UserModelImplCopyWith(
          _$UserModelImpl value, $Res Function(_$UserModelImpl) then) =
      __$$UserModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String email,
      String username,
      String role,
      String? name,
      String? profileImageUrl,
      String? bio,
      String? website,
      List<String> enrolledClassIds,
      List<String> completedLessonIds,
      List<String> completedQuizIds,
      int totalPoints,
      List<String> achievements,
      bool isPremium,
      DateTime? createdAt,
      DateTime? updatedAt});
}

/// @nodoc
class __$$UserModelImplCopyWithImpl<$Res>
    extends _$UserModelCopyWithImpl<$Res, _$UserModelImpl>
    implements _$$UserModelImplCopyWith<$Res> {
  __$$UserModelImplCopyWithImpl(
      _$UserModelImpl _value, $Res Function(_$UserModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? email = null,
    Object? username = null,
    Object? role = null,
    Object? name = freezed,
    Object? profileImageUrl = freezed,
    Object? bio = freezed,
    Object? website = freezed,
    Object? enrolledClassIds = null,
    Object? completedLessonIds = null,
    Object? completedQuizIds = null,
    Object? totalPoints = null,
    Object? achievements = null,
    Object? isPremium = null,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(_$UserModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      email: null == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
      username: null == username
          ? _value.username
          : username // ignore: cast_nullable_to_non_nullable
              as String,
      role: null == role
          ? _value.role
          : role // ignore: cast_nullable_to_non_nullable
              as String,
      name: freezed == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String?,
      profileImageUrl: freezed == profileImageUrl
          ? _value.profileImageUrl
          : profileImageUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      bio: freezed == bio
          ? _value.bio
          : bio // ignore: cast_nullable_to_non_nullable
              as String?,
      website: freezed == website
          ? _value.website
          : website // ignore: cast_nullable_to_non_nullable
              as String?,
      enrolledClassIds: null == enrolledClassIds
          ? _value._enrolledClassIds
          : enrolledClassIds // ignore: cast_nullable_to_non_nullable
              as List<String>,
      completedLessonIds: null == completedLessonIds
          ? _value._completedLessonIds
          : completedLessonIds // ignore: cast_nullable_to_non_nullable
              as List<String>,
      completedQuizIds: null == completedQuizIds
          ? _value._completedQuizIds
          : completedQuizIds // ignore: cast_nullable_to_non_nullable
              as List<String>,
      totalPoints: null == totalPoints
          ? _value.totalPoints
          : totalPoints // ignore: cast_nullable_to_non_nullable
              as int,
      achievements: null == achievements
          ? _value._achievements
          : achievements // ignore: cast_nullable_to_non_nullable
              as List<String>,
      isPremium: null == isPremium
          ? _value.isPremium
          : isPremium // ignore: cast_nullable_to_non_nullable
              as bool,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$UserModelImpl extends _UserModel {
  const _$UserModelImpl(
      {required this.id,
      required this.email,
      required this.username,
      this.role = AppConstants.studentRole,
      this.name,
      this.profileImageUrl,
      this.bio,
      this.website,
      final List<String> enrolledClassIds = const [],
      final List<String> completedLessonIds = const [],
      final List<String> completedQuizIds = const [],
      this.totalPoints = 0,
      final List<String> achievements = const [],
      this.isPremium = false,
      this.createdAt,
      this.updatedAt})
      : _enrolledClassIds = enrolledClassIds,
        _completedLessonIds = completedLessonIds,
        _completedQuizIds = completedQuizIds,
        _achievements = achievements,
        super._();

  factory _$UserModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$UserModelImplFromJson(json);

  @override
  final String id;
  @override
  final String email;
  @override
  final String username;
  @override
  @JsonKey()
  final String role;
// 'student', 'educator', 'admin'
  @override
  final String? name;
  @override
  final String? profileImageUrl;
  @override
  final String? bio;
  @override
  final String? website;
  final List<String> _enrolledClassIds;
  @override
  @JsonKey()
  List<String> get enrolledClassIds {
    if (_enrolledClassIds is EqualUnmodifiableListView)
      return _enrolledClassIds;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_enrolledClassIds);
  }

  final List<String> _completedLessonIds;
  @override
  @JsonKey()
  List<String> get completedLessonIds {
    if (_completedLessonIds is EqualUnmodifiableListView)
      return _completedLessonIds;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_completedLessonIds);
  }

  final List<String> _completedQuizIds;
  @override
  @JsonKey()
  List<String> get completedQuizIds {
    if (_completedQuizIds is EqualUnmodifiableListView)
      return _completedQuizIds;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_completedQuizIds);
  }

  @override
  @JsonKey()
  final int totalPoints;
  final List<String> _achievements;
  @override
  @JsonKey()
  List<String> get achievements {
    if (_achievements is EqualUnmodifiableListView) return _achievements;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_achievements);
  }

  @override
  @JsonKey()
  final bool isPremium;
  @override
  final DateTime? createdAt;
  @override
  final DateTime? updatedAt;

  @override
  String toString() {
    return 'UserModel(id: $id, email: $email, username: $username, role: $role, name: $name, profileImageUrl: $profileImageUrl, bio: $bio, website: $website, enrolledClassIds: $enrolledClassIds, completedLessonIds: $completedLessonIds, completedQuizIds: $completedQuizIds, totalPoints: $totalPoints, achievements: $achievements, isPremium: $isPremium, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UserModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.username, username) ||
                other.username == username) &&
            (identical(other.role, role) || other.role == role) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.profileImageUrl, profileImageUrl) ||
                other.profileImageUrl == profileImageUrl) &&
            (identical(other.bio, bio) || other.bio == bio) &&
            (identical(other.website, website) || other.website == website) &&
            const DeepCollectionEquality()
                .equals(other._enrolledClassIds, _enrolledClassIds) &&
            const DeepCollectionEquality()
                .equals(other._completedLessonIds, _completedLessonIds) &&
            const DeepCollectionEquality()
                .equals(other._completedQuizIds, _completedQuizIds) &&
            (identical(other.totalPoints, totalPoints) ||
                other.totalPoints == totalPoints) &&
            const DeepCollectionEquality()
                .equals(other._achievements, _achievements) &&
            (identical(other.isPremium, isPremium) ||
                other.isPremium == isPremium) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      email,
      username,
      role,
      name,
      profileImageUrl,
      bio,
      website,
      const DeepCollectionEquality().hash(_enrolledClassIds),
      const DeepCollectionEquality().hash(_completedLessonIds),
      const DeepCollectionEquality().hash(_completedQuizIds),
      totalPoints,
      const DeepCollectionEquality().hash(_achievements),
      isPremium,
      createdAt,
      updatedAt);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$UserModelImplCopyWith<_$UserModelImpl> get copyWith =>
      __$$UserModelImplCopyWithImpl<_$UserModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$UserModelImplToJson(
      this,
    );
  }
}

abstract class _UserModel extends UserModel {
  const factory _UserModel(
      {required final String id,
      required final String email,
      required final String username,
      final String role,
      final String? name,
      final String? profileImageUrl,
      final String? bio,
      final String? website,
      final List<String> enrolledClassIds,
      final List<String> completedLessonIds,
      final List<String> completedQuizIds,
      final int totalPoints,
      final List<String> achievements,
      final bool isPremium,
      final DateTime? createdAt,
      final DateTime? updatedAt}) = _$UserModelImpl;
  const _UserModel._() : super._();

  factory _UserModel.fromJson(Map<String, dynamic> json) =
      _$UserModelImpl.fromJson;

  @override
  String get id;
  @override
  String get email;
  @override
  String get username;
  @override
  String get role;
  @override // 'student', 'educator', 'admin'
  String? get name;
  @override
  String? get profileImageUrl;
  @override
  String? get bio;
  @override
  String? get website;
  @override
  List<String> get enrolledClassIds;
  @override
  List<String> get completedLessonIds;
  @override
  List<String> get completedQuizIds;
  @override
  int get totalPoints;
  @override
  List<String> get achievements;
  @override
  bool get isPremium;
  @override
  DateTime? get createdAt;
  @override
  DateTime? get updatedAt;
  @override
  @JsonKey(ignore: true)
  _$$UserModelImplCopyWith<_$UserModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
