// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'offline_data_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

OfflineDataEntry _$OfflineDataEntryFromJson(Map<String, dynamic> json) {
  return _OfflineDataEntry.fromJson(json);
}

/// @nodoc
mixin _$OfflineDataEntry {
  String get contentId => throw _privateConstructorUsedError;
  OfflineContentType get contentType => throw _privateConstructorUsedError;
  String get title => throw _privateConstructorUsedError;
  DateTime get downloadedAt => throw _privateConstructorUsedError;
  List<OfflineFileRef> get localFileRefs =>
      throw _privateConstructorUsedError; // List of files associated with this content
  int get sizeBytes => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $OfflineDataEntryCopyWith<OfflineDataEntry> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $OfflineDataEntryCopyWith<$Res> {
  factory $OfflineDataEntryCopyWith(
          OfflineDataEntry value, $Res Function(OfflineDataEntry) then) =
      _$OfflineDataEntryCopyWithImpl<$Res, OfflineDataEntry>;
  @useResult
  $Res call(
      {String contentId,
      OfflineContentType contentType,
      String title,
      DateTime downloadedAt,
      List<OfflineFileRef> localFileRefs,
      int sizeBytes});
}

/// @nodoc
class _$OfflineDataEntryCopyWithImpl<$Res, $Val extends OfflineDataEntry>
    implements $OfflineDataEntryCopyWith<$Res> {
  _$OfflineDataEntryCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? contentId = null,
    Object? contentType = null,
    Object? title = null,
    Object? downloadedAt = null,
    Object? localFileRefs = null,
    Object? sizeBytes = null,
  }) {
    return _then(_value.copyWith(
      contentId: null == contentId
          ? _value.contentId
          : contentId // ignore: cast_nullable_to_non_nullable
              as String,
      contentType: null == contentType
          ? _value.contentType
          : contentType // ignore: cast_nullable_to_non_nullable
              as OfflineContentType,
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      downloadedAt: null == downloadedAt
          ? _value.downloadedAt
          : downloadedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      localFileRefs: null == localFileRefs
          ? _value.localFileRefs
          : localFileRefs // ignore: cast_nullable_to_non_nullable
              as List<OfflineFileRef>,
      sizeBytes: null == sizeBytes
          ? _value.sizeBytes
          : sizeBytes // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$OfflineDataEntryImplCopyWith<$Res>
    implements $OfflineDataEntryCopyWith<$Res> {
  factory _$$OfflineDataEntryImplCopyWith(_$OfflineDataEntryImpl value,
          $Res Function(_$OfflineDataEntryImpl) then) =
      __$$OfflineDataEntryImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String contentId,
      OfflineContentType contentType,
      String title,
      DateTime downloadedAt,
      List<OfflineFileRef> localFileRefs,
      int sizeBytes});
}

/// @nodoc
class __$$OfflineDataEntryImplCopyWithImpl<$Res>
    extends _$OfflineDataEntryCopyWithImpl<$Res, _$OfflineDataEntryImpl>
    implements _$$OfflineDataEntryImplCopyWith<$Res> {
  __$$OfflineDataEntryImplCopyWithImpl(_$OfflineDataEntryImpl _value,
      $Res Function(_$OfflineDataEntryImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? contentId = null,
    Object? contentType = null,
    Object? title = null,
    Object? downloadedAt = null,
    Object? localFileRefs = null,
    Object? sizeBytes = null,
  }) {
    return _then(_$OfflineDataEntryImpl(
      contentId: null == contentId
          ? _value.contentId
          : contentId // ignore: cast_nullable_to_non_nullable
              as String,
      contentType: null == contentType
          ? _value.contentType
          : contentType // ignore: cast_nullable_to_non_nullable
              as OfflineContentType,
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      downloadedAt: null == downloadedAt
          ? _value.downloadedAt
          : downloadedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      localFileRefs: null == localFileRefs
          ? _value._localFileRefs
          : localFileRefs // ignore: cast_nullable_to_non_nullable
              as List<OfflineFileRef>,
      sizeBytes: null == sizeBytes
          ? _value.sizeBytes
          : sizeBytes // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$OfflineDataEntryImpl implements _OfflineDataEntry {
  const _$OfflineDataEntryImpl(
      {required this.contentId,
      required this.contentType,
      required this.title,
      required this.downloadedAt,
      final List<OfflineFileRef> localFileRefs = const [],
      this.sizeBytes = 0})
      : _localFileRefs = localFileRefs;

  factory _$OfflineDataEntryImpl.fromJson(Map<String, dynamic> json) =>
      _$$OfflineDataEntryImplFromJson(json);

  @override
  final String contentId;
  @override
  final OfflineContentType contentType;
  @override
  final String title;
  @override
  final DateTime downloadedAt;
  final List<OfflineFileRef> _localFileRefs;
  @override
  @JsonKey()
  List<OfflineFileRef> get localFileRefs {
    if (_localFileRefs is EqualUnmodifiableListView) return _localFileRefs;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_localFileRefs);
  }

// List of files associated with this content
  @override
  @JsonKey()
  final int sizeBytes;

  @override
  String toString() {
    return 'OfflineDataEntry(contentId: $contentId, contentType: $contentType, title: $title, downloadedAt: $downloadedAt, localFileRefs: $localFileRefs, sizeBytes: $sizeBytes)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$OfflineDataEntryImpl &&
            (identical(other.contentId, contentId) ||
                other.contentId == contentId) &&
            (identical(other.contentType, contentType) ||
                other.contentType == contentType) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.downloadedAt, downloadedAt) ||
                other.downloadedAt == downloadedAt) &&
            const DeepCollectionEquality()
                .equals(other._localFileRefs, _localFileRefs) &&
            (identical(other.sizeBytes, sizeBytes) ||
                other.sizeBytes == sizeBytes));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      contentId,
      contentType,
      title,
      downloadedAt,
      const DeepCollectionEquality().hash(_localFileRefs),
      sizeBytes);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$OfflineDataEntryImplCopyWith<_$OfflineDataEntryImpl> get copyWith =>
      __$$OfflineDataEntryImplCopyWithImpl<_$OfflineDataEntryImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$OfflineDataEntryImplToJson(
      this,
    );
  }
}

