import 'package:equatable/equatable.dart';

/// 3D Model entity representing interactive models
class Model3DEntity extends Equatable {
  final String id;
  final String name;
  final String description;
  final String storagePath;
  final String? downloadUrl;
  final String? previewUrl;
  final String format;
  final int sizeBytes;
  final String? license;
  final List<String> tags;
  final String category;
  final String authorId;
  final List<ModelAnnotation> annotations;
  final ModelSettings settings;
  final DateTime createdAt;
  final DateTime updatedAt;
  final bool isDownloaded;
  final String? localPath;

  const Model3DEntity({
    required this.id,
    required this.name,
    required this.description,
    required this.storagePath,
    this.downloadUrl,
    this.previewUrl,
    this.format = 'glb',
    this.sizeBytes = 0,
    this.license,
    this.tags = const [],
    this.category = 'other',
    required this.authorId,
    this.annotations = const [],
    this.settings = const ModelSettings(),
    required this.createdAt,
    required this.updatedAt,
    this.isDownloaded = false,
    this.localPath,
  });

  /// Get formatted file size
  String get formattedSize {
    if (sizeBytes < 1024) return '$sizeBytes B';
    if (sizeBytes < 1024 * 1024) {
      return '${(sizeBytes / 1024).toStringAsFixed(1)} KB';
    }
    return '${(sizeBytes / (1024 * 1024)).toStringAsFixed(1)} MB';
  }

  /// Check if model is available (downloaded or has URL)
  bool get isAvailable => isDownloaded || downloadUrl != null;

  @override
  List<Object?> get props => [
    id,
    name,
    description,
    storagePath,
    downloadUrl,
    previewUrl,
    format,
    sizeBytes,
    license,
    tags,
    category,
    authorId,
    annotations,
    settings,
    createdAt,
    updatedAt,
    isDownloaded,
    localPath,
  ];
}

/// Model annotation for interactive points
class ModelAnnotation extends Equatable {
  final String id;
  final String title;
  final String description;
  final double positionX;
  final double positionY;
  final double positionZ;
  final String? iconType;

  const ModelAnnotation({
    required this.id,
    required this.title,
    required this.description,
    required this.positionX,
    required this.positionY,
    required this.positionZ,
    this.iconType,
  });

  @override
  List<Object?> get props => [
    id,
    title,
    description,
    positionX,
    positionY,
    positionZ,
    iconType,
  ];
}

/// Model viewer settings
class ModelSettings extends Equatable {
  final bool autoRotate;
  final double rotationSpeed;
  final bool enableZoom;
  final double minZoom;
  final double maxZoom;
  final String? backgroundColor;
  final bool showAnnotations;
  final double initialCameraOrbit;
  final bool enableAR;

  const ModelSettings({
    this.autoRotate = true,
    this.rotationSpeed = 1.0,
    this.enableZoom = true,
    this.minZoom = 0.5,
    this.maxZoom = 3.0,
    this.backgroundColor,
    this.showAnnotations = true,
    this.initialCameraOrbit = 0.0,
    this.enableAR = true,
  });

  @override
  List<Object?> get props => [
    autoRotate,
    rotationSpeed,
    enableZoom,
    minZoom,
    maxZoom,
    backgroundColor,
    showAnnotations,
    initialCameraOrbit,
    enableAR,
  ];
}
