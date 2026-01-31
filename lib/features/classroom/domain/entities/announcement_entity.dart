import 'package:equatable/equatable.dart';

/// Attachment types for announcements
enum AnnouncementAttachmentType {
  lesson('lesson'),
  model('model'),
  quiz('quiz'),
  assignment('assignment'),
  file('file'),
  link('link'),
  audioTextbook('audio_textbook');

  final String value;
  const AnnouncementAttachmentType(this.value);

  static AnnouncementAttachmentType fromString(String value) {
    return AnnouncementAttachmentType.values.firstWhere(
      (e) => e.value == value,
      orElse: () => AnnouncementAttachmentType.link,
    );
  }
}

/// Attachment for announcements
class AnnouncementAttachment extends Equatable {
  final AnnouncementAttachmentType type;
  final String? id; // For lessons, models, quizzes, assignments
  final String title;
  final String? url; // For files and links
  final String? thumbnailUrl;
  final String? description;

  const AnnouncementAttachment({
    required this.type,
    this.id,
    required this.title,
    this.url,
    this.thumbnailUrl,
    this.description,
  });

  Map<String, dynamic> toMap() {
    return {
      'type': type.value,
      'id': id,
      'title': title,
      'url': url,
      'thumbnailUrl': thumbnailUrl,
      'description': description,
    };
  }

  factory AnnouncementAttachment.fromMap(Map<String, dynamic> map) {
    return AnnouncementAttachment(
      type: AnnouncementAttachmentType.fromString(map['type'] ?? 'link'),
      id: map['id'],
      title: map['title'] ?? '',
      url: map['url'],
      thumbnailUrl: map['thumbnailUrl'],
      description: map['description'],
    );
  }

  @override
  List<Object?> get props => [type, id, title, url, thumbnailUrl, description];
}

/// Author role in announcement
enum AnnouncementAuthorRole {
  teacher('teacher'),
  coTeacher('co_teacher'),
  student('student');

  final String value;
  const AnnouncementAuthorRole(this.value);

  static AnnouncementAuthorRole fromString(String value) {
    return AnnouncementAuthorRole.values.firstWhere(
      (e) => e.value == value,
      orElse: () => AnnouncementAuthorRole.student,
    );
  }
}

/// Announcement entity for classroom stream
class AnnouncementEntity extends Equatable {
  final String id;
  final String classroomId;

  // Author
  final String authorId;
  final String authorName;
  final String? authorPhotoUrl;
  final AnnouncementAuthorRole authorRole;

  // Content
  final String content; // Rich text/markdown
  final List<AnnouncementAttachment> attachments;

  // Scheduling
  final DateTime? scheduledFor;
  final bool isPublished;
  final bool isPinned;

  // Engagement
  final int commentCount;
  final int viewCount;

  // Metadata
  final DateTime createdAt;
  final DateTime updatedAt;

  const AnnouncementEntity({
    required this.id,
    required this.classroomId,
    required this.authorId,
    required this.authorName,
    this.authorPhotoUrl,
    required this.authorRole,
    required this.content,
    this.attachments = const [],
    this.scheduledFor,
    this.isPublished = true,
    this.isPinned = false,
    this.commentCount = 0,
    this.viewCount = 0,
    required this.createdAt,
    required this.updatedAt,
  });

  /// Check if this is a scheduled announcement that's not yet published
  bool get isScheduled =>
      scheduledFor != null && scheduledFor!.isAfter(DateTime.now());

  /// Check if author can edit
  bool canEdit(String userId) => authorId == userId;

  AnnouncementEntity copyWith({
    String? id,
    String? classroomId,
    String? authorId,
    String? authorName,
    String? authorPhotoUrl,
    AnnouncementAuthorRole? authorRole,
    String? content,
    List<AnnouncementAttachment>? attachments,
    DateTime? scheduledFor,
    bool? isPublished,
    bool? isPinned,
    int? commentCount,
    int? viewCount,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return AnnouncementEntity(
      id: id ?? this.id,
      classroomId: classroomId ?? this.classroomId,
      authorId: authorId ?? this.authorId,
      authorName: authorName ?? this.authorName,
      authorPhotoUrl: authorPhotoUrl ?? this.authorPhotoUrl,
      authorRole: authorRole ?? this.authorRole,
      content: content ?? this.content,
      attachments: attachments ?? this.attachments,
      scheduledFor: scheduledFor ?? this.scheduledFor,
      isPublished: isPublished ?? this.isPublished,
      isPinned: isPinned ?? this.isPinned,
      commentCount: commentCount ?? this.commentCount,
      viewCount: viewCount ?? this.viewCount,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  List<Object?> get props => [
    id,
    classroomId,
    authorId,
    authorName,
    authorPhotoUrl,
    authorRole,
    content,
    attachments,
    scheduledFor,
    isPublished,
    isPinned,
    commentCount,
    viewCount,
    createdAt,
    updatedAt,
  ];
}

/// Comment on an announcement
class AnnouncementComment extends Equatable {
  final String id;
  final String announcementId;
  final String authorId;
  final String authorName;
  final String? authorPhotoUrl;
  final String content;
  final DateTime createdAt;
  final DateTime? updatedAt;
  final bool isEdited;

  const AnnouncementComment({
    required this.id,
    required this.announcementId,
    required this.authorId,
    required this.authorName,
    this.authorPhotoUrl,
    required this.content,
    required this.createdAt,
    this.updatedAt,
    this.isEdited = false,
  });

  AnnouncementComment copyWith({
    String? id,
    String? announcementId,
    String? authorId,
    String? authorName,
    String? authorPhotoUrl,
    String? content,
    DateTime? createdAt,
    DateTime? updatedAt,
    bool? isEdited,
  }) {
    return AnnouncementComment(
      id: id ?? this.id,
      announcementId: announcementId ?? this.announcementId,
      authorId: authorId ?? this.authorId,
      authorName: authorName ?? this.authorName,
      authorPhotoUrl: authorPhotoUrl ?? this.authorPhotoUrl,
      content: content ?? this.content,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      isEdited: isEdited ?? this.isEdited,
    );
  }

  @override
  List<Object?> get props => [
    id,
    announcementId,
    authorId,
    authorName,
    authorPhotoUrl,
    content,
    createdAt,
    updatedAt,
    isEdited,
  ];
}
