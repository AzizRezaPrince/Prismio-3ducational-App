// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'learning_path_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

LearningPath _$LearningPathFromJson(Map<String, dynamic> json) {
  return _LearningPath.fromJson(json);
}

/// @nodoc
mixin _$LearningPath {
  String get id => throw _privateConstructorUsedError;
  String get title => throw _privateConstructorUsedError;
  String get description => throw _privateConstructorUsedError;
  List<LearningPathContent> get content =>
      throw _privateConstructorUsedError; // Ordered list of lessons/quizzes
  String? get thumbnailUrl => throw _privateConstructorUsedError;
  List<String> get categories => throw _privateConstructorUsedError;
  List<String> get tags => throw _privateConstructorUsedError;
  bool get isPremium => throw _privateConstructorUsedError;
  int get pointsAwarded => throw _privateConstructorUsedError;
  DateTime? get createdAt => throw _privateConstructorUsedError;
  DateTime? get updatedAt => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $LearningPathCopyWith<LearningPath> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $LearningPathCopyWith<$Res> {
  factory $LearningPathCopyWith(
          LearningPath value, $Res Function(LearningPath) then) =
      _$LearningPathCopyWithImpl<$Res, LearningPath>;
  @useResult
  $Res call(
      {String id,
      String title,
      String description,
      List<LearningPathContent> content,
      String? thumbnailUrl,
      List<String> categories,
      List<String> tags,
      bool isPremium,
      int pointsAwarded,
      DateTime? createdAt,
      DateTime? updatedAt});
}

/// @nodoc
class _$LearningPathCopyWithImpl<$Res, $Val extends LearningPath>
    implements $LearningPathCopyWith<$Res> {
  _$LearningPathCopyWithImpl(this._value, this._then);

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
    Object? categories = null,
    Object? tags = null,
    Object? isPremium = null,
    Object? pointsAwarded = null,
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
              as List<LearningPathContent>,
      thumbnailUrl: freezed == thumbnailUrl
          ? _value.thumbnailUrl
          : thumbnailUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      categories: null == categories
          ? _value.categories
          : categories // ignore: cast_nullable_to_non_nullable
              as List<String>,
      tags: null == tags
          ? _value.tags
          : tags // ignore: cast_nullable_to_non_nullable
              as List<String>,
      isPremium: null == isPremium
          ? _value.isPremium
          : isPremium // ignore: cast_nullable_to_non_nullable
              as bool,
      pointsAwarded: null == pointsAwarded
          ? _value.pointsAwarded
          : pointsAwarded // ignore: cast_nullable_to_non_nullable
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
abstract class _$$LearningPathImplCopyWith<$Res>
    implements $LearningPathCopyWith<$Res> {
  factory _$$LearningPathImplCopyWith(
          _$LearningPathImpl value, $Res Function(_$LearningPathImpl) then) =
      __$$LearningPathImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String title,
      String description,
      List<LearningPathContent> content,
      String? thumbnailUrl,
      List<String> categories,
      List<String> tags,
      bool isPremium,
      int pointsAwarded,
      DateTime? createdAt,
      DateTime? updatedAt});
}

