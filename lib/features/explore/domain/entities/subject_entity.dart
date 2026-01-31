import 'package:equatable/equatable.dart';

/// Subject entity representing a learning subject/category
/// Used for organizing 3D models and lessons by topic
class SubjectEntity extends Equatable {
  final String id;
  final String name;
  final String description;
  final String? iconUrl;
  final String iconName; // Material icon name
  final int modelCount;
  final int lessonCount;
  final String color; // Hex color string
  final int sortOrder;
  final bool isActive;
  final DateTime createdAt;
  final DateTime updatedAt;

  const SubjectEntity({
    required this.id,
    required this.name,
    required this.description,
    this.iconUrl,
    this.iconName = 'category',
    this.modelCount = 0,
    this.lessonCount = 0,
    this.color = '#6366F1',
    this.sortOrder = 0,
    this.isActive = true,
    required this.createdAt,
    required this.updatedAt,
  });

  /// Create from Firestore document
  factory SubjectEntity.fromFirestore(Map<String, dynamic> data, String docId) {
    return SubjectEntity(
      id: docId,
      name: data['name'] ?? '',
      description: data['description'] ?? '',
      iconUrl: data['iconUrl'],
      iconName: data['iconName'] ?? 'category',
      modelCount: data['modelCount'] ?? 0,
      lessonCount: data['lessonCount'] ?? 0,
      color: data['color'] ?? '#6366F1',
      sortOrder: data['sortOrder'] ?? 0,
      isActive: data['isActive'] ?? true,
      createdAt: data['createdAt']?.toDate() ?? DateTime.now(),
      updatedAt: data['updatedAt']?.toDate() ?? DateTime.now(),
    );
  }

  /// Convert to Firestore document
  Map<String, dynamic> toFirestore() {
    return {
      'name': name,
      'description': description,
      'iconUrl': iconUrl,
      'iconName': iconName,
      'modelCount': modelCount,
      'lessonCount': lessonCount,
      'color': color,
      'sortOrder': sortOrder,
      'isActive': isActive,
      'createdAt': createdAt,
      'updatedAt': updatedAt,
    };
  }

  SubjectEntity copyWith({
    String? id,
    String? name,
    String? description,
    String? iconUrl,
    String? iconName,
    int? modelCount,
    int? lessonCount,
    String? color,
    int? sortOrder,
    bool? isActive,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return SubjectEntity(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      iconUrl: iconUrl ?? this.iconUrl,
      iconName: iconName ?? this.iconName,
      modelCount: modelCount ?? this.modelCount,
      lessonCount: lessonCount ?? this.lessonCount,
      color: color ?? this.color,
      sortOrder: sortOrder ?? this.sortOrder,
      isActive: isActive ?? this.isActive,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  List<Object?> get props => [
    id,
    name,
    description,
    iconUrl,
    iconName,
    modelCount,
    lessonCount,
    color,
    sortOrder,
    isActive,
    createdAt,
    updatedAt,
  ];
}
