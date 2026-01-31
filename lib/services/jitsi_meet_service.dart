import 'package:jitsi_meet_flutter_sdk/jitsi_meet_flutter_sdk.dart';

/// Service for managing Jitsi Meet video conferencing
class JitsiMeetService {
  final JitsiMeet _jitsiMeet = JitsiMeet();

  /// Join a Jitsi meeting
  Future<void> joinMeeting({
    required String roomName,
    required String userDisplayName,
    bool audioMuted = false,
    bool videoMuted = false,
  }) async {
    try {
      // Configure meeting options
      var options = JitsiMeetConferenceOptions(
        room: roomName,
        configOverrides: {
          "startWithAudioMuted": audioMuted,
          "startWithVideoMuted": videoMuted,
        },
        featureFlags: {
          "unsaferoomwarning.enabled": false,
          "resolution": 360,
          "ios.screensharing.enabled": true,
          "android.screensharing.enabled": true,
        },
        userInfo: JitsiMeetUserInfo(
          displayName: userDisplayName,
        ),
      );

      // Join the meeting
      await _jitsiMeet.join(options);
    } catch (e) {
      throw Exception('Failed to join meeting: $e');
    }
  }

  /// Set up meeting event listener
  void setMeetingListener(Function(JitsiMeetingEvent) onEvent) {
    // Note: The Jitsi SDK handles events differently. We'll handle events in the screen.
  }

  /// Clean up resources
  void dispose() {
    // Clean up if needed
  }
}
