// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'leaderboard_entry_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$LeaderboardEntryImpl _$$LeaderboardEntryImplFromJson(
        Map<String, dynamic> json) =>
    _$LeaderboardEntryImpl(
      id: json['id'] as String,
      userId: json['userId'] as String,
      username: json['username'] as String,
      profileImageUrl: json['profileImageUrl'] as String,
      totalPoints: (json['totalPoints'] as num).toInt(),
      rank: (json['rank'] as num).toInt(),
      lessonsCompleted: (json['lessonsCompleted'] as num?)?.toInt() ?? 0,
      quizzesCompleted: (json['quizzesCompleted'] as num?)?.toInt() ?? 0,
      achievementsEarned: (json['achievementsEarned'] as num?)?.toInt() ?? 0,
      lastActivityAt: json['lastActivityAt'] == null
          ? null
          : DateTime.parse(json['lastActivityAt'] as String),
    );

Map<String, dynamic> _$$LeaderboardEntryImplToJson(
        _$LeaderboardEntryImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'userId': instance.userId,
      'username': instance.username,
      'profileImageUrl': instance.profileImageUrl,
      'totalPoints': instance.totalPoints,
      'rank': instance.rank,
      'lessonsCompleted': instance.lessonsCompleted,
      'quizzesCompleted': instance.quizzesCompleted,
      'achievementsEarned': instance.achievementsEarned,
      'lastActivityAt': instance.lastActivityAt?.toIso8601String(),
    };
