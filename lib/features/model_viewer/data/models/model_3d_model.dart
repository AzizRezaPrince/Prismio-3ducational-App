import 'package:cloud_firestore/cloud_firestore.dart';
import '../../domain/entities/model_3d_entity.dart';

/// 3D Model for Firestore serialization
class Model3DModel extends Model3DEntity {
  const Model3DModel({
    required super.id,
    required super.name,
    required super.description,
    required super.storagePath,
    super.downloadUrl,
    super.previewUrl,
    super.format,
    super.sizeBytes,
    super.license,
    super.tags,
    super.category,
    required super.authorId,
    super.annotations,
    super.settings,
    required super.createdAt,
    required super.updatedAt,
    super.isDownloaded,
    super.localPath,
  });

  /// Create from Firestore document
  factory Model3DModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return Model3DModel(
      id: doc.id,
      name: data['name'] ?? '',
      description: data['description'] ?? '',
      storagePath: data['storagePath'] ?? '',
      downloadUrl: data['downloadUrl'],
      previewUrl: data['previewUrl'],
      format: data['format'] ?? 'glb',
      sizeBytes: data['sizeBytes'] ?? 0,
      license: data['license'],
      tags: List<String>.from(data['tags'] ?? []),
      category: data['category'] ?? 'other',
      authorId: data['authorId'] ?? '',
      annotations:
          (data['annotations'] as List<dynamic>?)
              ?.map((a) => ModelAnnotationModel.fromMap(a))
              .toList() ??
          [],
      settings: data['settings'] != null
          ? ModelSettingsModel.fromMap(data['settings'])
          : const ModelSettings(),
      createdAt: (data['createdAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
      updatedAt: (data['updatedAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
    );
  }

  /// Create from Map
  factory Model3DModel.fromMap(Map<String, dynamic> map, {String? id}) {
    return Model3DModel(
      id: id ?? map['id'] ?? '',
      name: map['name'] ?? '',
      description: map['description'] ?? '',
      storagePath: map['storagePath'] ?? '',
      downloadUrl: map['downloadUrl'],
      previewUrl: map['previewUrl'],
      format: map['format'] ?? 'glb',
      sizeBytes: map['sizeBytes'] ?? 0,
      license: map['license'],
      tags: List<String>.from(map['tags'] ?? []),
      category: map['category'] ?? 'other',
      authorId: map['authorId'] ?? '',
      annotations:
          (map['annotations'] as List<dynamic>?)
              ?.map((a) => ModelAnnotationModel.fromMap(a))
              .toList() ??
          [],
      settings: map['settings'] != null
          ? ModelSettingsModel.fromMap(map['settings'])
          : const ModelSettings(),
      createdAt: map['createdAt'] is Timestamp
          ? (map['createdAt'] as Timestamp).toDate()
          : DateTime.tryParse(map['createdAt'] ?? '') ?? DateTime.now(),
      updatedAt: map['updatedAt'] is Timestamp
          ? (map['updatedAt'] as Timestamp).toDate()
          : DateTime.tryParse(map['updatedAt'] ?? '') ?? DateTime.now(),
      isDownloaded: map['isDownloaded'] ?? false,
      localPath: map['localPath'],
    );
  }

  /// Create from entity
  factory Model3DModel.fromEntity(Model3DEntity entity) {
    return Model3DModel(
      id: entity.id,
      name: entity.name,
      description: entity.description,
      storagePath: entity.storagePath,
      downloadUrl: entity.downloadUrl,
      previewUrl: entity.previewUrl,
      format: entity.format,
      sizeBytes: entity.sizeBytes,
      license: entity.license,
      tags: entity.tags,
      category: entity.category,
      authorId: entity.authorId,
      annotations: entity.annotations,
      settings: entity.settings,
      createdAt: entity.createdAt,
      updatedAt: entity.updatedAt,
      isDownloaded: entity.isDownloaded,
      localPath: entity.localPath,
    );
  }

  /// Convert to Map for Firestore
  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'description': description,
      'storagePath': storagePath,
      'downloadUrl': downloadUrl,
      'previewUrl': previewUrl,
      'format': format,
      'sizeBytes': sizeBytes,
      'license': license,
      'tags': tags,
      'category': category,
      'authorId': authorId,
      'annotations': annotations
          .map((a) => (a as ModelAnnotationModel).toMap())
          .toList(),
      'settings': (settings as ModelSettingsModel).toMap(),
      'createdAt': Timestamp.fromDate(createdAt),
      'updatedAt': Timestamp.fromDate(updatedAt),
    };
  }

  /// Copy with updated fields
  Model3DModel copyWith({
    String? id,
    String? name,
    String? description,
    String? storagePath,
    String? downloadUrl,
    String? previewUrl,
    String? format,
    int? sizeBytes,
    String? license,
    List<String>? tags,
    String? category,
    String? authorId,
    List<ModelAnnotation>? annotations,
    ModelSettings? settings,
    DateTime? createdAt,
    DateTime? updatedAt,
    bool? isDownloaded,
    String? localPath,
  }) {
    return Model3DModel(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      storagePath: storagePath ?? this.storagePath,
      downloadUrl: downloadUrl ?? this.downloadUrl,
      previewUrl: previewUrl ?? this.previewUrl,
      format: format ?? this.format,
      sizeBytes: sizeBytes ?? this.sizeBytes,
      license: license ?? this.license,
      tags: tags ?? this.tags,
      category: category ?? this.category,
      authorId: authorId ?? this.authorId,
      annotations: annotations ?? this.annotations,
      settings: settings ?? this.settings,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      isDownloaded: isDownloaded ?? this.isDownloaded,
      localPath: localPath ?? this.localPath,
    );
  }
}

/// Model annotation model
class ModelAnnotationModel extends ModelAnnotation {
  const ModelAnnotationModel({
    required super.id,
    required super.title,
    required super.description,
    required super.positionX,
    required super.positionY,
    required super.positionZ,
    super.iconType,
  });

