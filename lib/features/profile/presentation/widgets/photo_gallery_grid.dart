import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../domain/entities/profile_photo_entity.dart';
import '../bloc/profile_photo_bloc.dart';
import '../bloc/profile_photo_event.dart';
import 'photo_card.dart';

/// Grid widget for displaying user photos
class PhotoGalleryGrid extends StatelessWidget {
  final List<ProfilePhotoEntity> photos;
  final ProfilePhotoEntity? primaryPhoto;
  final String userId;

  const PhotoGalleryGrid({
    Key? key,
    required this.photos,
    this.primaryPhoto,
    required this.userId,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        // Primary photo section
        if (primaryPhoto != null)
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Primary Photo',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: CachedNetworkImage(
                      imageUrl: primaryPhoto!.publicUrl,
                      width: double.infinity,
                      height: 250,
                      fit: BoxFit.cover,
                      placeholder: (context, url) => Container(
                        color: Colors.grey[300],
                        child: const Center(child: CircularProgressIndicator()),
                      ),
                      errorWidget: (context, url, error) => Container(
                        color: Colors.grey[300],
                        child: const Icon(Icons.error),
                      ),
                    ),
                  ),
                  if (primaryPhoto!.title != null)
                    Padding(
                      padding: const EdgeInsets.only(top: 8),
                      child: Text(
                        primaryPhoto!.title!,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
        // Gallery title
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
            child: Text(
              'All Photos',
              style: Theme.of(
                context,
              ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
            ),
          ),
        ),
        // Photos grid
        SliverGrid(
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 0.85,
          ),
          delegate: SliverChildBuilderDelegate((context, index) {
            final photo = photos[index];
            return PhotoCard(
              photo: photo,
              isPrimary: photo.photoId == primaryPhoto?.photoId,
              userId: userId,
              onSetPrimary: () {
                context.read<ProfilePhotoBloc>().add(
                  SetPrimaryPhotoEvent(photoId: photo.photoId, userId: userId),
                );
              },
              onDelete: () {
                _showDeleteConfirmation(context, photo);
              },
            );
          }, childCount: photos.length),
        ),
        const SliverToBoxAdapter(child: SizedBox(height: 32)),
      ],
    );
  }

  /// Show confirmation dialog before deleting
  void _showDeleteConfirmation(BuildContext context, ProfilePhotoEntity photo) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Photo?'),
        content: const Text('This action cannot be undone.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              context.read<ProfilePhotoBloc>().add(
                DeletePhotoEvent(photoId: photo.photoId, userId: userId),
              );
              Navigator.pop(context);
            },
            child: const Text('Delete', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }
}
