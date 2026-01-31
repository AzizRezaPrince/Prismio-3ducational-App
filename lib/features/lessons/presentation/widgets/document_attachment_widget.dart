import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../domain/entities/attachment_entity.dart';

/// Widget for managing document file attachments
class DocumentAttachmentWidget extends StatefulWidget {
  final String lessonId;
  final List<FileAttachmentEntity> attachments;
  final Function(String filePath) onFileSelected;
  final Function(String attachmentId) onFileDeleted;
  final bool isLoading;

  const DocumentAttachmentWidget({
    Key? key,
    required this.lessonId,
    this.attachments = const [],
    required this.onFileSelected,
    required this.onFileDeleted,
    this.isLoading = false,
  }) : super(key: key);

  @override
  State<DocumentAttachmentWidget> createState() =>
      _DocumentAttachmentWidgetState();
}

class _DocumentAttachmentWidgetState extends State<DocumentAttachmentWidget> {
  final List<String> _supportedFormats = [
    'PDF (.pdf)',
    'PowerPoint (.pptx)',
    'Word (.docx)',
    'Excel (.xlsx)',
    'Text (.txt)',
    'Google Sheets (xlsx)',
  ];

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
                Icon(Icons.attach_file, color: AppColors.primary),
                const SizedBox(width: 12),
                Text(
                  'Lesson Materials',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Supported formats info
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
                    'Supported Formats:',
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
                        avatar: Icon(Icons.check_circle,
                            size: 18, color: AppColors.primary),
                        backgroundColor: Colors.transparent,
                        side: BorderSide(color: AppColors.primary),
                      );
                    }).toList(),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Upload button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: widget.isLoading
                    ? null
                    : () {
                        // File picker implementation
                        _showFileFormatDialog(context);
                      },
                icon: Icon(
                  widget.isLoading ? Icons.hourglass_empty : Icons.add_circle,
                ),
                label: Text(
                  widget.isLoading ? 'Uploading...' : 'Add Lesson Materials',
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Existing attachments
            if (widget.attachments.isNotEmpty) ...[
              Divider(),
              const SizedBox(height: 12),
              Text(
                'Attached Files (${widget.attachments.length})',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
              ),
              const SizedBox(height: 12),
              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: widget.attachments.length,
                itemBuilder: (context, index) {
                  final attachment = widget.attachments[index];
                  return _buildAttachmentTile(context, attachment);
                },
              ),
            ] else ...[
              Container(
                padding: const EdgeInsets.all(24),
                child: Center(
                  child: Column(
                    children: [
                      Icon(Icons.folder_open,
                          size: 48, color: Colors.grey.shade400),
                      const SizedBox(height: 12),
                      Text(
                        'No materials attached yet',
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              color: Colors.grey.shade600,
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

  Widget _buildAttachmentTile(
    BuildContext context,
    FileAttachmentEntity attachment,
  ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(8),
      ),
      child: ListTile(
        leading: Text(
          attachment.fileIcon,
          style: const TextStyle(fontSize: 24),
        ),
        title: Text(attachment.fileName),
        subtitle: Text(
          '${attachment.formattedSize} • ${attachment.fileType.toUpperCase()}',
          style: Theme.of(context).textTheme.bodySmall,
        ),
        trailing: IconButton(
          icon: const Icon(Icons.delete_outline, color: Colors.red),
          onPressed: () {
            _showDeleteConfirmation(context, attachment.id);
          },
        ),
        onTap: () {
          _showAttachmentDetails(context, attachment);
        },
      ),
    );
  }

  void _showFileFormatDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Select Format to Add'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: _supportedFormats.map((format) {
              return ListTile(
                onTap: () {
                  Navigator.pop(ctx);
                  widget.onFileSelected('');
                },
                title: Text(format),
                leading: const Icon(Icons.description),
              );
            }).toList(),
          ),
        ),
      ),
    );
  }

  void _showDeleteConfirmation(BuildContext context, String attachmentId) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete Material'),
        content: const Text(
          'Are you sure you want to remove this material from the lesson?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(ctx);
              widget.onFileDeleted(attachmentId);
            },
            child: const Text('Delete', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  void _showAttachmentDetails(
    BuildContext context,
    FileAttachmentEntity attachment,
  ) {
    showModalBottomSheet(
      context: context,
      builder: (ctx) => Container(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'File Details',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 16),
            _detailRow(context, 'File Name', attachment.fileName),
            _detailRow(context, 'Format', attachment.fileType.toUpperCase()),
            _detailRow(context, 'Size', attachment.formattedSize),
            _detailRow(
              context,
              'Uploaded',
              attachment.uploadedAt.toString().split('.')[0],
            ),
            if (attachment.description != null)
              _detailRow(context, 'Description', attachment.description!),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                TextButton.icon(
                  icon: const Icon(Icons.download),
                  label: const Text('Download'),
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
