import 'package:freezed_annotation/freezed_annotation.dart';

part 'support_ticket_model.freezed.dart';
part 'support_ticket_model.g.dart';

/// Represents a support ticket submitted by a user.
@freezed
class SupportTicket with _$SupportTicket {
  const factory SupportTicket({
    required String id,
    required String userId,
    required String subject,
    required String initialMessage,
    @Default(SupportTicketStatus.open) SupportTicketStatus status,
    @Default([]) List<SupportMessage> messages, // History of communication
    String? assignedToAdminId,
    DateTime? createdAt,
    DateTime? lastUpdatedAt,
    DateTime? closedAt,
  }) = _SupportTicket;

  factory SupportTicket.fromJson(Map<String, dynamic> json) => _$SupportTicketFromJson(json);
}

/// Represents a single message within a support ticket.
@freezed
class SupportMessage with _$SupportMessage {
  const factory SupportMessage({
    required String senderId, // User ID or Admin ID
    required String content,
    required DateTime timestamp,
  }) = _SupportMessage;

  factory SupportMessage.fromJson(Map<String, dynamic> json) => _$SupportMessageFromJson(json);
}

/// Defines the status of a support ticket.
enum SupportTicketStatus {
  @JsonValue('open')
  open,
  @JsonValue('in_progress')
  inProgress,
  @JsonValue('resolved')
  resolved,
  @JsonValue('closed')
  closed,
  @JsonValue('waiting_for_user')
  waitingForUser,
}
