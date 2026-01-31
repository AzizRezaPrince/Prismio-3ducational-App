import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import '../bloc/profile_photo_bloc.dart';
import '../bloc/profile_photo_event.dart';
import '../bloc/profile_photo_state.dart';
import '../widgets/photo_gallery_grid.dart';
import '../widgets/photo_detail_dialog.dart';

/// Page for managing user profile photos
class ProfilePhotoPage extends StatefulWidget {
  final String userId;

  const ProfilePhotoPage({Key? key, required this.userId}) : super(key: key);

  @override
  State<ProfilePhotoPage> createState() => _ProfilePhotoPageState();
}

class _ProfilePhotoPageState extends State<ProfilePhotoPage> {
  late ImagePicker _imagePicker;

  @override
  void initState() {
    super.initState();
    _imagePicker = ImagePicker();
    // Load photos on page load
    context.read<ProfilePhotoBloc>().add(LoadUserPhotos(userId: widget.userId));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Photos'),
        centerTitle: true,
        elevation: 0,
      ),
      body: BlocListener<ProfilePhotoBloc, ProfilePhotoState>(
        listener: (context, state) {
          if (state is ProfilePhotoError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message),
                backgroundColor: Colors.red,
              ),
            );
          } else if (state is PhotoUploaded) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Photo uploaded successfully'),
                backgroundColor: Colors.green,
              ),
            );
            // Reload photos
            context.read<ProfilePhotoBloc>().add(
              LoadUserPhotos(userId: widget.userId),
            );
          } else if (state is PhotoDeleted) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Photo deleted'),
                backgroundColor: Colors.green,
              ),
            );
            // Reload photos
            context.read<ProfilePhotoBloc>().add(
              LoadUserPhotos(userId: widget.userId),
            );
          }
        },
        child: RefreshIndicator(
          onRefresh: () async {
            context.read<ProfilePhotoBloc>().add(
              LoadUserPhotos(userId: widget.userId),
            );
          },
          child: BlocBuilder<ProfilePhotoBloc, ProfilePhotoState>(
            builder: (context, state) {
              if (state is ProfilePhotoLoading) {
                return const Center(child: CircularProgressIndicator());
              } else if (state is UserPhotosLoaded) {
                return PhotoGalleryGrid(
                  photos: state.photos,
                  primaryPhoto: state.primaryPhoto,
                  userId: widget.userId,
                );
              } else if (state is ProfilePhotoEmpty) {
                return Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.image_not_supported,
                        size: 80,
                        color: Colors.grey[400],
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'No photos yet',
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Upload your first profile photo',
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: Colors.grey[600],
                        ),
                      ),
                    ],
                  ),
                );
              } else {
                return const Center(child: Text('Something went wrong'));
              }
            },
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _pickAndUploadPhoto,
        tooltip: 'Add photo',
        child: const Icon(Icons.add_a_photo),
      ),
    );
  }

  /// Pick image and upload
  Future<void> _pickAndUploadPhoto() async {
    try {
      final pickedFile = await _imagePicker.pickImage(
        source: ImageSource.gallery,
      );

      if (pickedFile != null) {
        if (!mounted) return;

        // Show dialog to enter metadata
        _showPhotoDetailsDialog(pickedFile.path);
      }
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Error picking image: $e')));
    }
  }

  /// Show dialog to enter photo title and description
  void _showPhotoDetailsDialog(String photoPath) {
    showDialog<Map<String, String>>(
      context: context,
      builder: (context) => PhotoDetailDialog(
        onSave: (title, description) {
          context.read<ProfilePhotoBloc>().add(
            UploadPhotoEvent(
              userId: widget.userId,
              photoPath: photoPath,
              title: title,
              description: description,
            ),
          );
        },
      ),
    );
  }
}
