// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'class_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

ClassModel _$ClassModelFromJson(Map<String, dynamic> json) {
  return _ClassModel.fromJson(json);
}

/// @nodoc
mixin _$ClassModel {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String get description => throw _privateConstructorUsedError;
  String get educatorId =>
      throw _privateConstructorUsedError; // User ID of the educator
  List<String> get studentIds =>
      throw _privateConstructorUsedError; // List of User IDs enrolled in the class
  List<String> get assignedLessonIds => throw _privateConstructorUsedError;
  List<String> get assignedQuizIds => throw _privateConstructorUsedError;
  List<String> get learningPathIds => throw _privateConstructorUsedError;
  String? get classImageUrl => throw _privateConstructorUsedError;
  DateTime? get createdAt => throw _privateConstructorUsedError;
  DateTime? get updatedAt => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $ClassModelCopyWith<ClassModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ClassModelCopyWith<$Res> {
  factory $ClassModelCopyWith(
          ClassModel value, $Res Function(ClassModel) then) =
      _$ClassModelCopyWithImpl<$Res, ClassModel>;
  @useResult
  $Res call(
      {String id,
      String name,
      String description,
      String educatorId,
      List<String> studentIds,
      List<String> assignedLessonIds,
      List<String> assignedQuizIds,
      List<String> learningPathIds,
      String? classImageUrl,
      DateTime? createdAt,
      DateTime? updatedAt});
}

/// @nodoc
class _$ClassModelCopyWithImpl<$Res, $Val extends ClassModel>
    implements $ClassModelCopyWith<$Res> {
  _$ClassModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? description = null,
    Object? educatorId = null,
    Object? studentIds = null,
    Object? assignedLessonIds = null,
    Object? assignedQuizIds = null,
    Object? learningPathIds = null,
    Object? classImageUrl = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      description: null == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      educatorId: null == educatorId
          ? _value.educatorId
          : educatorId // ignore: cast_nullable_to_non_nullable
              as String,
      studentIds: null == studentIds
          ? _value.studentIds
          : studentIds // ignore: cast_nullable_to_non_nullable
              as List<String>,
      assignedLessonIds: null == assignedLessonIds
          ? _value.assignedLessonIds
          : assignedLessonIds // ignore: cast_nullable_to_non_nullable
              as List<String>,
      assignedQuizIds: null == assignedQuizIds
          ? _value.assignedQuizIds
          : assignedQuizIds // ignore: cast_nullable_to_non_nullable
              as List<String>,
      learningPathIds: null == learningPathIds
          ? _value.learningPathIds
          : learningPathIds // ignore: cast_nullable_to_non_nullable
              as List<String>,
      classImageUrl: freezed == classImageUrl
          ? _value.classImageUrl
          : classImageUrl // ignore: cast_nullable_to_non_nullable
              as String?,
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
abstract class _$$ClassModelImplCopyWith<$Res>
    implements $ClassModelCopyWith<$Res> {
  factory _$$ClassModelImplCopyWith(
          _$ClassModelImpl value, $Res Function(_$ClassModelImpl) then) =
      __$$ClassModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String name,
      String description,
      String educatorId,
      List<String> studentIds,
      List<String> assignedLessonIds,
      List<String> assignedQuizIds,
      List<String> learningPathIds,
      String? classImageUrl,
      DateTime? createdAt,
      DateTime? updatedAt});
}

