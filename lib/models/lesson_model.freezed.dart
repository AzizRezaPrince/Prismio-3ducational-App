// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'lesson_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

Lesson _$LessonFromJson(Map<String, dynamic> json) {
  return _Lesson.fromJson(json);
}

/// @nodoc
mixin _$Lesson {
  String get id => throw _privateConstructorUsedError;
  String get title => throw _privateConstructorUsedError;
  String get description => throw _privateConstructorUsedError;
  List<LessonContentBlock> get content => throw _privateConstructorUsedError;
  String? get thumbnailUrl => throw _privateConstructorUsedError;
  String? get videoUrl => throw _privateConstructorUsedError;
  List<String> get categories => throw _privateConstructorUsedError;
  List<String> get tags => throw _privateConstructorUsedError;
  int get durationMinutes => throw _privateConstructorUsedError;
  int get pointsAwarded => throw _privateConstructorUsedError;
  bool get isPremium => throw _privateConstructorUsedError;
  DateTime? get createdAt => throw _privateConstructorUsedError;
  DateTime? get updatedAt => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $LessonCopyWith<Lesson> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $LessonCopyWith<$Res> {
  factory $LessonCopyWith(Lesson value, $Res Function(Lesson) then) =
      _$LessonCopyWithImpl<$Res, Lesson>;
  @useResult
  $Res call(
      {String id,
      String title,
      String description,
      List<LessonContentBlock> content,
      String? thumbnailUrl,
      String? videoUrl,
      List<String> categories,
      List<String> tags,
      int durationMinutes,
      int pointsAwarded,
      bool isPremium,
      DateTime? createdAt,
      DateTime? updatedAt});
}

/// @nodoc
class _$LessonCopyWithImpl<$Res, $Val extends Lesson>
    implements $LessonCopyWith<$Res> {
  _$LessonCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? description = null,
    Object? content = null,
    Object? thumbnailUrl = freezed,
    Object? videoUrl = freezed,
    Object? categories = null,
    Object? tags = null,
    Object? durationMinutes = null,
    Object? pointsAwarded = null,
    Object? isPremium = null,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      description: null == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      content: null == content
          ? _value.content
          : content // ignore: cast_nullable_to_non_nullable
              as List<LessonContentBlock>,
      thumbnailUrl: freezed == thumbnailUrl
          ? _value.thumbnailUrl
          : thumbnailUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      videoUrl: freezed == videoUrl
          ? _value.videoUrl
          : videoUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      categories: null == categories
          ? _value.categories
          : categories // ignore: cast_nullable_to_non_nullable
              as List<String>,
      tags: null == tags
          ? _value.tags
          : tags // ignore: cast_nullable_to_non_nullable
              as List<String>,
      durationMinutes: null == durationMinutes
          ? _value.durationMinutes
          : durationMinutes // ignore: cast_nullable_to_non_nullable
              as int,
      pointsAwarded: null == pointsAwarded
          ? _value.pointsAwarded
          : pointsAwarded // ignore: cast_nullable_to_non_nullable
              as int,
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
abstract class _$$LessonImplCopyWith<$Res> implements $LessonCopyWith<$Res> {
  factory _$$LessonImplCopyWith(
          _$LessonImpl value, $Res Function(_$LessonImpl) then) =
      __$$LessonImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String title,
      String description,
      List<LessonContentBlock> content,
      String? thumbnailUrl,
      String? videoUrl,
      List<String> categories,
      List<String> tags,
      int durationMinutes,
      int pointsAwarded,
      bool isPremium,
      DateTime? createdAt,
      DateTime? updatedAt});
}

