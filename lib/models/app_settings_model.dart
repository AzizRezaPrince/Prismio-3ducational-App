import 'package:freezed_annotation/freezed_annotation.dart';

part 'app_settings_model.freezed.dart';
part 'app_settings_model.g.dart';

/// Represents global application settings, typically managed by an admin.
@freezed
class AppSettings with _$AppSettings {
  const factory AppSettings({
    @Default('global_settings') String id, // Singleton ID
    @Default(false) bool maintenanceMode,
    String? maintenanceMessage,
    @Default(false) bool allowNewRegistrations,
    @Default([]) List<String> featuredContentIds, // e.g., Lesson IDs, 3D Model IDs
    @Default(false) bool enableGeminiAI,
    @Default(false) bool enableRevenueCat,
    @Default(false) bool enableDiscussionForums,
    @Default(false) bool enableLeaderboard,
    DateTime? lastUpdatedAt,
  }) = _AppSettings;

  factory AppSettings.fromJson(Map<String, dynamic> json) => _$AppSettingsFromJson(json);
}
