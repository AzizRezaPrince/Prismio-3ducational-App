import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../auth/presentation/bloc/auth_bloc.dart';
import '../../../auth/presentation/bloc/auth_state.dart';
import '../bloc/home_bloc.dart';
import '../bloc/home_state.dart';

/// Professional AppBar for the home page
class HomeAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String? title;
  final VoidCallback? onSearchTap;
  final VoidCallback? onProfileTap;
  final VoidCallback? onNotificationTap;

  const HomeAppBar({
    super.key,
    this.title,
    this.onSearchTap,
    this.onProfileTap,
    this.onNotificationTap,
  });

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      elevation: 0,
      scrolledUnderElevation: 1,
      leading: _buildProfileAvatar(context),
      title: _buildTitle(context),
      actions: [
        _buildSearchButton(context),
        _buildSyncIndicator(context),
        const SizedBox(width: 8),
      ],
    );
  }

  Widget _buildProfileAvatar(BuildContext context) {
    return BlocBuilder<AuthBloc, AuthState>(
      builder: (context, state) {
        String? photoUrl;
        String displayName = 'User';

        if (state is AuthAuthenticated) {
          photoUrl = state.user.photoUrl;
          displayName = state.user.displayName;
        }

        return Padding(
          padding: const EdgeInsets.all(8.0),
          child: GestureDetector(
            onTap: onProfileTap,
            child: CircleAvatar(
              radius: 18,
              backgroundColor: AppColors.primary.withOpacity(0.1),
              backgroundImage: photoUrl != null ? NetworkImage(photoUrl) : null,
              child: photoUrl == null
                  ? Text(
                      displayName.isNotEmpty
                          ? displayName[0].toUpperCase()
                          : 'U',
                      style: TextStyle(
                        color: AppColors.primary,
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    )
                  : null,
            ),
          ),
        );
      },
    );
  }

  Widget _buildTitle(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          _getGreeting(),
          style: Theme.of(
            context,
          ).textTheme.bodySmall?.copyWith(color: AppColors.textSecondary),
        ),
        Text(
          title ?? 'Prismio',
          style: Theme.of(
            context,
          ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
        ),
      ],
    );
  }

  Widget _buildSearchButton(BuildContext context) {
    return IconButton(
      icon: const Icon(Icons.search),
      onPressed: onSearchTap,
      tooltip: 'Search lessons',
    );
  }

  Widget _buildSyncIndicator(BuildContext context) {
    return BlocSelector<HomeBloc, HomeState, ({bool isOnline, bool isSyncing})>(
      selector: (state) =>
          (isOnline: state.isOnline, isSyncing: state.isSyncing),
      builder: (context, status) {
        if (status.isSyncing) {
          return Padding(
            padding: const EdgeInsets.all(12.0),
            child: SizedBox(
              width: 20,
              height: 20,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                valueColor: AlwaysStoppedAnimation<Color>(AppColors.primary),
              ),
            ),
          );
        }

        return IconButton(
          icon: Icon(
            status.isOnline
                ? Icons.cloud_done_outlined
                : Icons.cloud_off_outlined,
            color: status.isOnline ? AppColors.success : AppColors.warning,
          ),
          onPressed: onNotificationTap,
          tooltip: status.isOnline ? 'Online' : 'Offline mode',
        );
      },
    );
  }

  String _getGreeting() {
    final hour = DateTime.now().hour;
    if (hour < 12) {
      return 'Good Morning';
    } else if (hour < 17) {
      return 'Good Afternoon';
    } else {
      return 'Good Evening';
    }
  }
}

/// Sliver version of HomeAppBar for use in CustomScrollView
class SliverHomeAppBar extends StatelessWidget {
  final String? title;
  final VoidCallback? onSearchTap;
  final VoidCallback? onProfileTap;
  final VoidCallback? onNotificationTap;
  final bool floating;
  final bool pinned;
  final bool snap;

  const SliverHomeAppBar({
    super.key,
    this.title,
    this.onSearchTap,
    this.onProfileTap,
    this.onNotificationTap,
    this.floating = true,
    this.pinned = false,
    this.snap = true,
  });

  @override
  Widget build(BuildContext context) {
    return SliverAppBar(
      floating: floating,
      pinned: pinned,
      snap: snap && floating,
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      elevation: 0,
      scrolledUnderElevation: 1,
      leading: _buildProfileAvatar(context),
      title: _buildTitle(context),
      actions: [
        _buildSearchButton(context),
        _buildSyncIndicator(context),
        const SizedBox(width: 8),
      ],
    );
  }

  Widget _buildProfileAvatar(BuildContext context) {
    return BlocBuilder<AuthBloc, AuthState>(
      builder: (context, state) {
        String? photoUrl;
        String displayName = 'User';

        if (state is AuthAuthenticated) {
          photoUrl = state.user.photoUrl;
          displayName = state.user.displayName;
        }

        return Padding(
          padding: const EdgeInsets.all(8.0),
          child: GestureDetector(
            onTap: onProfileTap,
            child: CircleAvatar(
              radius: 18,
              backgroundColor: AppColors.primary.withOpacity(0.1),
              backgroundImage: photoUrl != null ? NetworkImage(photoUrl) : null,
              child: photoUrl == null
                  ? Text(
                      displayName.isNotEmpty
                          ? displayName[0].toUpperCase()
                          : 'U',
                      style: TextStyle(
                        color: AppColors.primary,
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    )
                  : null,
            ),
          ),
        );
      },
    );
  }

  Widget _buildTitle(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          _getGreeting(),
          style: Theme.of(
            context,
          ).textTheme.bodySmall?.copyWith(color: AppColors.textSecondary),
        ),
        Text(
          title ?? 'Prismio',
          style: Theme.of(
            context,
          ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
        ),
      ],
    );
  }

  Widget _buildSearchButton(BuildContext context) {
    return IconButton(
      icon: const Icon(Icons.search),
      onPressed: onSearchTap,
      tooltip: 'Search lessons',
    );
  }

  Widget _buildSyncIndicator(BuildContext context) {
    return BlocSelector<HomeBloc, HomeState, ({bool isOnline, bool isSyncing})>(
      selector: (state) =>
          (isOnline: state.isOnline, isSyncing: state.isSyncing),
      builder: (context, status) {
        if (status.isSyncing) {
          return Padding(
            padding: const EdgeInsets.all(12.0),
            child: SizedBox(
              width: 20,
              height: 20,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                valueColor: AlwaysStoppedAnimation<Color>(AppColors.primary),
              ),
            ),
          );
        }

        return IconButton(
          icon: Icon(
            status.isOnline
                ? Icons.cloud_done_outlined
                : Icons.cloud_off_outlined,
            color: status.isOnline ? AppColors.success : AppColors.warning,
          ),
          onPressed: onNotificationTap,
          tooltip: status.isOnline ? 'Online' : 'Offline mode',
        );
      },
    );
  }

  String _getGreeting() {
    final hour = DateTime.now().hour;
    if (hour < 12) {
      return 'Good Morning';
    } else if (hour < 17) {
      return 'Good Afternoon';
    } else {
      return 'Good Evening';
    }
  }
}
