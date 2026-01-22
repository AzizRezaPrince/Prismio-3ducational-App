import 'package:freezed_annotation/freezed_annotation.dart';

part 'leaderboard_entry_model.freezed.dart';
part 'leaderboard_entry_model.g.dart';

/// Represents an entry in the leaderboard.
@freezed
class LeaderboardEntry with _$LeaderboardEntry {
  const factory LeaderboardEntry({
    required String id, // Typically userId
    required String userId,
    required String username,
    required String profileImageUrl,
    required int totalPoints,
    required int rank, // Dynamic, calculated on retrieval
    @Default(0) int lessonsCompleted,
    @Default(0) int quizzesCompleted,
    @Default(0) int achievementsEarned,
    DateTime? lastActivityAt,
  }) = _LeaderboardEntry;

  factory LeaderboardEntry.fromJson(Map<String, dynamic> json) => _$LeaderboardEntryFromJson(json);
}
