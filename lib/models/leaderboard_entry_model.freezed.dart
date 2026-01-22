// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'leaderboard_entry_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

LeaderboardEntry _$LeaderboardEntryFromJson(Map<String, dynamic> json) {
  return _LeaderboardEntry.fromJson(json);
}

/// @nodoc
mixin _$LeaderboardEntry {
  String get id => throw _privateConstructorUsedError; // Typically userId
  String get userId => throw _privateConstructorUsedError;
  String get username => throw _privateConstructorUsedError;
  String get profileImageUrl => throw _privateConstructorUsedError;
  int get totalPoints => throw _privateConstructorUsedError;
  int get rank =>
      throw _privateConstructorUsedError; // Dynamic, calculated on retrieval
  int get lessonsCompleted => throw _privateConstructorUsedError;
  int get quizzesCompleted => throw _privateConstructorUsedError;
  int get achievementsEarned => throw _privateConstructorUsedError;
  DateTime? get lastActivityAt => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $LeaderboardEntryCopyWith<LeaderboardEntry> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $LeaderboardEntryCopyWith<$Res> {
  factory $LeaderboardEntryCopyWith(
          LeaderboardEntry value, $Res Function(LeaderboardEntry) then) =
      _$LeaderboardEntryCopyWithImpl<$Res, LeaderboardEntry>;
  @useResult
  $Res call(
      {String id,
      String userId,
      String username,
      String profileImageUrl,
      int totalPoints,
      int rank,
      int lessonsCompleted,
      int quizzesCompleted,
      int achievementsEarned,
      DateTime? lastActivityAt});
}

/// @nodoc
class _$LeaderboardEntryCopyWithImpl<$Res, $Val extends LeaderboardEntry>
    implements $LeaderboardEntryCopyWith<$Res> {
  _$LeaderboardEntryCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? userId = null,
    Object? username = null,
    Object? profileImageUrl = null,
    Object? totalPoints = null,
    Object? rank = null,
    Object? lessonsCompleted = null,
    Object? quizzesCompleted = null,
    Object? achievementsEarned = null,
    Object? lastActivityAt = freezed,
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
      username: null == username
          ? _value.username
          : username // ignore: cast_nullable_to_non_nullable
              as String,
      profileImageUrl: null == profileImageUrl
          ? _value.profileImageUrl
          : profileImageUrl // ignore: cast_nullable_to_non_nullable
              as String,
      totalPoints: null == totalPoints
          ? _value.totalPoints
          : totalPoints // ignore: cast_nullable_to_non_nullable
              as int,
      rank: null == rank
          ? _value.rank
          : rank // ignore: cast_nullable_to_non_nullable
              as int,
      lessonsCompleted: null == lessonsCompleted
          ? _value.lessonsCompleted
          : lessonsCompleted // ignore: cast_nullable_to_non_nullable
              as int,
      quizzesCompleted: null == quizzesCompleted
          ? _value.quizzesCompleted
          : quizzesCompleted // ignore: cast_nullable_to_non_nullable
              as int,
      achievementsEarned: null == achievementsEarned
          ? _value.achievementsEarned
          : achievementsEarned // ignore: cast_nullable_to_non_nullable
              as int,
      lastActivityAt: freezed == lastActivityAt
          ? _value.lastActivityAt
          : lastActivityAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$LeaderboardEntryImplCopyWith<$Res>
    implements $LeaderboardEntryCopyWith<$Res> {
  factory _$$LeaderboardEntryImplCopyWith(_$LeaderboardEntryImpl value,
          $Res Function(_$LeaderboardEntryImpl) then) =
      __$$LeaderboardEntryImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String userId,
      String username,
      String profileImageUrl,
      int totalPoints,
      int rank,
      int lessonsCompleted,
      int quizzesCompleted,
      int achievementsEarned,
      DateTime? lastActivityAt});
}

