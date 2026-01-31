import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:uuid/uuid.dart';
import '../../domain/entities/attachment_entity.dart';

abstract class LessonAttachmentDataSource {
  Future<FileAttachmentEntity> importDocumentFile({
    required String filePath,
    required String lessonId,
    String? description,
    String? userId,
  });

  Future<VideoAttachmentEntity> attachVideoFile({
    required String filePath,
    required String lessonId,
    String? thumbnailPath,
    String? description,
    String? userId,
  });

  Future<List<FileAttachmentEntity>> getLessonFileAttachments(String lessonId);
  Future<List<VideoAttachmentEntity>> getLessonVideos(String lessonId);
  
  Future<void> deleteFileAttachment({
    required String lessonId,
    required String attachmentId,
  });

  Future<void> deleteVideoAttachment({
    required String lessonId,
    required String videoId,
  });

  Stream<double> getUploadProgress();
}

class LessonAttachmentFirebaseDataSource implements LessonAttachmentDataSource {
  final FirebaseStorage _firebaseStorage;
  final FirebaseFirestore _firestore;

  LessonAttachmentFirebaseDataSource({
    required FirebaseStorage firebaseStorage,
    required FirebaseFirestore firestore,
  })  : _firebaseStorage = firebaseStorage,
        _firestore = firestore;

  @override
  Future<FileAttachmentEntity> importDocumentFile({
    required String filePath,
    required String lessonId,
    String? description,
    String? userId,
  }) async {
    try {
      final file = File(filePath);
      final fileName = file.path.split('/').last;
      final fileExtension = fileName.split('.').last.toLowerCase();
      final attachmentId = const Uuid().v4();

      // Upload to Firebase Storage
      final ref = _firebaseStorage.ref().child(
            'lessons/$lessonId/attachments/$attachmentId.$fileExtension',
          );

      final uploadTask = ref.putFile(file);
      final snapshot = await uploadTask;
      final downloadUrl = await snapshot.ref.getDownloadURL();

      // Save metadata to Firestore
      final attachmentData = {
        'id': attachmentId,
        'fileName': fileName,
        'fileType': fileExtension,
        'fileSizeBytes': file.lengthSync(),
        'uploadedAt': FieldValue.serverTimestamp(),
        'description': description ?? '',
        'uploadUrl': downloadUrl,
        'authorId': userId ?? '',
        'uploadedBy': userId ?? '',
        'downloadCount': 0,
      };

      await _firestore
          .collection('lessons')
          .doc(lessonId)
          .collection('fileAttachments')
          .doc(attachmentId)
          .set(attachmentData);

      return FileAttachmentEntity(
        id: attachmentId,
        fileName: fileName,
        fileType: fileExtension,
        filePath: filePath,
        fileSizeBytes: file.lengthSync(),
        uploadedAt: DateTime.now(),
        description: description,
        uploadUrl: downloadUrl,
      );
    } catch (e) {
      throw Exception('Failed to import document: $e');
    }
  }

  @override
  Future<VideoAttachmentEntity> attachVideoFile({
    required String filePath,
    required String lessonId,
    String? thumbnailPath,
    String? description,
    String? userId,
  }) async {
    try {
      final videoFile = File(filePath);
      final fileName = videoFile.path.split('/').last;
      final fileExtension = fileName.split('.').last.toLowerCase();
      final videoId = const Uuid().v4();

      // Upload video to Firebase Storage
      final videoRef = _firebaseStorage.ref().child(
            'lessons/$lessonId/videos/$videoId.$fileExtension',
          );

      final uploadTask = videoRef.putFile(videoFile);
      final snapshot = await uploadTask;
      final downloadUrl = await snapshot.ref.getDownloadURL();

      // Upload thumbnail if provided
      String? thumbnailUrl;
      if (thumbnailPath != null) {
        final thumbFile = File(thumbnailPath);
        final thumbRef = _firebaseStorage.ref().child(
              'lessons/$lessonId/videos/${videoId}_thumbnail.jpg',
            );
        final thumbSnapshot = await thumbRef.putFile(thumbFile);
        thumbnailUrl = await thumbSnapshot.ref.getDownloadURL();
      }

      // Save metadata to Firestore
      final videoData = {
        'id': videoId,
        'videoTitle': fileName.split('.').first,
        'videoFormat': fileExtension,
        'videoDurationSeconds': 0,
        'fileSizeBytes': videoFile.lengthSync(),
        'uploadedAt': FieldValue.serverTimestamp(),
        'description': description ?? '',
        'streamingUrl': downloadUrl,
        'embedUrl': '',
        'thumbnailUrl': thumbnailUrl ?? '',
        'authorId': userId ?? '',
        'uploadedBy': userId ?? '',
        'viewCount': 0,
        'avgWatchTime': 0,
      };

      await _firestore
          .collection('lessons')
          .doc(lessonId)
          .collection('videoAttachments')
          .doc(videoId)
          .set(videoData);

      return VideoAttachmentEntity(
        id: videoId,
        videoTitle: fileName.split('.').first,
        videoPath: filePath,
        thumbnailPath: thumbnailPath,
        videoDurationSeconds: 0,
        fileSizeBytes: videoFile.lengthSync(),
        videoFormat: fileExtension,
        uploadedAt: DateTime.now(),
        description: description,
        streamingUrl: downloadUrl,
        embedUrl: '',
      );
    } catch (e) {
      throw Exception('Failed to attach video: $e');
    }
  }

