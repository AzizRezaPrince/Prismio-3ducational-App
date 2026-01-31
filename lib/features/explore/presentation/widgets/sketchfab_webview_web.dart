// ignore: avoid_web_libraries_in_flutter
import 'dart:html' as html;
import 'dart:ui_web' as ui_web;
import 'package:flutter/material.dart';

/// Web implementation of Sketchfab viewer using iframe/HtmlElementView
class SketchfabViewerPlatform extends StatefulWidget {
  final String embedUrl;
  final String modelUid;
  final VoidCallback? onLoadComplete;
  final void Function(String error)? onError;

  const SketchfabViewerPlatform({
    super.key,
    required this.embedUrl,
    required this.modelUid,
    this.onLoadComplete,
    this.onError,
  });

  @override
  State<SketchfabViewerPlatform> createState() =>
      _SketchfabViewerPlatformState();
}

class _SketchfabViewerPlatformState extends State<SketchfabViewerPlatform> {
  late String _viewId;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _viewId =
        'sketchfab-${widget.modelUid}-${DateTime.now().millisecondsSinceEpoch}';
    _registerView();
  }

  void _registerView() {
    // Register the platform view factory
    ui_web.platformViewRegistry.registerViewFactory(_viewId, (int viewId) {
      final iframe = html.IFrameElement()
        ..src = widget.embedUrl
        ..style.border = 'none'
        ..style.width = '100%'
        ..style.height = '100%'
        ..allow = 'autoplay; fullscreen; xr-spatial-tracking'
        ..setAttribute('allowfullscreen', '')
        ..setAttribute('mozallowfullscreen', 'true')
        ..setAttribute('webkitallowfullscreen', 'true')
        // Security attributes
        ..setAttribute(
          'sandbox',
          'allow-scripts allow-same-origin allow-popups allow-forms',
        );

      // Listen for load event
      iframe.onLoad.listen((_) {
        if (mounted) {
          setState(() {
            _isLoading = false;
          });
          widget.onLoadComplete?.call();
        }
      });

      // Listen for error event
      iframe.onError.listen((_) {
        if (mounted) {
          setState(() {
            _isLoading = false;
          });
          widget.onError?.call('Failed to load 3D model');
        }
      });

      return iframe;
    });
  }

  @override
  void didUpdateWidget(SketchfabViewerPlatform oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.embedUrl != widget.embedUrl) {
      // Re-register view with new URL
      setState(() {
        _viewId =
            'sketchfab-${widget.modelUid}-${DateTime.now().millisecondsSinceEpoch}';
        _isLoading = true;
      });
      _registerView();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        HtmlElementView(viewType: _viewId),
        if (_isLoading) _buildLoadingWidget(),
      ],
    );
  }

  Widget _buildLoadingWidget() {
    return Container(
      color: Colors.black,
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
