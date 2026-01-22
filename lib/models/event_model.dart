import 'package:freezed_annotation/freezed_annotation.dart';

part 'event_model.freezed.dart';
part 'event_model.g.dart';

/// Represents an event (e.g., live class, webinar, study group).
@freezed
class Event with _$Event {
  const factory Event({
    required String id,
    required String title,
    required String description,
    required String creatorId, // User ID of the organizer (admin/educator)
    required DateTime startTime,
    required DateTime endTime,
    String? imageUrl,
    String? location, // Physical location or virtual meeting link
    @Default([]) List<String> registeredUserIds,
    @Default([]) List<String> tags,
    @Default(false) bool isOnline,
    @Default(false) bool isPremium,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _Event;

  factory Event.fromJson(Map<String, dynamic> json) => _$EventFromJson(json);
}