abstract class _OfflineDataEntry implements OfflineDataEntry {
  const factory _OfflineDataEntry(
      {required final String contentId,
      required final OfflineContentType contentType,
      required final String title,
      required final DateTime downloadedAt,
      final List<OfflineFileRef> localFileRefs,
      final int sizeBytes}) = _$OfflineDataEntryImpl;

  factory _OfflineDataEntry.fromJson(Map<String, dynamic> json) =
      _$OfflineDataEntryImpl.fromJson;

  @override
  String get contentId;
  @override
  OfflineContentType get contentType;
  @override
  String get title;
  @override
  DateTime get downloadedAt;
  @override
  List<OfflineFileRef> get localFileRefs;
  @override // List of files associated with this content
  int get sizeBytes;
  @override
  @JsonKey(ignore: true)
  _$$OfflineDataEntryImplCopyWith<_$OfflineDataEntryImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

OfflineFileRef _$OfflineFileRefFromJson(Map<String, dynamic> json) {
  return _OfflineFileRef.fromJson(json);
}

/// @nodoc
mixin _$OfflineFileRef {
  String get originalUrl =>
      throw _privateConstructorUsedError; // Original URL of the file
  String get localPath =>
      throw _privateConstructorUsedError; // Path relative to the app's offline directory
  String get fileName => throw _privateConstructorUsedError;
  int get sizeBytes => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $OfflineFileRefCopyWith<OfflineFileRef> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $OfflineFileRefCopyWith<$Res> {
  factory $OfflineFileRefCopyWith(
          OfflineFileRef value, $Res Function(OfflineFileRef) then) =
      _$OfflineFileRefCopyWithImpl<$Res, OfflineFileRef>;
  @useResult
  $Res call(
      {String originalUrl, String localPath, String fileName, int sizeBytes});
}

/// @nodoc
class _$OfflineFileRefCopyWithImpl<$Res, $Val extends OfflineFileRef>
    implements $OfflineFileRefCopyWith<$Res> {
  _$OfflineFileRefCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? originalUrl = null,
    Object? localPath = null,
    Object? fileName = null,
    Object? sizeBytes = null,
  }) {
    return _then(_value.copyWith(
      originalUrl: null == originalUrl
          ? _value.originalUrl
          : originalUrl // ignore: cast_nullable_to_non_nullable
              as String,
      localPath: null == localPath
          ? _value.localPath
          : localPath // ignore: cast_nullable_to_non_nullable
              as String,
      fileName: null == fileName
          ? _value.fileName
          : fileName // ignore: cast_nullable_to_non_nullable
              as String,
      sizeBytes: null == sizeBytes
          ? _value.sizeBytes
          : sizeBytes // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$OfflineFileRefImplCopyWith<$Res>
    implements $OfflineFileRefCopyWith<$Res> {
  factory _$$OfflineFileRefImplCopyWith(_$OfflineFileRefImpl value,
          $Res Function(_$OfflineFileRefImpl) then) =
      __$$OfflineFileRefImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String originalUrl, String localPath, String fileName, int sizeBytes});
}

/// @nodoc
class __$$OfflineFileRefImplCopyWithImpl<$Res>
    extends _$OfflineFileRefCopyWithImpl<$Res, _$OfflineFileRefImpl>
    implements _$$OfflineFileRefImplCopyWith<$Res> {
  __$$OfflineFileRefImplCopyWithImpl(
      _$OfflineFileRefImpl _value, $Res Function(_$OfflineFileRefImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? originalUrl = null,
    Object? localPath = null,
    Object? fileName = null,
    Object? sizeBytes = null,
  }) {
    return _then(_$OfflineFileRefImpl(
      originalUrl: null == originalUrl
          ? _value.originalUrl
          : originalUrl // ignore: cast_nullable_to_non_nullable
              as String,
      localPath: null == localPath
          ? _value.localPath
          : localPath // ignore: cast_nullable_to_non_nullable
              as String,
      fileName: null == fileName
          ? _value.fileName
          : fileName // ignore: cast_nullable_to_non_nullable
              as String,
      sizeBytes: null == sizeBytes
          ? _value.sizeBytes
          : sizeBytes // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$OfflineFileRefImpl implements _OfflineFileRef {
  const _$OfflineFileRefImpl(
      {required this.originalUrl,
      required this.localPath,
      required this.fileName,
      this.sizeBytes = 0});

  factory _$OfflineFileRefImpl.fromJson(Map<String, dynamic> json) =>
      _$$OfflineFileRefImplFromJson(json);

  @override
  final String originalUrl;
// Original URL of the file
  @override
  final String localPath;
// Path relative to the app's offline directory
  @override
  final String fileName;
  @override
  @JsonKey()
  final int sizeBytes;

  @override
  String toString() {
    return 'OfflineFileRef(originalUrl: $originalUrl, localPath: $localPath, fileName: $fileName, sizeBytes: $sizeBytes)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$OfflineFileRefImpl &&
            (identical(other.originalUrl, originalUrl) ||
                other.originalUrl == originalUrl) &&
            (identical(other.localPath, localPath) ||
                other.localPath == localPath) &&
            (identical(other.fileName, fileName) ||
                other.fileName == fileName) &&
            (identical(other.sizeBytes, sizeBytes) ||
                other.sizeBytes == sizeBytes));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, originalUrl, localPath, fileName, sizeBytes);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$OfflineFileRefImplCopyWith<_$OfflineFileRefImpl> get copyWith =>
      __$$OfflineFileRefImplCopyWithImpl<_$OfflineFileRefImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$OfflineFileRefImplToJson(
      this,
    );
  }
}

abstract class _OfflineFileRef implements OfflineFileRef {
  const factory _OfflineFileRef(
      {required final String originalUrl,
      required final String localPath,
      required final String fileName,
      final int sizeBytes}) = _$OfflineFileRefImpl;

  factory _OfflineFileRef.fromJson(Map<String, dynamic> json) =
      _$OfflineFileRefImpl.fromJson;

  @override
  String get originalUrl;
  @override // Original URL of the file
  String get localPath;
  @override // Path relative to the app's offline directory
  String get fileName;
  @override
  int get sizeBytes;
  @override
  @JsonKey(ignore: true)
  _$$OfflineFileRefImplCopyWith<_$OfflineFileRefImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