/// @nodoc
class __$$LessonImplCopyWithImpl<$Res>
    extends _$LessonCopyWithImpl<$Res, _$LessonImpl>
    implements _$$LessonImplCopyWith<$Res> {
  __$$LessonImplCopyWithImpl(
      _$LessonImpl _value, $Res Function(_$LessonImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? description = null,
    Object? content = null,
    Object? thumbnailUrl = freezed,
    Object? videoUrl = freezed,
    Object? categories = null,
    Object? tags = null,
    Object? durationMinutes = null,
    Object? pointsAwarded = null,
    Object? isPremium = null,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(_$LessonImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      description: null == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      content: null == content
          ? _value._content
          : content // ignore: cast_nullable_to_non_nullable
              as List<LessonContentBlock>,
      thumbnailUrl: freezed == thumbnailUrl
          ? _value.thumbnailUrl
          : thumbnailUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      videoUrl: freezed == videoUrl
          ? _value.videoUrl
          : videoUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      categories: null == categories
          ? _value._categories
          : categories // ignore: cast_nullable_to_non_nullable
              as List<String>,
      tags: null == tags
          ? _value._tags
          : tags // ignore: cast_nullable_to_non_nullable
              as List<String>,
      durationMinutes: null == durationMinutes
          ? _value.durationMinutes
          : durationMinutes // ignore: cast_nullable_to_non_nullable
              as int,
      pointsAwarded: null == pointsAwarded
          ? _value.pointsAwarded
          : pointsAwarded // ignore: cast_nullable_to_non_nullable
              as int,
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
class _$LessonImpl implements _Lesson {
  const _$LessonImpl(
      {required this.id,
      required this.title,
      required this.description,
      final List<LessonContentBlock> content = const [],
      this.thumbnailUrl,
      this.videoUrl,
      final List<String> categories = const [],
      final List<String> tags = const [],
      this.durationMinutes = 0,
      this.pointsAwarded = 0,
      this.isPremium = false,
      this.createdAt,
      this.updatedAt})
      : _content = content,
        _categories = categories,
        _tags = tags;

  factory _$LessonImpl.fromJson(Map<String, dynamic> json) =>
      _$$LessonImplFromJson(json);

  @override
  final String id;
  @override
  final String title;
  @override
  final String description;
  final List<LessonContentBlock> _content;
  @override
  @JsonKey()
  List<LessonContentBlock> get content {
    if (_content is EqualUnmodifiableListView) return _content;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_content);
  }

  @override
  final String? thumbnailUrl;
  @override
  final String? videoUrl;
  final List<String> _categories;
  @override
  @JsonKey()
  List<String> get categories {
    if (_categories is EqualUnmodifiableListView) return _categories;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_categories);
  }

  final List<String> _tags;
  @override
  @JsonKey()
  List<String> get tags {
    if (_tags is EqualUnmodifiableListView) return _tags;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_tags);
  }

  @override
  @JsonKey()
  final int durationMinutes;
  @override
  @JsonKey()
  final int pointsAwarded;
  @override
  @JsonKey()
  final bool isPremium;
  @override
  final DateTime? createdAt;
  @override
  final DateTime? updatedAt;

  @override
  String toString() {
    return 'Lesson(id: $id, title: $title, description: $description, content: $content, thumbnailUrl: $thumbnailUrl, videoUrl: $videoUrl, categories: $categories, tags: $tags, durationMinutes: $durationMinutes, pointsAwarded: $pointsAwarded, isPremium: $isPremium, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LessonImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.description, description) ||
                other.description == description) &&
            const DeepCollectionEquality().equals(other._content, _content) &&
            (identical(other.thumbnailUrl, thumbnailUrl) ||
                other.thumbnailUrl == thumbnailUrl) &&
            (identical(other.videoUrl, videoUrl) ||
                other.videoUrl == videoUrl) &&
            const DeepCollectionEquality()
                .equals(other._categories, _categories) &&
            const DeepCollectionEquality().equals(other._tags, _tags) &&
            (identical(other.durationMinutes, durationMinutes) ||
                other.durationMinutes == durationMinutes) &&
            (identical(other.pointsAwarded, pointsAwarded) ||
                other.pointsAwarded == pointsAwarded) &&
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
      title,
      description,
      const DeepCollectionEquality().hash(_content),
      thumbnailUrl,
      videoUrl,
      const DeepCollectionEquality().hash(_categories),
      const DeepCollectionEquality().hash(_tags),
      durationMinutes,
      pointsAwarded,
      isPremium,
      createdAt,
      updatedAt);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$LessonImplCopyWith<_$LessonImpl> get copyWith =>
      __$$LessonImplCopyWithImpl<_$LessonImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$LessonImplToJson(
      this,
    );
  }
}

abstract class _Lesson implements Lesson {
  const factory _Lesson(
      {required final String id,
      required final String title,
      required final String description,
      final List<LessonContentBlock> content,
      final String? thumbnailUrl,
      final String? videoUrl,
      final List<String> categories,
      final List<String> tags,
      final int durationMinutes,
      final int pointsAwarded,
      final bool isPremium,
      final DateTime? createdAt,
      final DateTime? updatedAt}) = _$LessonImpl;

  factory _Lesson.fromJson(Map<String, dynamic> json) = _$LessonImpl.fromJson;

