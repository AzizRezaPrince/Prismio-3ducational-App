import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dartz/dartz.dart';
import 'package:uuid/uuid.dart';
import '../../../../core/errors/failures.dart';
import '../../domain/entities/video_meeting_entity.dart';
import '../../domain/repositories/video_meeting_repository.dart';
import '../models/video_meeting_model.dart';

/// Implementation of VideoMeetingRepository using Firebase
class VideoMeetingRepositoryImpl implements VideoMeetingRepository {
  final FirebaseFirestore _firestore;
  final Uuid _uuid = const Uuid();

  VideoMeetingRepositoryImpl({required FirebaseFirestore firestore})
    : _firestore = firestore;

  static const String _meetingsCollection = 'video_meetings';
  static const String _chatCollection = 'chat_messages';

  /// Get reference to meetings collection
  CollectionReference<Map<String, dynamic>> get _meetingsRef =>
      _firestore.collection(_meetingsCollection);

  @override
  Future<Either<Failure, VideoMeetingEntity>> scheduleMeeting({
    required String classroomId,
    required String title,
    required String description,
    required DateTime startTime,
    required String instructorId,
  }) async {
    try {
      final meetingId = _uuid.v4();
      final now = DateTime.now();

      // Jitsi room link (can be customized per meeting)
      final meetingLink =
          'https://meet.jitsi.org/prismio-${meetingId.substring(0, 8).toLowerCase()}';

      final meeting = VideoMeetingModel(
        id: meetingId,
        classroomId: classroomId,
        title: title,
        description: description,
        startTime: startTime,
        meetingLink: meetingLink,
        status: 'scheduled',
        participants: [],
        instructorId: instructorId,
        createdAt: now,
        updatedAt: now,
      );

      await _meetingsRef.doc(meetingId).set(meeting.toFirestore());

      return Right(meeting);
    } on FirebaseException catch (e) {
      return Left(
        FirestoreFailure(message: e.message ?? 'Failed to schedule meeting'),
      );
    } catch (e) {
      return Left(UnknownFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, VideoMeetingEntity>> getMeetingById(
    String meetingId,
  ) async {
    try {
      final doc = await _meetingsRef.doc(meetingId).get();

      if (!doc.exists) {
        return Left(FirestoreFailure.documentNotFound());
      }

      return Right(VideoMeetingModel.fromFirestore(doc));
    } on FirebaseException catch (e) {
      return Left(
        FirestoreFailure(message: e.message ?? 'Failed to get meeting'),
      );
    } catch (e) {
      return Left(UnknownFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<VideoMeetingEntity>>> getClassroomMeetings(
    String classroomId,
  ) async {
    try {
      final snapshot = await _meetingsRef
          .where('classroomId', isEqualTo: classroomId)
          .orderBy('startTime', descending: true)
          .get();

      final meetings = snapshot.docs
          .map((doc) => VideoMeetingModel.fromFirestore(doc))
          .toList();

      return Right(meetings);
    } on FirebaseException catch (e) {
      return Left(
        FirestoreFailure(
          message: e.message ?? 'Failed to get classroom meetings',
        ),
      );
    } catch (e) {
      return Left(UnknownFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<VideoMeetingEntity>>> getActiveMeetings() async {
    try {
      final snapshot = await _meetingsRef
          .where('status', isEqualTo: 'active')
          .orderBy('startTime', descending: true)
          .get();

      final meetings = snapshot.docs
          .map((doc) => VideoMeetingModel.fromFirestore(doc))
          .where((meeting) => meeting.endTime == null)
          .toList();

      return Right(meetings);
    } on FirebaseException catch (e) {
      return Left(
        FirestoreFailure(message: e.message ?? 'Failed to get active meetings'),
      );
    } catch (e) {
      return Left(UnknownFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, VideoMeetingEntity>> joinMeeting({
    required String meetingId,
    required String userId,
    required String userName,
    required String userRole,
  }) async {
    try {
      final doc = await _meetingsRef.doc(meetingId).get();

      if (!doc.exists) {
        return Left(FirestoreFailure.documentNotFound());
      }

      final meeting = VideoMeetingModel.fromFirestore(doc);

      // Check if user already joined
      final alreadyJoined = meeting.participants.any((p) => p.userId == userId);

      final updatedParticipants = <ParticipantModel>[
        ...meeting.participants
            .map((p) => ParticipantModel.fromEntity(p))
            .toList(),
      ];

      if (!alreadyJoined) {
        updatedParticipants.add(
          ParticipantModel(
            userId: userId,
            userName: userName,
            userRole: userRole,
            joinedAt: DateTime.now(),
            isActive: true,
          ),
        );
      }

      // Update meeting status to active and add participant
      final now = DateTime.now();
      await _meetingsRef.doc(meetingId).update({
        'status': 'active',
        'participants': updatedParticipants.map((p) => p.toJson()).toList(),
        'updatedAt': Timestamp.fromDate(now),
      });

      // Add system message to chat
      await _addSystemMessage(
        meetingId: meetingId,
        message: '$userName joined the meeting',
      );

      final updatedMeeting = VideoMeetingModel(
        id: meeting.id,
        classroomId: meeting.classroomId,
        title: meeting.title,
        description: meeting.description,
        startTime: meeting.startTime,
        endTime: meeting.endTime,
        meetingLink: meeting.meetingLink,
        status: 'active',
        participants: updatedParticipants,
        instructorId: meeting.instructorId,
        recordingUrl: meeting.recordingUrl,
        createdAt: meeting.createdAt,
        updatedAt: now,
        allowScreenShare: meeting.allowScreenShare,
        allowRecording: meeting.allowRecording,
        enableChat: meeting.enableChat,
      );

      return Right(updatedMeeting);
    } on FirebaseException catch (e) {
      return Left(
        FirestoreFailure(message: e.message ?? 'Failed to join meeting'),
      );
    } catch (e) {
      return Left(UnknownFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, VideoMeetingEntity>> leaveMeeting({
    required String meetingId,
    required String userId,
  }) async {
    try {
      final doc = await _meetingsRef.doc(meetingId).get();

      if (!doc.exists) {
        return Left(FirestoreFailure.documentNotFound());
      }

      final meeting = VideoMeetingModel.fromFirestore(doc);

      // Remove participant
      final updatedParticipants = meeting.participants
          .where((p) => p.userId != userId)
          .map((p) => ParticipantModel.fromEntity(p))
          .toList();

      final now = DateTime.now();
      await _meetingsRef.doc(meetingId).update({
        'participants': updatedParticipants.map((p) => p.toJson()).toList(),
        'updatedAt': Timestamp.fromDate(now),
      });

      // Add system message
      await _addSystemMessage(
        meetingId: meetingId,
        message: 'A participant left the meeting',
      );

      final updatedMeeting = VideoMeetingModel(
        id: meeting.id,
        classroomId: meeting.classroomId,
        title: meeting.title,
        description: meeting.description,
        startTime: meeting.startTime,
        endTime: meeting.endTime,
        meetingLink: meeting.meetingLink,
        status: meeting.status,
        participants: updatedParticipants,
        instructorId: meeting.instructorId,
        recordingUrl: meeting.recordingUrl,
        createdAt: meeting.createdAt,
        updatedAt: now,
        allowScreenShare: meeting.allowScreenShare,
        allowRecording: meeting.allowRecording,
        enableChat: meeting.enableChat,
      );

      return Right(updatedMeeting);
    } on FirebaseException catch (e) {
      return Left(
        FirestoreFailure(message: e.message ?? 'Failed to leave meeting'),
      );
    } catch (e) {
      return Left(UnknownFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, VideoMeetingEntity>> endMeeting({
    required String meetingId,
    String? recordingUrl,
  }) async {
    try {
      final doc = await _meetingsRef.doc(meetingId).get();

      if (!doc.exists) {
        return Left(FirestoreFailure.documentNotFound());
      }

      final meeting = VideoMeetingModel.fromFirestore(doc);
      final now = DateTime.now();

      await _meetingsRef.doc(meetingId).update({
        'status': 'ended',
        'endTime': Timestamp.fromDate(now),
        'recordingUrl': recordingUrl,
        'updatedAt': Timestamp.fromDate(now),
      });

      final updatedMeeting = VideoMeetingModel(
        id: meeting.id,
        classroomId: meeting.classroomId,
        title: meeting.title,
        description: meeting.description,
        startTime: meeting.startTime,
        endTime: now,
        meetingLink: meeting.meetingLink,
        status: 'ended',
        participants: meeting.participants,
        instructorId: meeting.instructorId,
        recordingUrl: recordingUrl ?? meeting.recordingUrl,
        createdAt: meeting.createdAt,
        updatedAt: now,
        allowScreenShare: meeting.allowScreenShare,
        allowRecording: meeting.allowRecording,
        enableChat: meeting.enableChat,
      );

      return Right(updatedMeeting);
    } on FirebaseException catch (e) {
      return Left(
        FirestoreFailure(message: e.message ?? 'Failed to end meeting'),
      );
    } catch (e) {
      return Left(UnknownFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> updateMeetingRecording({
    required String meetingId,
    required String recordingUrl,
  }) async {
    try {
      await _meetingsRef.doc(meetingId).update({
        'recordingUrl': recordingUrl,
        'updatedAt': Timestamp.fromDate(DateTime.now()),
      });

      return const Right(null);
    } on FirebaseException catch (e) {
      return Left(
        FirestoreFailure(
          message: e.message ?? 'Failed to update recording URL',
        ),
      );
    } catch (e) {
      return Left(UnknownFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, MeetingChatMessageEntity>> sendChatMessage({
    required String meetingId,
    required String userId,
    required String userName,
    required String message,
  }) async {
    try {
      final messageId = _uuid.v4();
      final now = DateTime.now();

      final chatMessage = MeetingChatMessageModel(
        id: messageId,
        meetingId: meetingId,
        userId: userId,
        userName: userName,
        message: message,
        timestamp: now,
        isSystemMessage: false,
      );

      await _meetingsRef
          .doc(meetingId)
          .collection(_chatCollection)
          .doc(messageId)
          .set(chatMessage.toFirestore());

      return Right(chatMessage);
    } on FirebaseException catch (e) {
      return Left(
        FirestoreFailure(message: e.message ?? 'Failed to send message'),
      );
    } catch (e) {
      return Left(UnknownFailure(message: e.toString()));
    }
  }

  @override
  Stream<Either<Failure, List<MeetingChatMessageEntity>>> getChatMessagesStream(
    String meetingId,
  ) {
    return _meetingsRef
        .doc(meetingId)
        .collection(_chatCollection)
        .orderBy('timestamp', descending: false)
        .snapshots()
        .map<Either<Failure, List<MeetingChatMessageEntity>>>((snapshot) {
          final messages = snapshot.docs
              .map((doc) => MeetingChatMessageModel.fromFirestore(doc))
              .cast<MeetingChatMessageEntity>()
              .toList();
          return Right(messages);
        })
        .handleError((error) {
          // This won't stop the stream, just log the error
          print('Chat stream error: $error');
        });
  }

  @override
  Future<Either<Failure, List<MeetingChatMessageEntity>>> getChatMessages({
    required String meetingId,
    int limit = 100,
  }) async {
    try {
      final snapshot = await _meetingsRef
          .doc(meetingId)
          .collection(_chatCollection)
          .orderBy('timestamp', descending: false)
          .limit(limit)
          .get();

      final messages = snapshot.docs
          .map((doc) => MeetingChatMessageModel.fromFirestore(doc))
          .toList();

      return Right(messages);
    } on FirebaseException catch (e) {
      return Left(
        FirestoreFailure(message: e.message ?? 'Failed to get chat messages'),
      );
    } catch (e) {
      return Left(UnknownFailure(message: e.toString()));
    }
  }

  /// Add system message to chat
  Future<void> _addSystemMessage({
    required String meetingId,
    required String message,
  }) async {
    try {
      final messageId = _uuid.v4();
      final now = DateTime.now();

      final systemMessage = MeetingChatMessageModel(
        id: messageId,
        meetingId: meetingId,
        userId: 'system',
        userName: 'System',
        message: message,
        timestamp: now,
        isSystemMessage: true,
      );

      await _meetingsRef
          .doc(meetingId)
          .collection(_chatCollection)
          .doc(messageId)
          .set(systemMessage.toFirestore());
    } catch (e) {
      // Silently fail - system messages are not critical
      print('Failed to add system message: $e');
    }
  }
}
