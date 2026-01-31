import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../navigation/app_router.dart';
import '../bloc/home_bloc.dart';
import '../bloc/home_event.dart';
import '../bloc/home_state.dart';

/// Enhanced bottom navigation bar with BLoC integration
class HomeBottomNavBar extends StatelessWidget {
  const HomeBottomNavBar({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocSelector<HomeBloc, HomeState, int>(
      selector: (state) => state.selectedTabIndex,
      builder: (context, selectedIndex) {
        return NavigationBar(
          selectedIndex: selectedIndex,
          onDestinationSelected: (index) => _onItemTapped(context, index),
          elevation: 3,
          shadowColor: Colors.black26,
          indicatorColor: AppColors.primary.withOpacity(0.15),
          destinations: [
            const NavigationDestination(
              icon: Icon(Icons.home_outlined),
              selectedIcon: Icon(Icons.home),
              label: 'Home',
            ),
            const NavigationDestination(
              icon: Icon(Icons.school_outlined),
              selectedIcon: Icon(Icons.school),
              label: 'Learn',
            ),
            NavigationDestination(
              icon: Stack(
                children: [
                  const Icon(Icons.view_in_ar_outlined),
                  Positioned(
                    right: -2,
                    top: -2,
                    child: Container(
                      padding: const EdgeInsets.all(2),
                      decoration: BoxDecoration(
                        color: AppColors.primary,
                        shape: BoxShape.circle,
                      ),
                      constraints: const BoxConstraints(
                        minWidth: 8,
                        minHeight: 8,
                      ),
                    ),
                  ),
                ],
              ),
              selectedIcon: const Icon(Icons.view_in_ar),
              label: 'Explore',
            ),
            const NavigationDestination(
              icon: Icon(Icons.quiz_outlined),
              selectedIcon: Icon(Icons.quiz),
              label: 'Quizzes',
            ),
            const NavigationDestination(
              icon: Icon(Icons.person_outline),
              selectedIcon: Icon(Icons.person),
              label: 'Profile',
            ),
          ],
        );
      },
    );
  }

  void _onItemTapped(BuildContext context, int index) {
    // Update BLoC state
    context.read<HomeBloc>().add(HomeTabChanged(tabIndex: index));

    // Navigate to the appropriate route
    switch (index) {
      case 0:
        context.go(Routes.home);
        break;
      case 1:
        context.go(Routes.home); // Learn - same as home with lessons focus
        break;
      case 2:
        context.go(Routes.home); // Explore 3D/AR - would navigate to models
        break;
      case 3:
        context.go(Routes.quizList);
        break;
      case 4:
        context.go(Routes.profile);
        break;
    }
  }
}

/// Simplified bottom nav that uses GoRouter location for index calculation
class SimpleBottomNavBar extends StatelessWidget {
  const SimpleBottomNavBar({super.key});

  @override
  Widget build(BuildContext context) {
    return NavigationBar(
      selectedIndex: _calculateSelectedIndex(context),
      onDestinationSelected: (index) => _onItemTapped(context, index),
      elevation: 3,
      shadowColor: Colors.black26,
      indicatorColor: AppColors.primary.withOpacity(0.15),
      destinations: const [
        NavigationDestination(
          icon: Icon(Icons.home_outlined),
          selectedIcon: Icon(Icons.home),
          label: 'Home',
        ),
        NavigationDestination(
          icon: Icon(Icons.school_outlined),
          selectedIcon: Icon(Icons.school),
          label: 'Learn',
        ),
        NavigationDestination(
          icon: Icon(Icons.view_in_ar_outlined),
          selectedIcon: Icon(Icons.view_in_ar),
          label: 'Explore',
        ),
        NavigationDestination(
          icon: Icon(Icons.quiz_outlined),
          selectedIcon: Icon(Icons.quiz),
          label: 'Quizzes',
        ),
        NavigationDestination(
          icon: Icon(Icons.person_outline),
          selectedIcon: Icon(Icons.person),
          label: 'Profile',
        ),
      ],
    );
  }

  int _calculateSelectedIndex(BuildContext context) {
    final location = GoRouterState.of(context).matchedLocation;
    if (location == Routes.home) return 0;
    if (location.startsWith('/learn')) return 1;
    if (location.startsWith('/explore') || location.startsWith('/model'))
      return 2;
    if (location == Routes.quizList || location.startsWith('/quiz')) return 3;
    if (location == Routes.profile) return 4;
    return 0;
  }

  void _onItemTapped(BuildContext context, int index) {
    switch (index) {
      case 0:
        context.go(Routes.home);
        break;
      case 1:
        context.go(Routes.home); // Learn section
        break;
      case 2:
        context.go(Routes.home); // Explore 3D/AR
        break;
      case 3:
        context.go(Routes.quizList);
        break;
      case 4:
        context.go(Routes.profile);
        break;
    }
  }
}
