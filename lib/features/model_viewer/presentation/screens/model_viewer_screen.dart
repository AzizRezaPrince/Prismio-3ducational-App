import 'package:flutter/material.dart';
import 'package:model_viewer_plus/model_viewer_plus.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/extensions.dart';
import '../../domain/entities/model_3d_entity.dart';

/// 3D Model viewer screen
class ModelViewerScreen extends StatefulWidget {
  final String modelId;
  final String? modelUrl;
  final String? title;

  const ModelViewerScreen({
    super.key,
    required this.modelId,
    this.modelUrl,
    this.title,
  });

  @override
  State<ModelViewerScreen> createState() => _ModelViewerScreenState();
}

class _ModelViewerScreenState extends State<ModelViewerScreen> {
  bool _isLoading = true;
  bool _showControls = true;
  bool _autoRotate = true;
  bool _showAnnotations = true;
  String _cameraOrbit = '0deg 75deg 105%';

  // Mock model data - in real app, load from repository
  Model3DEntity? _model;

  @override
  void initState() {
    super.initState();
    _loadModel();
  }

  void _loadModel() {
    // In real implementation, load from repository
    // For now, simulate loading
    Future.delayed(const Duration(milliseconds: 500), () {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: _showControls
          ? AppBar(
              backgroundColor: Colors.black.withValues(alpha: 0.5),
              title: Text(
                widget.title ?? '3D Model',
                style: const TextStyle(color: Colors.white),
              ),
              iconTheme: const IconThemeData(color: Colors.white),
              actions: [
                IconButton(
                  icon: Icon(
                    _autoRotate ? Icons.sync : Icons.sync_disabled,
                    color: Colors.white,
                  ),
                  onPressed: () {
                    setState(() {
                      _autoRotate = !_autoRotate;
                    });
                  },
                  tooltip: _autoRotate ? 'Stop rotation' : 'Auto rotate',
                ),
                IconButton(
                  icon: Icon(
                    _showAnnotations ? Icons.label : Icons.label_off,
                    color: Colors.white,
                  ),
                  onPressed: () {
                    setState(() {
                      _showAnnotations = !_showAnnotations;
                    });
                  },
                  tooltip: _showAnnotations ? 'Hide labels' : 'Show labels',
                ),
                IconButton(
                  icon: const Icon(Icons.view_in_ar, color: Colors.white),
                  onPressed: () {
                    // Launch AR mode
                    context.showSnackBar('AR mode launching...');
                  },
                  tooltip: 'View in AR',
                ),
              ],
            )
          : null,
      body: GestureDetector(
        onTap: () {
          setState(() {
            _showControls = !_showControls;
          });
        },
        child: Stack(
          children: [
            // 3D Model Viewer
            if (widget.modelUrl != null)
              ModelViewer(
                src: widget.modelUrl!,
                alt: widget.title ?? '3D Model',
                autoRotate: _autoRotate,
                autoRotateDelay: 0,
                rotationPerSecond: '30deg',
                cameraControls: true,
                cameraOrbit: _cameraOrbit,
                backgroundColor: Colors.black,
                ar: true,
                arModes: const ['scene-viewer', 'webxr', 'quick-look'],
                arScale: ArScale.auto,
                loading: Loading.eager,
                poster: null,
                shadowIntensity: 1,
                exposure: 1.0,
              )
            else
              _buildPlaceholder(),

            // Loading overlay
            if (_isLoading)
              Container(
                color: Colors.black,
                child: const Center(
                  child: CircularProgressIndicator(color: Colors.white),
                ),
              ),

            // Controls overlay
            if (_showControls) ...[
              // Bottom controls
              Positioned(
                left: 0,
                right: 0,
                bottom: 0,
                child: Container(
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.transparent,
                        Colors.black.withValues(alpha: 0.8),
                      ],
                    ),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // View presets
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          _buildPresetButton(
                            icon: Icons.crop_free,
                            label: 'Front',
                            orbit: '0deg 90deg 105%',
                          ),
                          _buildPresetButton(
                            icon: Icons.rotate_left,
                            label: 'Left',
                            orbit: '-90deg 90deg 105%',
                          ),
                          _buildPresetButton(
                            icon: Icons.rotate_right,
                            label: 'Right',
                            orbit: '90deg 90deg 105%',
                          ),
                          _buildPresetButton(
                            icon: Icons.vertical_align_top,
                            label: 'Top',
                            orbit: '0deg 0deg 105%',
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      // Info button
                      if (_model != null)
                        OutlinedButton.icon(
                          onPressed: _showModelInfo,
                          icon: const Icon(Icons.info_outline),
                          label: const Text('Model Info'),
                          style: OutlinedButton.styleFrom(
                            foregroundColor: Colors.white,
                            side: const BorderSide(color: Colors.white30),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ],

            // Zoom controls
            if (_showControls)
              Positioned(
                right: 16,
                top: 100,
                child: Column(
                  children: [
                    _buildZoomButton(Icons.add, () {
                      // Zoom in
                    }),
                    const SizedBox(height: 8),
                    _buildZoomButton(Icons.remove, () {
                      // Zoom out
                    }),
                    const SizedBox(height: 8),
                    _buildZoomButton(Icons.fit_screen, () {
                      setState(() {
                        _cameraOrbit = '0deg 75deg 105%';
                      });
                    }),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildPlaceholder() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.view_in_ar,
            size: 80,
            color: Colors.white.withValues(alpha: 0.3),
          ),
          const SizedBox(height: 16),
          Text(
            'No model available',
            style: TextStyle(
              color: Colors.white.withValues(alpha: 0.5),
              fontSize: 16,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPresetButton({
    required IconData icon,
    required String label,
    required String orbit,
  }) {
    return InkWell(
      onTap: () {
        setState(() {
          _cameraOrbit = orbit;
        });
      },
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: Colors.white, size: 24),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: const TextStyle(color: Colors.white70, fontSize: 12),
          ),
        ],
      ),
    );
  }

  Widget _buildZoomButton(IconData icon, VoidCallback onPressed) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(8),
      ),
      child: IconButton(
        icon: Icon(icon, color: Colors.white),
        onPressed: onPressed,
      ),
    );
  }

  void _showModelInfo() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return Container(
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
          ),
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: Colors.grey[300],
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              const SizedBox(height: 24),
              Text(
                widget.title ?? '3D Model',
                style: context.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),
              _buildInfoRow('Category', 'Data Structures'),
              _buildInfoRow('Format', 'GLTF'),
              _buildInfoRow('Size', '2.4 MB'),
              _buildInfoRow('Vertices', '12,450'),
              _buildInfoRow('Textures', '3'),
              const SizedBox(height: 24),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      icon: const Icon(Icons.download),
                      label: const Text('Download'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: () {
                        Navigator.pop(context);
                        context.showSnackBar('AR mode launching...');
                      },
                      icon: const Icon(Icons.view_in_ar),
                      label: const Text('View in AR'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: TextStyle(color: AppColors.textSecondary)),
          Text(value, style: const TextStyle(fontWeight: FontWeight.w500)),
        ],
      ),
    );
  }
}