  @override
  Future<List<FileAttachmentEntity>> getLessonFileAttachments(
      String lessonId) async {
    try {
      final snapshot = await _firestore
          .collection('lessons')
          .doc(lessonId)
          .collection('fileAttachments')
          .get();

      return snapshot.docs
          .map((doc) => FileAttachmentEntity(
                id: doc['id'] ?? '',
                fileName: doc['fileName'] ?? '',
                fileType: doc['fileType'] ?? '',
                filePath: doc['uploadUrl'] ?? '',
                fileSizeBytes: doc['fileSizeBytes'] ?? 0,
                uploadedAt: (doc['uploadedAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
                description: doc['description'],
                uploadUrl: doc['uploadUrl'],
              ))
          .toList();
    } catch (e) {
      throw Exception('Failed to load file attachments: $e');
    }
  }

  @override
  Future<List<VideoAttachmentEntity>> getLessonVideos(String lessonId) async {
    try {
      final snapshot = await _firestore
          .collection('lessons')
          .doc(lessonId)
          .collection('videoAttachments')
          .get();

      return snapshot.docs
          .map((doc) => VideoAttachmentEntity(
                id: doc['id'] ?? '',
                videoTitle: doc['videoTitle'] ?? '',
                videoPath: doc['streamingUrl'] ?? '',
                thumbnailPath: doc['thumbnailUrl'],
                videoDurationSeconds: doc['videoDurationSeconds'] ?? 0,
                fileSizeBytes: doc['fileSizeBytes'] ?? 0,
                videoFormat: doc['videoFormat'] ?? '',
                uploadedAt: (doc['uploadedAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
                description: doc['description'],
                streamingUrl: doc['streamingUrl'],
                embedUrl: doc['embedUrl'],
              ))
          .toList();
    } catch (e) {
      throw Exception('Failed to load videos: $e');
    }
  }

  @override
  Future<void> deleteFileAttachment({
    required String lessonId,
    required String attachmentId,
  }) async {
    try {
      // Get the file reference to delete from storage
      final doc = await _firestore
          .collection('lessons')
          .doc(lessonId)
          .collection('fileAttachments')
          .doc(attachmentId)
          .get();

      if (doc.exists) {
        final fileType = doc['fileType'] ?? '';
        await _firebaseStorage
            .ref()
            .child('lessons/$lessonId/attachments/$attachmentId.$fileType')
            .delete();
      }

      // Delete from Firestore
      await _firestore
          .collection('lessons')
          .doc(lessonId)
          .collection('fileAttachments')
          .doc(attachmentId)
          .delete();
    } catch (e) {
      throw Exception('Failed to delete attachment: $e');
    }
  }

  @override
  Future<void> deleteVideoAttachment({
    required String lessonId,
    required String videoId,
  }) async {
    try {
      // Get the video reference to delete from storage
      final doc = await _firestore
          .collection('lessons')
          .doc(lessonId)
          .collection('videoAttachments')
          .doc(videoId)
          .get();

      if (doc.exists) {
        final videoFormat = doc['videoFormat'] ?? '';
        await _firebaseStorage
            .ref()
            .child('lessons/$lessonId/videos/$videoId.$videoFormat')
            .delete();

        // Delete thumbnail if exists
        await _firebaseStorage
            .ref()
            .child('lessons/$lessonId/videos/${videoId}_thumbnail.jpg')
            .delete()
            .catchError((_) {});
      }

      // Delete from Firestore
      await _firestore
          .collection('lessons')
          .doc(lessonId)
          .collection('videoAttachments')
          .doc(videoId)
          .delete();
    } catch (e) {
      throw Exception('Failed to delete video: $e');
    }
  }

  @override
  Stream<double> getUploadProgress() {
    return Stream.value(0.0);
  }
}