  @override
  String get id;
  @override
  String get title;
  @override
  String get description;
  @override
  List<LessonContentBlock> get content;
  @override
  String? get thumbnailUrl;
  @override
  String? get videoUrl;
  @override
  List<String> get categories;
  @override
  List<String> get tags;
  @override
  int get durationMinutes;
  @override
  int get pointsAwarded;
  @override
  bool get isPremium;
  @override
  DateTime? get createdAt;
  @override
  DateTime? get updatedAt;
  @override
  @JsonKey(ignore: true)
  _$$LessonImplCopyWith<_$LessonImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

LessonContentBlock _$LessonContentBlockFromJson(Map<String, dynamic> json) {
  return _LessonContentBlock.fromJson(json);
}

/// @nodoc
mixin _$LessonContentBlock {
  LessonContentType get type => throw _privateConstructorUsedError;
  String get value =>
      throw _privateConstructorUsedError; // Text, URL to image/video, 3D model ID
  String? get caption =>
      throw _privateConstructorUsedError; // Optional caption for images/videos/3D models
  String? get markdownContent => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $LessonContentBlockCopyWith<LessonContentBlock> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $LessonContentBlockCopyWith<$Res> {
  factory $LessonContentBlockCopyWith(
          LessonContentBlock value, $Res Function(LessonContentBlock) then) =
      _$LessonContentBlockCopyWithImpl<$Res, LessonContentBlock>;
  @useResult
  $Res call(
      {LessonContentType type,
      String value,
      String? caption,
      String? markdownContent});
}

/// @nodoc
class _$LessonContentBlockCopyWithImpl<$Res, $Val extends LessonContentBlock>
    implements $LessonContentBlockCopyWith<$Res> {
  _$LessonContentBlockCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? type = null,
    Object? value = null,
    Object? caption = freezed,
    Object? markdownContent = freezed,
  }) {
    return _then(_value.copyWith(
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as LessonContentType,
      value: null == value
          ? _value.value
          : value // ignore: cast_nullable_to_non_nullable
              as String,
      caption: freezed == caption
          ? _value.caption
          : caption // ignore: cast_nullable_to_non_nullable
              as String?,
      markdownContent: freezed == markdownContent
          ? _value.markdownContent
          : markdownContent // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$LessonContentBlockImplCopyWith<$Res>
    implements $LessonContentBlockCopyWith<$Res> {
  factory _$$LessonContentBlockImplCopyWith(_$LessonContentBlockImpl value,
          $Res Function(_$LessonContentBlockImpl) then) =
      __$$LessonContentBlockImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {LessonContentType type,
      String value,
      String? caption,
      String? markdownContent});
}

/// @nodoc
class __$$LessonContentBlockImplCopyWithImpl<$Res>
    extends _$LessonContentBlockCopyWithImpl<$Res, _$LessonContentBlockImpl>
    implements _$$LessonContentBlockImplCopyWith<$Res> {
  __$$LessonContentBlockImplCopyWithImpl(_$LessonContentBlockImpl _value,
      $Res Function(_$LessonContentBlockImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? type = null,
    Object? value = null,
    Object? caption = freezed,
    Object? markdownContent = freezed,
  }) {
    return _then(_$LessonContentBlockImpl(
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as LessonContentType,
      value: null == value
          ? _value.value
          : value // ignore: cast_nullable_to_non_nullable
              as String,
      caption: freezed == caption
          ? _value.caption
          : caption // ignore: cast_nullable_to_non_nullable
              as String?,
      markdownContent: freezed == markdownContent
          ? _value.markdownContent
          : markdownContent // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$LessonContentBlockImpl implements _LessonContentBlock {
  const _$LessonContentBlockImpl(
      {required this.type,
      required this.value,
      this.caption,
      this.markdownContent});

  factory _$LessonContentBlockImpl.fromJson(Map<String, dynamic> json) =>
      _$$LessonContentBlockImplFromJson(json);

  @override
  final LessonContentType type;
  @override
  final String value;
// Text, URL to image/video, 3D model ID
  @override
  final String? caption;
// Optional caption for images/videos/3D models
  @override
  final String? markdownContent;

  @override
  String toString() {
    return 'LessonContentBlock(type: $type, value: $value, caption: $caption, markdownContent: $markdownContent)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LessonContentBlockImpl &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.value, value) || other.value == value) &&
            (identical(other.caption, caption) || other.caption == caption) &&
            (identical(other.markdownContent, markdownContent) ||
                other.markdownContent == markdownContent));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, type, value, caption, markdownContent);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$LessonContentBlockImplCopyWith<_$LessonContentBlockImpl> get copyWith =>
      __$$LessonContentBlockImplCopyWithImpl<_$LessonContentBlockImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$LessonContentBlockImplToJson(
      this,
    );
  }
}

abstract class _LessonContentBlock implements LessonContentBlock {
  const factory _LessonContentBlock(
      {required final LessonContentType type,
      required final String value,
      final String? caption,
      final String? markdownContent}) = _$LessonContentBlockImpl;

  factory _LessonContentBlock.fromJson(Map<String, dynamic> json) =
      _$LessonContentBlockImpl.fromJson;

  @override
  LessonContentType get type;
  @override
  String get value;
  @override // Text, URL to image/video, 3D model ID
  String? get caption;
  @override // Optional caption for images/videos/3D models
  String? get markdownContent;
  @override
  @JsonKey(ignore: true)
  _$$LessonContentBlockImplCopyWith<_$LessonContentBlockImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