/// @nodoc
class __$$LearningPathImplCopyWithImpl<$Res>
    extends _$LearningPathCopyWithImpl<$Res, _$LearningPathImpl>
    implements _$$LearningPathImplCopyWith<$Res> {
  __$$LearningPathImplCopyWithImpl(
      _$LearningPathImpl _value, $Res Function(_$LearningPathImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? description = null,
    Object? content = null,
    Object? thumbnailUrl = freezed,
    Object? categories = null,
    Object? tags = null,
    Object? isPremium = null,
    Object? pointsAwarded = null,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(_$LearningPathImpl(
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
              as List<LearningPathContent>,
      thumbnailUrl: freezed == thumbnailUrl
          ? _value.thumbnailUrl
          : thumbnailUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      categories: null == categories
          ? _value._categories
          : categories // ignore: cast_nullable_to_non_nullable
              as List<String>,
      tags: null == tags
          ? _value._tags
          : tags // ignore: cast_nullable_to_non_nullable
              as List<String>,
      isPremium: null == isPremium
          ? _value.isPremium
          : isPremium // ignore: cast_nullable_to_non_nullable
              as bool,
      pointsAwarded: null == pointsAwarded
          ? _value.pointsAwarded
          : pointsAwarded // ignore: cast_nullable_to_non_nullable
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
class _$LearningPathImpl implements _LearningPath {
  const _$LearningPathImpl(
      {required this.id,
      required this.title,
      required this.description,
      required final List<LearningPathContent> content,
      this.thumbnailUrl,
      final List<String> categories = const [],
      final List<String> tags = const [],
      this.isPremium = false,
      this.pointsAwarded = 0,
      this.createdAt,
      this.updatedAt})
      : _content = content,
        _categories = categories,
        _tags = tags;

  factory _$LearningPathImpl.fromJson(Map<String, dynamic> json) =>
      _$$LearningPathImplFromJson(json);

  @override
  final String id;
  @override
  final String title;
  @override
  final String description;
  final List<LearningPathContent> _content;
  @override
  List<LearningPathContent> get content {
    if (_content is EqualUnmodifiableListView) return _content;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_content);
  }

// Ordered list of lessons/quizzes
  @override
  final String? thumbnailUrl;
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
  final bool isPremium;
  @override
  @JsonKey()
  final int pointsAwarded;
  @override
  final DateTime? createdAt;
  @override
  final DateTime? updatedAt;

  @override
  String toString() {
    return 'LearningPath(id: $id, title: $title, description: $description, content: $content, thumbnailUrl: $thumbnailUrl, categories: $categories, tags: $tags, isPremium: $isPremium, pointsAwarded: $pointsAwarded, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LearningPathImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.description, description) ||
                other.description == description) &&
            const DeepCollectionEquality().equals(other._content, _content) &&
            (identical(other.thumbnailUrl, thumbnailUrl) ||
                other.thumbnailUrl == thumbnailUrl) &&
            const DeepCollectionEquality()
                .equals(other._categories, _categories) &&
            const DeepCollectionEquality().equals(other._tags, _tags) &&
            (identical(other.isPremium, isPremium) ||
                other.isPremium == isPremium) &&
            (identical(other.pointsAwarded, pointsAwarded) ||
                other.pointsAwarded == pointsAwarded) &&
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
      const DeepCollectionEquality().hash(_categories),
      const DeepCollectionEquality().hash(_tags),
      isPremium,
      pointsAwarded,
      createdAt,
      updatedAt);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$LearningPathImplCopyWith<_$LearningPathImpl> get copyWith =>
      __$$LearningPathImplCopyWithImpl<_$LearningPathImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$LearningPathImplToJson(
      this,
    );
  }
}

abstract class _LearningPath implements LearningPath {
  const factory _LearningPath(
      {required final String id,
      required final String title,
      required final String description,
      required final List<LearningPathContent> content,
      final String? thumbnailUrl,
      final List<String> categories,
      final List<String> tags,
      final bool isPremium,
      final int pointsAwarded,
      final DateTime? createdAt,
      final DateTime? updatedAt}) = _$LearningPathImpl;

  factory _LearningPath.fromJson(Map<String, dynamic> json) =
      _$LearningPathImpl.fromJson;

  @override
  String get id;
  @override
  String get title;
  @override
  String get description;
  @override
  List<LearningPathContent> get content;
  @override // Ordered list of lessons/quizzes
  String? get thumbnailUrl;
  @override
  List<String> get categories;
  @override
  List<String> get tags;
  @override
  bool get isPremium;
  @override
  int get pointsAwarded;
  @override
  DateTime? get createdAt;
  @override
  DateTime? get updatedAt;
  @override
  @JsonKey(ignore: true)
  _$$LearningPathImplCopyWith<_$LearningPathImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

LearningPathContent _$LearningPathContentFromJson(Map<String, dynamic> json) {
  return _LearningPathContent.fromJson(json);
}

/// @nodoc
mixin _$LearningPathContent {
  String get contentId =>
      throw _privateConstructorUsedError; // ID of the lesson or quiz
  LearningPathContentType get contentType => throw _privateConstructorUsedError;
  int get order => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $LearningPathContentCopyWith<LearningPathContent> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $LearningPathContentCopyWith<$Res> {
  factory $LearningPathContentCopyWith(
          LearningPathContent value, $Res Function(LearningPathContent) then) =
      _$LearningPathContentCopyWithImpl<$Res, LearningPathContent>;
  @useResult
  $Res call({String contentId, LearningPathContentType contentType, int order});
}

/// @nodoc
class _$LearningPathContentCopyWithImpl<$Res, $Val extends LearningPathContent>
    implements $LearningPathContentCopyWith<$Res> {
  _$LearningPathContentCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? contentId = null,
    Object? contentType = null,
    Object? order = null,
  }) {
    return _then(_value.copyWith(
      contentId: null == contentId
          ? _value.contentId
          : contentId // ignore: cast_nullable_to_non_nullable
              as String,
      contentType: null == contentType
          ? _value.contentType
          : contentType // ignore: cast_nullable_to_non_nullable
              as LearningPathContentType,
      order: null == order
          ? _value.order
          : order // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$LearningPathContentImplCopyWith<$Res>
    implements $LearningPathContentCopyWith<$Res> {
  factory _$$LearningPathContentImplCopyWith(_$LearningPathContentImpl value,
          $Res Function(_$LearningPathContentImpl) then) =
      __$$LearningPathContentImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String contentId, LearningPathContentType contentType, int order});
}

/// @nodoc
class __$$LearningPathContentImplCopyWithImpl<$Res>
    extends _$LearningPathContentCopyWithImpl<$Res, _$LearningPathContentImpl>
    implements _$$LearningPathContentImplCopyWith<$Res> {
  __$$LearningPathContentImplCopyWithImpl(_$LearningPathContentImpl _value,
      $Res Function(_$LearningPathContentImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? contentId = null,
    Object? contentType = null,
    Object? order = null,
  }) {
    return _then(_$LearningPathContentImpl(
      contentId: null == contentId
          ? _value.contentId
          : contentId // ignore: cast_nullable_to_non_nullable
              as String,
      contentType: null == contentType
          ? _value.contentType
          : contentType // ignore: cast_nullable_to_non_nullable
              as LearningPathContentType,
      order: null == order
          ? _value.order
          : order // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$LearningPathContentImpl implements _LearningPathContent {
  const _$LearningPathContentImpl(
      {required this.contentId,
      required this.contentType,
      required this.order});

  factory _$LearningPathContentImpl.fromJson(Map<String, dynamic> json) =>
      _$$LearningPathContentImplFromJson(json);

  @override
  final String contentId;
// ID of the lesson or quiz
  @override
  final LearningPathContentType contentType;
  @override
  final int order;

  @override
  String toString() {
    return 'LearningPathContent(contentId: $contentId, contentType: $contentType, order: $order)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LearningPathContentImpl &&
            (identical(other.contentId, contentId) ||
                other.contentId == contentId) &&
            (identical(other.contentType, contentType) ||
                other.contentType == contentType) &&
            (identical(other.order, order) || other.order == order));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, contentId, contentType, order);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$LearningPathContentImplCopyWith<_$LearningPathContentImpl> get copyWith =>
      __$$LearningPathContentImplCopyWithImpl<_$LearningPathContentImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$LearningPathContentImplToJson(
      this,
    );
  }
}

abstract class _LearningPathContent implements LearningPathContent {
  const factory _LearningPathContent(
      {required final String contentId,
      required final LearningPathContentType contentType,
      required final int order}) = _$LearningPathContentImpl;

  factory _LearningPathContent.fromJson(Map<String, dynamic> json) =
      _$LearningPathContentImpl.fromJson;

  @override
  String get contentId;
  @override // ID of the lesson or quiz
  LearningPathContentType get contentType;
  @override
  int get order;
  @override
  @JsonKey(ignore: true)
  _$$LearningPathContentImplCopyWith<_$LearningPathContentImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
