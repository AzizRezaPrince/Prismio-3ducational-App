import 'package:flutter/material.dart';

/// Helper utilities for common UI operations
class Helpers {
  Helpers._();

  /// Get greeting based on time of day
  static String getGreeting() {
    final hour = DateTime.now().hour;
    if (hour < 12) {
      return 'Good morning';
    } else if (hour < 17) {
      return 'Good afternoon';
    } else {
      return 'Good evening';
    }
  }

  /// Get category color
  static Color getCategoryColor(String category) {
    switch (category.toLowerCase()) {
      case 'networking':
        return const Color(0xFF3B82F6);
      case 'electronics':
        return const Color(0xFF10B981);
      case 'architecture':
        return const Color(0xFFF59E0B);
      case 'operating systems':
      case 'os':
        return const Color(0xFFEC4899);
      case 'algorithms':
        return const Color(0xFF8B5CF6);
      case 'databases':
        return const Color(0xFF06B6D4);
      default:
        return const Color(0xFF6366F1);
    }
  }

  /// Get difficulty color
  static Color getDifficultyColor(String difficulty) {
    switch (difficulty.toLowerCase()) {
      case 'beginner':
      case 'easy':
        return const Color(0xFF10B981);
      case 'intermediate':
      case 'medium':
        return const Color(0xFFF59E0B);
      case 'advanced':
      case 'hard':
        return const Color(0xFFEF4444);
      default:
        return const Color(0xFF6366F1);
    }
  }

  /// Get score grade
  static String getScoreGrade(int score) {
    if (score >= 90) return 'A+';
    if (score >= 80) return 'A';
    if (score >= 70) return 'B';
    if (score >= 60) return 'C';
    if (score >= 50) return 'D';
    return 'F';
  }

  /// Get score color
  static Color getScoreColor(int score) {
    if (score >= 80) return const Color(0xFF10B981);
    if (score >= 60) return const Color(0xFFF59E0B);
    return const Color(0xFFEF4444);
  }

  /// Format duration
  static String formatDuration(Duration duration) {
    final hours = duration.inHours;
    final minutes = duration.inMinutes.remainder(60);
    final seconds = duration.inSeconds.remainder(60);

    if (hours > 0) {
      return '${hours}h ${minutes}m';
    } else if (minutes > 0) {
      return '${minutes}m ${seconds}s';
    } else {
      return '${seconds}s';
    }
  }

  /// Format number with suffix (e.g., 1.2K, 3.4M)
  static String formatNumber(int number) {
    if (number >= 1000000) {
      return '${(number / 1000000).toStringAsFixed(1)}M';
    } else if (number >= 1000) {
      return '${(number / 1000).toStringAsFixed(1)}K';
    }
    return number.toString();
  }

  /// Check if file is 3D model
  static bool is3DModel(String path) {
    final extension = path.split('.').last.toLowerCase();
    return ['glb', 'gltf', 'obj', 'fbx'].contains(extension);
  }

  /// Get file extension
  static String getFileExtension(String path) {
    return path.split('.').last.toLowerCase();
  }

  /// Generate avatar placeholder color from name
  static Color getAvatarColor(String name) {
    final colors = [
      const Color(0xFF6366F1),
      const Color(0xFF14B8A6),
      const Color(0xFFF59E0B),
      const Color(0xFFEC4899),
      const Color(0xFF8B5CF6),
      const Color(0xFF06B6D4),
      const Color(0xFF10B981),
      const Color(0xFFF97316),
    ];
    final index = name.isEmpty ? 0 : name.codeUnitAt(0) % colors.length;
    return colors[index];
  }
}
