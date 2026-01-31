/// File attachment entity
class FileAttachmentEntity {
  final String id;
  final String fileName;
  final String fileType; // pdf, pptx, docx, xlsx, png, jpg, etc.
  final String filePath;
  final int fileSizeBytes;
  final DateTime uploadedAt;
  final String? description;
  final String? uploadUrl;

  const FileAttachmentEntity({
    required this.id,
    required this.fileName,
    required this.fileType,
    required this.filePath,
    required this.fileSizeBytes,
    required this.uploadedAt,
    this.description,
    this.uploadUrl,
  });

  /// Get formatted file size
  String get formattedSize {
    if (fileSizeBytes < 1024) return '$fileSizeBytes B';
    if (fileSizeBytes < 1024 * 1024) {
      return '${(fileSizeBytes / 1024).toStringAsFixed(1)} KB';
    }
    if (fileSizeBytes < 1024 * 1024 * 1024) {
      return '${(fileSizeBytes / (1024 * 1024)).toStringAsFixed(1)} MB';
    }
    return '${(fileSizeBytes / (1024 * 1024 * 1024)).toStringAsFixed(1)} GB';
  }

  /// Get file icon based on type
  String get fileIcon {
    switch (fileType.toLowerCase()) {
      case 'pdf':
        return '📄';
      case 'pptx':
      case 'ppt':
        return '📊';
      case 'docx':
      case 'doc':
        return '📝';
      case 'xlsx':
      case 'xls':
        return '📈';
      case 'txt':
        return '📋';
      case 'zip':
      case 'rar':
        return '📦';
      case 'mp4':
      case 'avi':
      case 'mkv':
      case 'mov':
        return '🎥';
      case 'mp3':
      case 'wav':
      case 'aac':
        return '🎵';
      case 'jpg':
      case 'jpeg':
      case 'png':
      case 'gif':
        return '🖼️';
      default:
        return '📁';
    }
  }

  /// Check if file is document
  bool get isDocument =>
      ['pdf', 'pptx', 'ppt', 'docx', 'doc', 'xlsx', 'xls', 'txt']
          .contains(fileType.toLowerCase());

  /// Check if file is video
  bool get isVideo =>
      ['mp4', 'avi', 'mkv', 'mov', 'webm', 'flv', 'wmv']
          .contains(fileType.toLowerCase());

  /// Check if file is audio
  bool get isAudio =>
      ['mp3', 'wav', 'aac', 'flac', 'ogg', 'm4a']
          .contains(fileType.toLowerCase());

  /// Check if file is image
  bool get isImage =>
      ['jpg', 'jpeg', 'png', 'gif', 'bmp', 'webp']
          .contains(fileType.toLowerCase());
}

/// Video attachment entity
class VideoAttachmentEntity {
  final String id;
  final String videoTitle;
  final String videoPath;
  final String? thumbnailPath;
  final int videoDurationSeconds;
  final int fileSizeBytes;
  final String videoFormat; // mp4, avi, mkv, etc.
  final DateTime uploadedAt;
  final String? description;
  final String? streamingUrl;
  final String? embedUrl;

  const VideoAttachmentEntity({
    required this.id,
    required this.videoTitle,
    required this.videoPath,
    this.thumbnailPath,
    this.videoDurationSeconds = 0,
    this.fileSizeBytes = 0,
    this.videoFormat = 'mp4',
    required this.uploadedAt,
    this.description,
    this.streamingUrl,
    this.embedUrl,
  });

  /// Get formatted video duration
  String get formattedDuration {
    final minutes = videoDurationSeconds ~/ 60;
    final seconds = videoDurationSeconds % 60;
    if (minutes == 0) {
      return '${seconds}s';
    }
    return '${minutes}m ${seconds}s';
  }

  /// Get formatted file size
  String get formattedSize {
    if (fileSizeBytes < 1024) return '$fileSizeBytes B';
    if (fileSizeBytes < 1024 * 1024) {
      return '${(fileSizeBytes / 1024).toStringAsFixed(1)} KB';
    }
    if (fileSizeBytes < 1024 * 1024 * 1024) {
      return '${(fileSizeBytes / (1024 * 1024)).toStringAsFixed(1)} MB';
    }
    return '${(fileSizeBytes / (1024 * 1024 * 1024)).toStringAsFixed(1)} GB';
  }
}
