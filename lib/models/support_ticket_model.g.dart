// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'support_ticket_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$SupportTicketImpl _$$SupportTicketImplFromJson(Map<String, dynamic> json) =>
    _$SupportTicketImpl(
      id: json['id'] as String,
      userId: json['userId'] as String,
      subject: json['subject'] as String,
      initialMessage: json['initialMessage'] as String,
      status:
          $enumDecodeNullable(_$SupportTicketStatusEnumMap, json['status']) ??
              SupportTicketStatus.open,
      messages: (json['messages'] as List<dynamic>?)
              ?.map((e) => SupportMessage.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      assignedToAdminId: json['assignedToAdminId'] as String?,
      createdAt: json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
      lastUpdatedAt: json['lastUpdatedAt'] == null
          ? null
          : DateTime.parse(json['lastUpdatedAt'] as String),
      closedAt: json['closedAt'] == null
          ? null
          : DateTime.parse(json['closedAt'] as String),
    );

Map<String, dynamic> _$$SupportTicketImplToJson(_$SupportTicketImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'userId': instance.userId,
      'subject': instance.subject,
      'initialMessage': instance.initialMessage,
      'status': _$SupportTicketStatusEnumMap[instance.status]!,
      'messages': instance.messages,
      'assignedToAdminId': instance.assignedToAdminId,
      'createdAt': instance.createdAt?.toIso8601String(),
      'lastUpdatedAt': instance.lastUpdatedAt?.toIso8601String(),
      'closedAt': instance.closedAt?.toIso8601String(),
    };

const _$SupportTicketStatusEnumMap = {
  SupportTicketStatus.open: 'open',
  SupportTicketStatus.inProgress: 'in_progress',
  SupportTicketStatus.resolved: 'resolved',
  SupportTicketStatus.closed: 'closed',
  SupportTicketStatus.waitingForUser: 'waiting_for_user',
};

_$SupportMessageImpl _$$SupportMessageImplFromJson(Map<String, dynamic> json) =>
    _$SupportMessageImpl(
      senderId: json['senderId'] as String,
      content: json['content'] as String,
      timestamp: DateTime.parse(json['timestamp'] as String),
    );

Map<String, dynamic> _$$SupportMessageImplToJson(
        _$SupportMessageImpl instance) =>
    <String, dynamic>{
      'senderId': instance.senderId,
      'content': instance.content,
      'timestamp': instance.timestamp.toIso8601String(),
    };
