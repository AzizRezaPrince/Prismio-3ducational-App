import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../router/routes.dart';
import '../../../ui/theme/app_theme.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile'),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.edit),
            onPressed: () => context.push('${AppRoutes.profile}/edit'),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Profile Picture
            const CircleAvatar(
              radius: 60,
              backgroundColor: AppTheme.primaryColorLight,
              child: Icon(
                Icons.person,
                size: 60,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 16),

            // User Info
            const Text(
              'John Doe', // This would come from user data
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'john.doe@example.com',
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey,
              ),
            ),
            const SizedBox(height: 24),

            // Stats Cards
            Row(
              children: [
                Expanded(
                  child: _buildStatCard('Lessons Completed', '12'),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: _buildStatCard('Quizzes Passed', '8'),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: _buildStatCard('Achievements', '5'),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: _buildStatCard('Study Streak', '7 days'),
                ),
              ],
            ),
            const SizedBox(height: 32),

            // Menu Items
            _buildMenuItem(
              context,
              'Edit Profile',
              Icons.edit,
              () => context.push('${AppRoutes.profile}/edit'),
            ),
            _buildMenuItem(
              context,
              'Settings',
              Icons.settings,
              () => context.push('${AppRoutes.profile}/settings'),
            ),
            _buildMenuItem(
              context,
              'Achievements',
              Icons.emoji_events,
              () => context.push(AppRoutes.achievements),
            ),
            _buildMenuItem(
              context,
              'Subscriptions',
              Icons.subscriptions,
              () => context.push(AppRoutes.subscriptions),
            ),
            _buildMenuItem(
              context,
              'Feedback',
              Icons.feedback,
              () => context.push(AppRoutes.feedback),
            ),
            const Divider(),
            _buildMenuItem(
              context,
              'Sign Out',
              Icons.logout,
              () {
                // Handle sign out
                showDialog(
                  context: context,
                  builder: (context) => AlertDialog(
                    title: const Text('Sign Out'),
                    content: const Text('Are you sure you want to sign out?'),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.of(context).pop(),
                        child: const Text('Cancel'),
                      ),
                      TextButton(
                        onPressed: () {
                          Navigator.of(context).pop();
                          // Add sign out logic here
                          context.go(AppRoutes.login);
                        },
                        child: const Text('Sign Out'),
                      ),
                    ],
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatCard(String title, String value) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Text(
              value,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: AppTheme.primaryColorLight,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              title,
              style: const TextStyle(
                fontSize: 12,
                color: Colors.grey,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMenuItem(BuildContext context, String title, IconData icon, VoidCallback onTap) {
    return ListTile(
      leading: Icon(icon, color: AppTheme.primaryColorLight),
      title: Text(title),
      trailing: const Icon(Icons.chevron_right),
      onTap: onTap,
    );
  }
}