/// @nodoc
class __$$ClassModelImplCopyWithImpl<$Res>
    extends _$ClassModelCopyWithImpl<$Res, _$ClassModelImpl>
    implements _$$ClassModelImplCopyWith<$Res> {
  __$$ClassModelImplCopyWithImpl(
      _$ClassModelImpl _value, $Res Function(_$ClassModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? description = null,
    Object? educatorId = null,
    Object? studentIds = null,
    Object? assignedLessonIds = null,
    Object? assignedQuizIds = null,
    Object? learningPathIds = null,
    Object? classImageUrl = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(_$ClassModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      description: null == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      educatorId: null == educatorId
          ? _value.educatorId
          : educatorId // ignore: cast_nullable_to_non_nullable
              as String,
      studentIds: null == studentIds
          ? _value._studentIds
          : studentIds // ignore: cast_nullable_to_non_nullable
              as List<String>,
      assignedLessonIds: null == assignedLessonIds
          ? _value._assignedLessonIds
          : assignedLessonIds // ignore: cast_nullable_to_non_nullable
              as List<String>,
      assignedQuizIds: null == assignedQuizIds
          ? _value._assignedQuizIds
          : assignedQuizIds // ignore: cast_nullable_to_non_nullable
              as List<String>,
      learningPathIds: null == learningPathIds
          ? _value._learningPathIds
          : learningPathIds // ignore: cast_nullable_to_non_nullable
              as List<String>,
      classImageUrl: freezed == classImageUrl
          ? _value.classImageUrl
          : classImageUrl // ignore: cast_nullable_to_non_nullable
              as String?,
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
class _$ClassModelImpl implements _ClassModel {
  const _$ClassModelImpl(
      {required this.id,
      required this.name,
      required this.description,
      required this.educatorId,
      final List<String> studentIds = const [],
      final List<String> assignedLessonIds = const [],
      final List<String> assignedQuizIds = const [],
      final List<String> learningPathIds = const [],
      this.classImageUrl,
      this.createdAt,
      this.updatedAt})
      : _studentIds = studentIds,
        _assignedLessonIds = assignedLessonIds,
        _assignedQuizIds = assignedQuizIds,
        _learningPathIds = learningPathIds;

  factory _$ClassModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$ClassModelImplFromJson(json);

  @override
  final String id;
  @override
  final String name;
  @override
  final String description;
  @override
  final String educatorId;
// User ID of the educator
  final List<String> _studentIds;
// User ID of the educator
  @override
  @JsonKey()
  List<String> get studentIds {
    if (_studentIds is EqualUnmodifiableListView) return _studentIds;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_studentIds);
  }

// List of User IDs enrolled in the class
  final List<String> _assignedLessonIds;
// List of User IDs enrolled in the class
  @override
  @JsonKey()
  List<String> get assignedLessonIds {
    if (_assignedLessonIds is EqualUnmodifiableListView)
      return _assignedLessonIds;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_assignedLessonIds);
  }

  final List<String> _assignedQuizIds;
  @override
  @JsonKey()
  List<String> get assignedQuizIds {
    if (_assignedQuizIds is EqualUnmodifiableListView) return _assignedQuizIds;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_assignedQuizIds);
  }

  final List<String> _learningPathIds;
  @override
  @JsonKey()
  List<String> get learningPathIds {
    if (_learningPathIds is EqualUnmodifiableListView) return _learningPathIds;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_learningPathIds);
  }

  @override
  final String? classImageUrl;
  @override
  final DateTime? createdAt;
  @override
  final DateTime? updatedAt;

  @override
  String toString() {
    return 'ClassModel(id: $id, name: $name, description: $description, educatorId: $educatorId, studentIds: $studentIds, assignedLessonIds: $assignedLessonIds, assignedQuizIds: $assignedQuizIds, learningPathIds: $learningPathIds, classImageUrl: $classImageUrl, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ClassModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.educatorId, educatorId) ||
                other.educatorId == educatorId) &&
            const DeepCollectionEquality()
                .equals(other._studentIds, _studentIds) &&
            const DeepCollectionEquality()
                .equals(other._assignedLessonIds, _assignedLessonIds) &&
            const DeepCollectionEquality()
                .equals(other._assignedQuizIds, _assignedQuizIds) &&
            const DeepCollectionEquality()
                .equals(other._learningPathIds, _learningPathIds) &&
            (identical(other.classImageUrl, classImageUrl) ||
                other.classImageUrl == classImageUrl) &&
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
      name,
      description,
      educatorId,
      const DeepCollectionEquality().hash(_studentIds),
      const DeepCollectionEquality().hash(_assignedLessonIds),
      const DeepCollectionEquality().hash(_assignedQuizIds),
      const DeepCollectionEquality().hash(_learningPathIds),
      classImageUrl,
      createdAt,
      updatedAt);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ClassModelImplCopyWith<_$ClassModelImpl> get copyWith =>
      __$$ClassModelImplCopyWithImpl<_$ClassModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ClassModelImplToJson(
      this,
    );
  }
}

abstract class _ClassModel implements ClassModel {
  const factory _ClassModel(
      {required final String id,
      required final String name,
      required final String description,
      required final String educatorId,
      final List<String> studentIds,
      final List<String> assignedLessonIds,
      final List<String> assignedQuizIds,
      final List<String> learningPathIds,
      final String? classImageUrl,
      final DateTime? createdAt,
      final DateTime? updatedAt}) = _$ClassModelImpl;

  factory _ClassModel.fromJson(Map<String, dynamic> json) =
      _$ClassModelImpl.fromJson;

  @override
  String get id;
  @override
  String get name;
  @override
  String get description;
  @override
  String get educatorId;
  @override // User ID of the educator
  List<String> get studentIds;
  @override // List of User IDs enrolled in the class
  List<String> get assignedLessonIds;
  @override
  List<String> get assignedQuizIds;
  @override
  List<String> get learningPathIds;
  @override
  String? get classImageUrl;
  @override
  DateTime? get createdAt;
  @override
  DateTime? get updatedAt;
  @override
  @JsonKey(ignore: true)
  _$$ClassModelImplCopyWith<_$ClassModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
