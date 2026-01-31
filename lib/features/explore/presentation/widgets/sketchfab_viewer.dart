import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import 'sketchfab_webview_mobile.dart'
    if (dart.library.html) 'sketchfab_webview_web.dart';

/// Platform-aware Sketchfab viewer widget
///
/// Uses WebView on mobile platforms and iframe/HtmlElementView on web.
///
/// Security Best Practices:
/// - Only loads content from sketchfab.com domain
/// - JavaScript is enabled only for Sketchfab functionality
/// - Navigation is restricted to Sketchfab URLs
/// - No file access or geolocation permissions
class SketchfabViewer extends StatelessWidget {
  /// Sketchfab model UID
  final String modelUid;

  /// Optional custom embed parameters
  final bool autostart;
  final bool uiThemeDark;
  final bool showControls;
  final bool showInfo;
  final bool transparentBackground;

  /// Callbacks
  final VoidCallback? onLoadComplete;
  final void Function(String error)? onError;

  const SketchfabViewer({
    super.key,
    required this.modelUid,
    this.autostart = true,
    this.uiThemeDark = true,
    this.showControls = true,
    this.showInfo = false,
    this.transparentBackground = false,
    this.onLoadComplete,
    this.onError,
  });

  /// Build the Sketchfab embed URL with parameters
  String get embedUrl {
    final params = <String, String>{
      'autostart': autostart ? '1' : '0',
      'ui_theme': uiThemeDark ? 'dark' : 'light',
      'ui_controls': showControls ? '1' : '0',
      'ui_infos': showInfo ? '1' : '0',
      'ui_stop': '0',
      'ui_watermark': '0',
      'transparent': transparentBackground ? '1' : '0',
      'camera': '0', // Disable camera button
      'preload': '1',
    };

    final queryString = params.entries
        .map((e) => '${e.key}=${e.value}')
        .join('&');

    return 'https://sketchfab.com/models/$modelUid/embed?$queryString';
  }

  @override
  Widget build(BuildContext context) {
    // Validate model UID
    if (modelUid.isEmpty) {
      return _buildErrorWidget('Invalid model ID');
    }

    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: Container(
        color: uiThemeDark ? Colors.black : Colors.white,
        child: SketchfabViewerPlatform(
          embedUrl: embedUrl,
          modelUid: modelUid,
          onLoadComplete: onLoadComplete,
          onError: onError,
        ),
      ),
    );
  }

  Widget _buildErrorWidget(String message) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surfaceVariant,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.error_outline, size: 48, color: AppColors.error),
            const SizedBox(height: 12),
            Text(
              message,
              style: const TextStyle(color: AppColors.textSecondary),
            ),
          ],
        ),
      ),
    );
  }
}

/// Loading placeholder for Sketchfab viewer
class SketchfabLoadingPlaceholder extends StatelessWidget {
  const SketchfabLoadingPlaceholder({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.black,
        borderRadius: BorderRadius.circular(12),
      ),
      child: const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircularProgressIndicator(color: Colors.white, strokeWidth: 2),
            SizedBox(height: 16),
            Text(
              'Loading 3D Model...',
              style: TextStyle(color: Colors.white70, fontSize: 14),
            ),
          ],
        ),
      ),
    );
  }
}
