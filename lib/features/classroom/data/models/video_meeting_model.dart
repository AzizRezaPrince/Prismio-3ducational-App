import 'package:cloud_firestore/cloud_firestore.dart';
import '../../domain/entities/video_meeting_entity.dart';

/// Participant model for Firestore
class ParticipantModel extends ParticipantEntity {
  ParticipantModel({
    required String userId,
    required String userName,
    required String userRole,
    required DateTime joinedAt,
    bool isActive = true,
  }) : super(
         userId: userId,
         userName: userName,
         userRole: userRole,
         joinedAt: joinedAt,
         isActive: isActive,
       );

  factory ParticipantModel.fromEntity(ParticipantEntity entity) {
    return ParticipantModel(
      userId: entity.userId,
      userName: entity.userName,
      userRole: entity.userRole,
      joinedAt: entity.joinedAt,
      isActive: entity.isActive,
    );
  }

  factory ParticipantModel.fromJson(Map<String, dynamic> json) {
    return ParticipantModel(
      userId: json['userId'] as String,
      userName: json['userName'] as String,
      userRole: json['userRole'] as String,
      joinedAt: (json['joinedAt'] as Timestamp).toDate(),
      isActive: json['isActive'] as bool? ?? true,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'userId': userId,
      'userName': userName,
      'userRole': userRole,
      'joinedAt': Timestamp.fromDate(joinedAt),
      'isActive': isActive,
    };
  }
}

/// Video meeting model for Firestore
class VideoMeetingModel extends VideoMeetingEntity {
  VideoMeetingModel({
    required String id,
    required String classroomId,
    required String title,
    String? description,
    required DateTime startTime,
    DateTime? endTime,
    required String meetingLink,
    String status = 'scheduled',
    List<ParticipantEntity> participants = const [],
    required String instructorId,
    String? recordingUrl,
    required DateTime createdAt,
    required DateTime updatedAt,
    bool allowScreenShare = true,
    bool allowRecording = true,
    bool enableChat = true,
  }) : super(
         id: id,
         classroomId: classroomId,
         title: title,
         description: description,
         startTime: startTime,
         endTime: endTime,
         meetingLink: meetingLink,
         status: status,
         participants: participants,
         instructorId: instructorId,
         recordingUrl: recordingUrl,
         createdAt: createdAt,
         updatedAt: updatedAt,
         allowScreenShare: allowScreenShare,
         allowRecording: allowRecording,
         enableChat: enableChat,
       );

  factory VideoMeetingModel.fromEntity(VideoMeetingEntity entity) {
    return VideoMeetingModel(
      id: entity.id,
      classroomId: entity.classroomId,
      title: entity.title,
      description: entity.description,
      startTime: entity.startTime,
      endTime: entity.endTime,
      meetingLink: entity.meetingLink,
      status: entity.status,
      participants: entity.participants,
      instructorId: entity.instructorId,
      recordingUrl: entity.recordingUrl,
      createdAt: entity.createdAt,
      updatedAt: entity.updatedAt,
      allowScreenShare: entity.allowScreenShare,
      allowRecording: entity.allowRecording,
      enableChat: entity.enableChat,
    );
  }

  factory VideoMeetingModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return VideoMeetingModel(
      id: doc.id,
      classroomId: data['classroomId'] as String,
      title: data['title'] as String,
      description: data['description'] as String?,
      startTime: (data['startTime'] as Timestamp).toDate(),
      endTime: data['endTime'] != null
          ? (data['endTime'] as Timestamp).toDate()
          : null,
      meetingLink: data['meetingLink'] as String,
      status: data['status'] as String? ?? 'scheduled',
      participants:
          (data['participants'] as List<dynamic>?)
              ?.map((p) => ParticipantModel.fromJson(p as Map<String, dynamic>))
              .toList() ??
          [],
      instructorId: data['instructorId'] as String,
      recordingUrl: data['recordingUrl'] as String?,
      createdAt: (data['createdAt'] as Timestamp).toDate(),
      updatedAt: (data['updatedAt'] as Timestamp).toDate(),
      allowScreenShare: data['allowScreenShare'] as bool? ?? true,
      allowRecording: data['allowRecording'] as bool? ?? true,
      enableChat: data['enableChat'] as bool? ?? true,
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'classroomId': classroomId,
      'title': title,
      'description': description,
      'startTime': Timestamp.fromDate(startTime),
      'endTime': endTime != null ? Timestamp.fromDate(endTime!) : null,
      'meetingLink': meetingLink,
      'status': status,
      'participants': participants
          .map((p) => ParticipantModel.fromEntity(p).toJson())
          .toList(),
      'instructorId': instructorId,
      'recordingUrl': recordingUrl,
      'createdAt': Timestamp.fromDate(createdAt),
      'updatedAt': Timestamp.fromDate(updatedAt),
      'allowScreenShare': allowScreenShare,
      'allowRecording': allowRecording,
      'enableChat': enableChat,
    };
  }
}

/// Meeting chat message model
class MeetingChatMessageModel extends MeetingChatMessageEntity {
  MeetingChatMessageModel({
    required String id,
    required String meetingId,
    required String userId,
    required String userName,
    required String message,
    required DateTime timestamp,
    bool isSystemMessage = false,
  }) : super(
         id: id,
         meetingId: meetingId,
         userId: userId,
         userName: userName,
         message: message,
         timestamp: timestamp,
         isSystemMessage: isSystemMessage,
       );

  factory MeetingChatMessageModel.fromEntity(MeetingChatMessageEntity entity) {
    return MeetingChatMessageModel(
      id: entity.id,
      meetingId: entity.meetingId,
      userId: entity.userId,
      userName: entity.userName,
      message: entity.message,
      timestamp: entity.timestamp,
      isSystemMessage: entity.isSystemMessage,
    );
  }

  factory MeetingChatMessageModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return MeetingChatMessageModel(
      id: doc.id,
      meetingId: data['meetingId'] as String,
      userId: data['userId'] as String,
      userName: data['userName'] as String,
      message: data['message'] as String,
      timestamp: (data['timestamp'] as Timestamp).toDate(),
      isSystemMessage: data['isSystemMessage'] as bool? ?? false,
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'meetingId': meetingId,
      'userId': userId,
      'userName': userName,
      'message': message,
      'timestamp': Timestamp.fromDate(timestamp),
      'isSystemMessage': isSystemMessage,
    };
  }
}
