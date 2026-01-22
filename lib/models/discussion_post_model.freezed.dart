// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'discussion_post_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

DiscussionPost _$DiscussionPostFromJson(Map<String, dynamic> json) {
  return _DiscussionPost.fromJson(json);
}

/// @nodoc
mixin _$DiscussionPost {
  String get id => throw _privateConstructorUsedError;
  String get topicId => throw _privateConstructorUsedError;
  String get creatorId => throw _privateConstructorUsedError;
  String get content => throw _privateConstructorUsedError;
  String? get parentPostId => throw _privateConstructorUsedError; // For replies
  int get likeCount => throw _privateConstructorUsedError;
  int get replyCount => throw _privateConstructorUsedError;
  DateTime? get createdAt => throw _privateConstructorUsedError;
  DateTime? get updatedAt => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $DiscussionPostCopyWith<DiscussionPost> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DiscussionPostCopyWith<$Res> {
  factory $DiscussionPostCopyWith(
          DiscussionPost value, $Res Function(DiscussionPost) then) =
      _$DiscussionPostCopyWithImpl<$Res, DiscussionPost>;
  @useResult
  $Res call(
      {String id,
      String topicId,
      String creatorId,
      String content,
      String? parentPostId,
      int likeCount,
      int replyCount,
      DateTime? createdAt,
      DateTime? updatedAt});
}

/// @nodoc
class _$DiscussionPostCopyWithImpl<$Res, $Val extends DiscussionPost>
    implements $DiscussionPostCopyWith<$Res> {
  _$DiscussionPostCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? topicId = null,
    Object? creatorId = null,
    Object? content = null,
    Object? parentPostId = freezed,
    Object? likeCount = null,
    Object? replyCount = null,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      topicId: null == topicId
          ? _value.topicId
          : topicId // ignore: cast_nullable_to_non_nullable
              as String,
      creatorId: null == creatorId
          ? _value.creatorId
          : creatorId // ignore: cast_nullable_to_non_nullable
              as String,
      content: null == content
          ? _value.content
          : content // ignore: cast_nullable_to_non_nullable
              as String,
      parentPostId: freezed == parentPostId
          ? _value.parentPostId
          : parentPostId // ignore: cast_nullable_to_non_nullable
              as String?,
      likeCount: null == likeCount
          ? _value.likeCount
          : likeCount // ignore: cast_nullable_to_non_nullable
              as int,
      replyCount: null == replyCount
          ? _value.replyCount
          : replyCount // ignore: cast_nullable_to_non_nullable
              as int,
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
abstract class _$$DiscussionPostImplCopyWith<$Res>
    implements $DiscussionPostCopyWith<$Res> {
  factory _$$DiscussionPostImplCopyWith(_$DiscussionPostImpl value,
          $Res Function(_$DiscussionPostImpl) then) =
      __$$DiscussionPostImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String topicId,
      String creatorId,
      String content,
      String? parentPostId,
      int likeCount,
      int replyCount,
      DateTime? createdAt,
      DateTime? updatedAt});
}

/// @nodoc
class __$$DiscussionPostImplCopyWithImpl<$Res>
    extends _$DiscussionPostCopyWithImpl<$Res, _$DiscussionPostImpl>
    implements _$$DiscussionPostImplCopyWith<$Res> {
  __$$DiscussionPostImplCopyWithImpl(
      _$DiscussionPostImpl _value, $Res Function(_$DiscussionPostImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? topicId = null,
    Object? creatorId = null,
    Object? content = null,
    Object? parentPostId = freezed,
    Object? likeCount = null,
    Object? replyCount = null,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(_$DiscussionPostImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      topicId: null == topicId
          ? _value.topicId
          : topicId // ignore: cast_nullable_to_non_nullable
              as String,
      creatorId: null == creatorId
          ? _value.creatorId
          : creatorId // ignore: cast_nullable_to_non_nullable
              as String,
      content: null == content
          ? _value.content
          : content // ignore: cast_nullable_to_non_nullable
              as String,
      parentPostId: freezed == parentPostId
          ? _value.parentPostId
          : parentPostId // ignore: cast_nullable_to_non_nullable
              as String?,
      likeCount: null == likeCount
          ? _value.likeCount
          : likeCount // ignore: cast_nullable_to_non_nullable
              as int,
      replyCount: null == replyCount
          ? _value.replyCount
          : replyCount // ignore: cast_nullable_to_non_nullable
              as int,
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
class _$DiscussionPostImpl implements _DiscussionPost {
  const _$DiscussionPostImpl(
      {required this.id,
      required this.topicId,
      required this.creatorId,
      required this.content,
      this.parentPostId,
      this.likeCount = 0,
      this.replyCount = 0,
      this.createdAt,
      this.updatedAt});

  factory _$DiscussionPostImpl.fromJson(Map<String, dynamic> json) =>
      _$$DiscussionPostImplFromJson(json);

  @override
  final String id;
  @override
  final String topicId;
  @override
  final String creatorId;
  @override
  final String content;
  @override
  final String? parentPostId;
// For replies
  @override
  @JsonKey()
  final int likeCount;
  @override
  @JsonKey()
  final int replyCount;
  @override
  final DateTime? createdAt;
  @override
  final DateTime? updatedAt;

  @override
  String toString() {
    return 'DiscussionPost(id: $id, topicId: $topicId, creatorId: $creatorId, content: $content, parentPostId: $parentPostId, likeCount: $likeCount, replyCount: $replyCount, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DiscussionPostImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.topicId, topicId) || other.topicId == topicId) &&
            (identical(other.creatorId, creatorId) ||
                other.creatorId == creatorId) &&
            (identical(other.content, content) || other.content == content) &&
            (identical(other.parentPostId, parentPostId) ||
                other.parentPostId == parentPostId) &&
            (identical(other.likeCount, likeCount) ||
                other.likeCount == likeCount) &&
            (identical(other.replyCount, replyCount) ||
                other.replyCount == replyCount) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, id, topicId, creatorId, content,
      parentPostId, likeCount, replyCount, createdAt, updatedAt);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$DiscussionPostImplCopyWith<_$DiscussionPostImpl> get copyWith =>
      __$$DiscussionPostImplCopyWithImpl<_$DiscussionPostImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$DiscussionPostImplToJson(
      this,
    );
  }
}

abstract class _DiscussionPost implements DiscussionPost {
  const factory _DiscussionPost(
      {required final String id,
      required final String topicId,
      required final String creatorId,
      required final String content,
      final String? parentPostId,
      final int likeCount,
      final int replyCount,
      final DateTime? createdAt,
      final DateTime? updatedAt}) = _$DiscussionPostImpl;

  factory _DiscussionPost.fromJson(Map<String, dynamic> json) =
      _$DiscussionPostImpl.fromJson;

  @override
  String get id;
  @override
  String get topicId;
  @override
  String get creatorId;
  @override
  String get content;
  @override
  String? get parentPostId;
  @override // For replies
  int get likeCount;
  @override
  int get replyCount;
  @override
  DateTime? get createdAt;
  @override
  DateTime? get updatedAt;
  @override
  @JsonKey(ignore: true)
  _$$DiscussionPostImplCopyWith<_$DiscussionPostImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