  factory ModelAnnotationModel.fromMap(Map<String, dynamic> map) {
    return ModelAnnotationModel(
      id: map['id'] ?? '',
      title: map['title'] ?? '',
      description: map['description'] ?? '',
      positionX: (map['positionX'] ?? 0).toDouble(),
      positionY: (map['positionY'] ?? 0).toDouble(),
      positionZ: (map['positionZ'] ?? 0).toDouble(),
      iconType: map['iconType'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'positionX': positionX,
      'positionY': positionY,
      'positionZ': positionZ,
      'iconType': iconType,
    };
  }
}

/// Model settings model
class ModelSettingsModel extends ModelSettings {
  const ModelSettingsModel({
    super.autoRotate,
    super.rotationSpeed,
    super.enableZoom,
    super.minZoom,
    super.maxZoom,
    super.backgroundColor,
    super.showAnnotations,
    super.initialCameraOrbit,
    super.enableAR,
  });

  factory ModelSettingsModel.fromMap(Map<String, dynamic> map) {
    return ModelSettingsModel(
      autoRotate: map['autoRotate'] ?? true,
      rotationSpeed: (map['rotationSpeed'] ?? 1.0).toDouble(),
      enableZoom: map['enableZoom'] ?? true,
      minZoom: (map['minZoom'] ?? 0.5).toDouble(),
      maxZoom: (map['maxZoom'] ?? 3.0).toDouble(),
      backgroundColor: map['backgroundColor'],
      showAnnotations: map['showAnnotations'] ?? true,
      initialCameraOrbit: (map['initialCameraOrbit'] ?? 0.0).toDouble(),
      enableAR: map['enableAR'] ?? true,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'autoRotate': autoRotate,
      'rotationSpeed': rotationSpeed,
      'enableZoom': enableZoom,
      'minZoom': minZoom,
      'maxZoom': maxZoom,
      'backgroundColor': backgroundColor,
      'showAnnotations': showAnnotations,
      'initialCameraOrbit': initialCameraOrbit,
      'enableAR': enableAR,
    };
  }
}
