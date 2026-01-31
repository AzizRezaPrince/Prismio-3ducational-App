import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../domain/entities/attachment_entity.dart';

/// Widget for managing video attachments in lessons
class VideoAttachmentWidget extends StatefulWidget {
  final String lessonId;
  final List<VideoAttachmentEntity> videos;
  final Function(String videoPath) onVideoSelected;
  final Function(String videoId) onVideoDeleted;
  final bool isLoading;

  const VideoAttachmentWidget({
    Key? key,
    required this.lessonId,
    this.videos = const [],
    required this.onVideoSelected,
    required this.onVideoDeleted,
    this.isLoading = false,
  }) : super(key: key);

  @override
  State<VideoAttachmentWidget> createState() => _VideoAttachmentWidgetState();
}

class _VideoAttachmentWidgetState extends State<VideoAttachmentWidget> {
  late TextEditingController _titleController;
  late TextEditingController _descriptionController;
  String _selectedFormat = 'mp4';

  final List<String> _supportedFormats = [
    'MP4 (.mp4)',
    'AVI (.avi)',
    'MKV (.mkv)',
    'MOV (.mov)',
    'WebM (.webm)',
    'FLV (.flv)',
  ];

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController();
    _descriptionController = TextEditingController();
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(16),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Row(
              children: [
                Icon(Icons.video_library, color: AppColors.primary),
                const SizedBox(width: 12),
                Text(
                  'Lesson Videos',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Video format info
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppColors.primary.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Supported Video Formats:',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: _supportedFormats.map((format) {
                      return Chip(
                        label: Text(format),
                        avatar: Icon(Icons.videocam,
                            size: 16, color: AppColors.primary),
                        backgroundColor: Colors.transparent,
                        side: BorderSide(color: AppColors.primary),
                      );
                    }).toList(),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Video details input
            TextField(
              controller: _titleController,
              decoration: InputDecoration(
                labelText: 'Video Title',
                hintText: 'Enter video title',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                prefixIcon: const Icon(Icons.video_library),
              ),
            ),
            const SizedBox(height: 12),

            // Description
            TextField(
              controller: _descriptionController,
              decoration: InputDecoration(
                labelText: 'Video Description (Optional)',
                hintText: 'Describe the video content',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                prefixIcon: const Icon(Icons.description),
              ),
              maxLines: 3,
            ),
            const SizedBox(height: 12),

            // Format selection
            DropdownButtonFormField<String>(
              value: _selectedFormat,
              decoration: InputDecoration(
                labelText: 'Video Format',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              items: ['mp4', 'avi', 'mkv', 'mov', 'webm', 'flv'].map((fmt) {
                return DropdownMenuItem(
                  value: fmt,
                  child: Text(fmt.toUpperCase()),
                );
              }).toList(),
              onChanged: (value) {
                if (value != null) {
                  setState(() => _selectedFormat = value);
                }
              },
            ),
            const SizedBox(height: 16),

            // Upload button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: widget.isLoading ? null : _selectVideoFile,
                icon: Icon(
                  widget.isLoading
                      ? Icons.hourglass_empty
                      : Icons.upload_file,
                ),
                label: Text(
                  widget.isLoading ? 'Uploading...' : 'Select & Upload Video',
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  padding: const EdgeInsets.symmetric(vertical: 12),
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Existing videos
            if (widget.videos.isNotEmpty) ...[
              Divider(),
              const SizedBox(height: 12),
              Text(
                'Attached Videos (${widget.videos.length})',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
              ),
              const SizedBox(height: 12),
              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: widget.videos.length,
                itemBuilder: (context, index) {
                  final video = widget.videos[index];
                  return _buildVideoTile(context, video);
                },
              ),
            ] else ...[
              Container(
                padding: const EdgeInsets.all(24),
                child: Center(
                  child: Column(
                    children: [
                      Icon(Icons.video_library,
                          size: 48, color: Colors.grey.shade400),
                      const SizedBox(height: 12),
                      Text(
                        'No videos attached yet',
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              color: Colors.grey.shade600,
                            ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Add video content to enhance your lessons',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: Colors.grey.shade500,
                            ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildVideoTile(BuildContext context, VideoAttachmentEntity video) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(8),
      ),
      child: ListTile(
        leading: Stack(
          alignment: Alignment.center,
          children: [
            Container(
              width: 50,
              height: 50,
              decoration: BoxDecoration(
                color: AppColors.primary.withOpacity(0.2),
                borderRadius: BorderRadius.circular(4),
              ),
              child: Center(
                child: Icon(Icons.play_circle_filled,
                    color: AppColors.primary, size: 32),
              ),
            ),
          ],
        ),
        title: Text(video.videoTitle),
        subtitle: Text(
          '${video.formattedDuration} • ${video.formattedSize} • ${video.videoFormat.toUpperCase()}',
          style: Theme.of(context).textTheme.bodySmall,
        ),
        trailing: IconButton(
          icon: const Icon(Icons.delete_outline, color: Colors.red),
          onPressed: () {
            _showDeleteVideoConfirmation(context, video.id);
          },
        ),
        onTap: () {
          _showVideoDetails(context, video);
        },
      ),
    );
  }

  void _selectVideoFile() {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Select Video Source'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.phone_android),
              title: const Text('Choose from Device'),
              onTap: () {
                Navigator.pop(ctx);
                if (_titleController.text.isNotEmpty) {
                  widget.onVideoSelected('');
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Please enter a video title first'),
                    ),
                  );
                }
              },
            ),
            ListTile(
              leading: const Icon(Icons.cloud),
              title: const Text('Upload from Cloud'),
              onTap: () {
                Navigator.pop(ctx);
                if (_titleController.text.isNotEmpty) {
                  widget.onVideoSelected('');
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Please enter a video title first'),
                    ),
                  );
                }
              },
            ),
            ListTile(
              leading: const Icon(Icons.link),
              title: const Text('Embed from URL (YouTube, etc.)'),
              onTap: () {
                Navigator.pop(ctx);
                _showUrlDialog();
              },
            ),
          ],
        ),
      ),
    );
  }

  void _showUrlDialog() {
    final urlController = TextEditingController();
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Embed Video from URL'),
        content: TextField(
          controller: urlController,
          decoration: InputDecoration(
            labelText: 'Video URL',
            hintText: 'https://youtube.com/watch?v=...',
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              if (urlController.text.isNotEmpty) {
                Navigator.pop(ctx);
                widget.onVideoSelected(urlController.text);
              }
            },
            child: const Text('Embed'),
          ),
        ],
      ),
    );
  }

  void _showDeleteVideoConfirmation(BuildContext context, String videoId) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete Video'),
        content: const Text(
          'Are you sure you want to remove this video from the lesson?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(ctx);
              widget.onVideoDeleted(videoId);
            },
            child: const Text('Delete', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  void _showVideoDetails(BuildContext context, VideoAttachmentEntity video) {
    showModalBottomSheet(
      context: context,
      builder: (ctx) => Container(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Video Details',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 16),
            _detailRow(context, 'Title', video.videoTitle),
            _detailRow(context, 'Duration', video.formattedDuration),
            _detailRow(context, 'Size', video.formattedSize),
            _detailRow(context, 'Format', video.videoFormat.toUpperCase()),
            _detailRow(
              context,
              'Uploaded',
              video.uploadedAt.toString().split('.')[0],
            ),
            if (video.description != null)
              _detailRow(context, 'Description', video.description!),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                TextButton.icon(
                  icon: const Icon(Icons.play_arrow),
                  label: const Text('Play'),
                  onPressed: () => Navigator.pop(ctx),
                ),
                TextButton.icon(
                  icon: const Icon(Icons.share),
                  label: const Text('Share'),
                  onPressed: () => Navigator.pop(ctx),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _detailRow(BuildContext context, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: Colors.grey.shade600,
                  fontWeight: FontWeight.w600,
                ),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
        ],
      ),
    );
  }
}
