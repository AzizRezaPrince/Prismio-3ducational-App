import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_webrtc/flutter_webrtc.dart';

/// Widget that displays local camera preview using WebRTC
class LocalVideoView extends StatefulWidget {
  final bool isVideoOn;
  final bool isMuted;
  final Function(bool hasPermission)? onPermissionChanged;
  final Function(String error)? onError;

  const LocalVideoView({
    super.key,
    this.isVideoOn = true,
    this.isMuted = false,
    this.onPermissionChanged,
    this.onError,
  });

  @override
  State<LocalVideoView> createState() => _LocalVideoViewState();
}

class _LocalVideoViewState extends State<LocalVideoView> {
  RTCVideoRenderer? _localRenderer;
  MediaStream? _localStream;
  bool _isInitialized = false;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _initializeRenderer();
  }

  @override
  void didUpdateWidget(LocalVideoView oldWidget) {
    super.didUpdateWidget(oldWidget);

    // Handle video toggle
    if (oldWidget.isVideoOn != widget.isVideoOn) {
      _toggleVideo(widget.isVideoOn);
    }

    // Handle mute toggle
    if (oldWidget.isMuted != widget.isMuted) {
      _toggleAudio(!widget.isMuted);
    }
  }

  Future<void> _initializeRenderer() async {
    try {
      _localRenderer = RTCVideoRenderer();
      await _localRenderer!.initialize();

      if (widget.isVideoOn) {
        await _startLocalStream();
      }

      if (mounted) {
        setState(() => _isInitialized = true);
      }
    } catch (e) {
      _setError('Failed to initialize video: $e');
    }
  }

  Future<void> _startLocalStream() async {
    try {
      final Map<String, dynamic> mediaConstraints = {
        'audio': true,
        'video': kIsWeb
            ? true
            : {'facingMode': 'user', 'width': 1280, 'height': 720},
      };

      _localStream = await navigator.mediaDevices.getUserMedia(
        mediaConstraints,
      );

      if (_localRenderer != null && _localStream != null) {
        _localRenderer!.srcObject = _localStream;

        // Apply current mute state
        _toggleAudio(!widget.isMuted);

        if (mounted) {
          setState(() {
            _errorMessage = null;
          });
          widget.onPermissionChanged?.call(true);
        }
      }
    } catch (e) {
      if (e.toString().contains('Permission') ||
          e.toString().contains('NotAllowedError')) {
        _setError(
          'Camera/microphone permission denied. Please allow access in your browser settings.',
        );
        widget.onPermissionChanged?.call(false);
      } else {
        _setError('Failed to access camera: $e');
      }
    }
  }

  void _toggleVideo(bool enabled) {
    if (_localStream != null) {
      final videoTracks = _localStream!.getVideoTracks();
      for (var track in videoTracks) {
        track.enabled = enabled;
      }
    }
  }

  void _toggleAudio(bool enabled) {
    if (_localStream != null) {
      final audioTracks = _localStream!.getAudioTracks();
      for (var track in audioTracks) {
        track.enabled = enabled;
      }
    }
  }

  void _setError(String message) {
    if (mounted) {
      setState(() => _errorMessage = message);
      widget.onError?.call(message);
    }
  }

  Future<void> _stopLocalStream() async {
    if (_localStream != null) {
      for (var track in _localStream!.getTracks()) {
        await track.stop();
      }
      await _localStream!.dispose();
      _localStream = null;
    }
  }

  @override
  void dispose() {
    _stopLocalStream();
    _localRenderer?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Show error state
    if (_errorMessage != null) {
      return _buildErrorView();
    }

    // Show loading state
    if (!_isInitialized || (_localStream == null && widget.isVideoOn)) {
      return _buildLoadingView();
    }

    // Show video off state
    if (!widget.isVideoOn) {
      return _buildVideoOffView();
    }

    // Show video
    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: RTCVideoView(
        _localRenderer!,
        objectFit: RTCVideoViewObjectFit.RTCVideoViewObjectFitCover,
        mirror: true,
      ),
    );
  }

  Widget _buildLoadingView() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.grey[900],
        borderRadius: BorderRadius.circular(12),
      ),
      child: const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircularProgressIndicator(color: Colors.white),
            SizedBox(height: 16),
            Text('Starting camera...', style: TextStyle(color: Colors.white70)),
          ],
        ),
      ),
    );
  }

  Widget _buildVideoOffView() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.grey[900],
        borderRadius: BorderRadius.circular(12),
      ),
      child: const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.videocam_off, size: 48, color: Colors.white54),
            SizedBox(height: 8),
            Text('Camera off', style: TextStyle(color: Colors.white54)),
          ],
        ),
      ),
    );
  }

  Widget _buildErrorView() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.grey[900],
        borderRadius: BorderRadius.circular(12),
      ),
      padding: const EdgeInsets.all(16),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.videocam_off, size: 48, color: Colors.red),
            const SizedBox(height: 16),
            Text(
              _errorMessage ?? 'Camera error',
              style: const TextStyle(color: Colors.white70),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            ElevatedButton.icon(
              onPressed: () {
                setState(() => _errorMessage = null);
                _startLocalStream();
              },
              icon: const Icon(Icons.refresh),
              label: const Text('Retry'),
            ),
          ],
        ),
      ),
    );
  }
}

/// Simple self view in corner of video call
class SelfVideoView extends StatelessWidget {
  final bool isVideoOn;
  final bool isMuted;
  final String displayName;
  final VoidCallback? onTap;

  const SelfVideoView({
    super.key,
    this.isVideoOn = true,
    this.isMuted = false,
    this.displayName = 'You',
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 120,
        height: 160,
        decoration: BoxDecoration(
          color: Colors.black,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.white24, width: 2),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.3),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Stack(
          children: [
            // Video preview
            Positioned.fill(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: LocalVideoView(isVideoOn: isVideoOn, isMuted: isMuted),
              ),
            ),
            // Name label
            Positioned(
              left: 4,
              right: 4,
              bottom: 4,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(
                  color: Colors.black54,
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Flexible(
                      child: Text(
                        displayName,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 10,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    if (isMuted) ...[
                      const SizedBox(width: 4),
                      const Icon(Icons.mic_off, size: 12, color: Colors.red),
                    ],
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