/// @nodoc
class __$$LeaderboardEntryImplCopyWithImpl<$Res>
    extends _$LeaderboardEntryCopyWithImpl<$Res, _$LeaderboardEntryImpl>
    implements _$$LeaderboardEntryImplCopyWith<$Res> {
  __$$LeaderboardEntryImplCopyWithImpl(_$LeaderboardEntryImpl _value,
      $Res Function(_$LeaderboardEntryImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? userId = null,
    Object? username = null,
    Object? profileImageUrl = null,
    Object? totalPoints = null,
    Object? rank = null,
    Object? lessonsCompleted = null,
    Object? quizzesCompleted = null,
    Object? achievementsEarned = null,
    Object? lastActivityAt = freezed,
  }) {
    return _then(_$LeaderboardEntryImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      userId: null == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String,
      username: null == username
          ? _value.username
          : username // ignore: cast_nullable_to_non_nullable
              as String,
      profileImageUrl: null == profileImageUrl
          ? _value.profileImageUrl
          : profileImageUrl // ignore: cast_nullable_to_non_nullable
              as String,
      totalPoints: null == totalPoints
          ? _value.totalPoints
          : totalPoints // ignore: cast_nullable_to_non_nullable
              as int,
      rank: null == rank
          ? _value.rank
          : rank // ignore: cast_nullable_to_non_nullable
              as int,
      lessonsCompleted: null == lessonsCompleted
          ? _value.lessonsCompleted
          : lessonsCompleted // ignore: cast_nullable_to_non_nullable
              as int,
      quizzesCompleted: null == quizzesCompleted
          ? _value.quizzesCompleted
          : quizzesCompleted // ignore: cast_nullable_to_non_nullable
              as int,
      achievementsEarned: null == achievementsEarned
          ? _value.achievementsEarned
          : achievementsEarned // ignore: cast_nullable_to_non_nullable
              as int,
      lastActivityAt: freezed == lastActivityAt
          ? _value.lastActivityAt
          : lastActivityAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$LeaderboardEntryImpl implements _LeaderboardEntry {
  const _$LeaderboardEntryImpl(
      {required this.id,
      required this.userId,
      required this.username,
      required this.profileImageUrl,
      required this.totalPoints,
      required this.rank,
      this.lessonsCompleted = 0,
      this.quizzesCompleted = 0,
      this.achievementsEarned = 0,
      this.lastActivityAt});

  factory _$LeaderboardEntryImpl.fromJson(Map<String, dynamic> json) =>
      _$$LeaderboardEntryImplFromJson(json);

  @override
  final String id;
// Typically userId
  @override
  final String userId;
  @override
  final String username;
  @override
  final String profileImageUrl;
  @override
  final int totalPoints;
  @override
  final int rank;
// Dynamic, calculated on retrieval
  @override
  @JsonKey()
  final int lessonsCompleted;
  @override
  @JsonKey()
  final int quizzesCompleted;
  @override
  @JsonKey()
  final int achievementsEarned;
  @override
  final DateTime? lastActivityAt;

  @override
  String toString() {
    return 'LeaderboardEntry(id: $id, userId: $userId, username: $username, profileImageUrl: $profileImageUrl, totalPoints: $totalPoints, rank: $rank, lessonsCompleted: $lessonsCompleted, quizzesCompleted: $quizzesCompleted, achievementsEarned: $achievementsEarned, lastActivityAt: $lastActivityAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LeaderboardEntryImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.username, username) ||
                other.username == username) &&
            (identical(other.profileImageUrl, profileImageUrl) ||
                other.profileImageUrl == profileImageUrl) &&
            (identical(other.totalPoints, totalPoints) ||
                other.totalPoints == totalPoints) &&
            (identical(other.rank, rank) || other.rank == rank) &&
            (identical(other.lessonsCompleted, lessonsCompleted) ||
                other.lessonsCompleted == lessonsCompleted) &&
            (identical(other.quizzesCompleted, quizzesCompleted) ||
                other.quizzesCompleted == quizzesCompleted) &&
            (identical(other.achievementsEarned, achievementsEarned) ||
                other.achievementsEarned == achievementsEarned) &&
            (identical(other.lastActivityAt, lastActivityAt) ||
                other.lastActivityAt == lastActivityAt));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      userId,
      username,
      profileImageUrl,
      totalPoints,
      rank,
      lessonsCompleted,
      quizzesCompleted,
      achievementsEarned,
      lastActivityAt);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$LeaderboardEntryImplCopyWith<_$LeaderboardEntryImpl> get copyWith =>
      __$$LeaderboardEntryImplCopyWithImpl<_$LeaderboardEntryImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$LeaderboardEntryImplToJson(
      this,
    );
  }
}

abstract class _LeaderboardEntry implements LeaderboardEntry {
  const factory _LeaderboardEntry(
      {required final String id,
      required final String userId,
      required final String username,
      required final String profileImageUrl,
      required final int totalPoints,
      required final int rank,
      final int lessonsCompleted,
      final int quizzesCompleted,
      final int achievementsEarned,
      final DateTime? lastActivityAt}) = _$LeaderboardEntryImpl;

  factory _LeaderboardEntry.fromJson(Map<String, dynamic> json) =
      _$LeaderboardEntryImpl.fromJson;

  @override
  String get id;
  @override // Typically userId
  String get userId;
  @override
  String get username;
  @override
  String get profileImageUrl;
  @override
  int get totalPoints;
  @override
  int get rank;
  @override // Dynamic, calculated on retrieval
  int get lessonsCompleted;
  @override
  int get quizzesCompleted;
  @override
  int get achievementsEarned;
  @override
  DateTime? get lastActivityAt;
  @override
  @JsonKey(ignore: true)
  _$$LeaderboardEntryImplCopyWith<_$LeaderboardEntryImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
