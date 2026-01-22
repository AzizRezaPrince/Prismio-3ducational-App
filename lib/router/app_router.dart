import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../blocs/auth_bloc/auth_bloc.dart';
import '../blocs/auth_bloc/auth_state.dart';
import '../models/auth_status.dart';
import '../ui/screens/auth/splash_screen.dart';
import '../ui/screens/auth/login_screen.dart';
import '../ui/screens/auth/register_screen.dart';
import '../ui/screens/auth/forgot_password_screen.dart';
import '../ui/screens/home/home_screen.dart';
import '../ui/screens/profile/profile_screen.dart';
import '../ui/screens/profile/edit_profile_screen.dart';
import '../ui/screens/profile/settings_screen.dart';
import '../ui/screens/three_d_models/three_d_model_list_screen.dart';
import '../ui/screens/three_d_models/three_d_model_detail_screen.dart';
import '../ui/screens/lessons/lesson_list_screen.dart';
import '../ui/screens/lessons/lesson_detail_screen.dart';
import '../ui/screens/lessons/lesson_viewer_screen.dart';
import '../ui/screens/quizzes/quiz_list_screen.dart';
import '../ui/screens/quizzes/quiz_detail_screen.dart';
import '../ui/screens/quizzes/quiz_attempt_screen.dart';
import '../ui/screens/quizzes/quiz_result_screen.dart';
import '../ui/screens/classes/class_list_screen.dart';
import '../ui/screens/classes/class_detail_screen.dart';
import '../ui/screens/student_progress/student_progress_screen.dart';
import '../ui/screens/subscriptions/subscription_screen.dart';
import '../ui/screens/admin/admin_dashboard_screen.dart';
import '../ui/screens/admin/user_management_screen.dart';
import '../ui/screens/admin/content_management_screen.dart';
import '../ui/screens/admin/add_edit_lesson_screen.dart';
import '../ui/screens/admin/add_edit_quiz_screen.dart';
import '../ui/screens/admin/add_edit_3d_model_screen.dart';
import '../ui/screens/offline_mode/offline_content_screen.dart';
import '../ui/screens/notifications/notifications_screen.dart';
import '../ui/screens/chat/chat_screen.dart';
import '../ui/screens/search/search_screen.dart';
import '../ui/screens/feedback/feedback_screen.dart';
import '../ui/screens/reporting/reporting_screen.dart';
import '../ui/screens/learning_paths/learning_path_list_screen.dart';
import '../ui/screens/learning_paths/learning_path_detail_screen.dart';
import '../ui/screens/achievements/achievements_screen.dart';
import '../ui/screens/announcements/announcements_screen.dart';
import '../ui/screens/discussion/discussion_list_screen.dart';
import '../ui/screens/discussion/discussion_detail_screen.dart';
import '../ui/screens/events/event_list_screen.dart';
import '../ui/screens/events/event_detail_screen.dart';
import '../ui/screens/leaderboard/leaderboard_screen.dart';
import 'routes.dart';

/// Manages all application routes using GoRouter.
class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: AppRoutes.splash,
    debugLogDiagnostics: true,
    routes: <RouteBase>[
      GoRoute(
        path: AppRoutes.splash,
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: AppRoutes.login,
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: AppRoutes.register,
        builder: (context, state) => const RegisterScreen(),
      ),
      GoRoute(
        path: AppRoutes.forgotPassword,
        builder: (context, state) => const ForgotPasswordScreen(),
      ),
      GoRoute(
        path: AppRoutes.home,
        builder: (context, state) => const HomeScreen(),
        routes: [
          GoRoute(
            path: 'profile',
            builder: (context, state) => const ProfileScreen(),
            routes: [
              GoRoute(
                path: 'edit',
                builder: (context, state) => const EditProfileScreen(),
              ),
              GoRoute(
                path: 'settings',
                builder: (context, state) => const SettingsScreen(),
              ),
            ],
          ),
          GoRoute(
            path: '3d-models',
            builder: (context, state) => const ThreeDModelListScreen(),
            routes: [
              GoRoute(
                path: ':id',
                builder: (context, state) => ThreeDModelDetailScreen(
                  id: state.pathParameters['id']!,
                ),
              ),
            ],
          ),
          GoRoute(
            path: 'lessons',
            builder: (context, state) => const LessonListScreen(),
            routes: [
              GoRoute(
                path: ':id',
                builder: (context, state) => LessonDetailScreen(
                  id: state.pathParameters['id']!,
                ),
                routes: [
                  GoRoute(
                    path: 'view',
                    builder: (context, state) => LessonViewerScreen(
                      id: state.pathParameters['id']!,
                    ),
                  ),
                ],
              ),
            ],
          ),
          GoRoute(
            path: 'quizzes',
            builder: (context, state) => const QuizListScreen(),
            routes: [
              GoRoute(
                path: ':id',
                builder: (context, state) => QuizDetailScreen(
                  id: state.pathParameters['id']!,
                ),
                routes: [
                  GoRoute(
                    path: 'attempt',
                    builder: (context, state) => QuizAttemptScreen(
                      id: state.pathParameters['id']!,
                    ),
                  ),
                  GoRoute(
                    path: 'result/:attemptId',
                    builder: (context, state) => QuizResultScreen(
                      id: state.pathParameters['id']!,
                      attemptId: state.pathParameters['attemptId']!,
                    ),
                  ),
                ],
              ),
            ],
          ),
          GoRoute(
            path: 'classes',
            builder: (context, state) => const ClassListScreen(),
            routes: [
              GoRoute(
                path: ':id',
                builder: (context, state) => ClassDetailScreen(
                  id: state.pathParameters['id']!,
                ),
              ),
            ],
          ),
          GoRoute(
            path: 'student-progress',
            builder: (context, state) => const StudentProgressScreen(),
          ),
          GoRoute(
            path: 'subscriptions',
            builder: (context, state) => const SubscriptionScreen(),
          ),
          GoRoute(
            path: 'admin',
            builder: (context, state) => const AdminDashboardScreen(),
            routes: [
              GoRoute(
                path: 'users',
                builder: (context, state) => const UserManagementScreen(),
              ),
              GoRoute(
                path: 'content',
                builder: (context, state) => const ContentManagementScreen(),
                routes: [
                  GoRoute(
                    path: 'lessons/add',
                    builder: (context, state) => const AddEditLessonScreen(),
                  ),
                  GoRoute(
                    path: 'lessons/edit/:id',
                    builder: (context, state) => AddEditLessonScreen(
                      id: state.pathParameters['id']!,
                    ),
                  ),
                  GoRoute(
                    path: 'quizzes/add',
                    builder: (context, state) => const AddEditQuizScreen(),
                  ),
                  GoRoute(
                    path: 'quizzes/edit/:id',
                    builder: (context, state) => AddEditQuizScreen(
                      id: state.pathParameters['id']!,
                    ),
                  ),
                  GoRoute(
                    path: '3d-models/add',
                    builder: (context, state) => const AddEditThreeDModelScreen(),
                  ),
                  GoRoute(
                    path: '3d-models/edit/:id',
                    builder: (context, state) => AddEditThreeDModelScreen(
                      id: state.pathParameters['id']!,
                    ),
                  ),
                ],
              ),
            ],
          ),
          GoRoute(
            path: 'offline-content',
            builder: (context, state) => const OfflineContentScreen(),
          ),
          GoRoute(
            path: 'notifications',
            builder: (context, state) => const NotificationsScreen(),
          ),
          GoRoute(
            path: 'chat',
            builder: (context, state) => const ChatScreen(),
          ),
          GoRoute(
            path: 'search',
            builder: (context, state) => const SearchScreen(),
          ),
          GoRoute(
            path: 'feedback',
            builder: (context, state) => const FeedbackScreen(),
          ),
          GoRoute(
            path: 'reporting',
            builder: (context, state) => const ReportingScreen(),
          ),
          GoRoute(
            path: 'learning-paths',
            builder: (context, state) => const LearningPathListScreen(),
            routes: [
              GoRoute(
                path: ':id',
                builder: (context, state) => LearningPathDetailScreen(
                  id: state.pathParameters['id']!,
                ),
              ),
            ],
          ),
          GoRoute(
            path: 'achievements',
            builder: (context, state) => const AchievementsScreen(),
          ),
          GoRoute(
            path: 'announcements',
            builder: (context, state) => const AnnouncementsScreen(),
          ),
          GoRoute(
            path: 'discussions',
            builder: (context, state) => const DiscussionListScreen(),
            routes: [
              GoRoute(
                path: ':id',
                builder: (context, state) => DiscussionDetailScreen(
                  id: state.pathParameters['id']!,
                ),
              ),
            ],
          ),
          GoRoute(
            path: 'events',
            builder: (context, state) => const EventListScreen(),
            routes: [
              GoRoute(
                path: ':id',
                builder: (context, state) => EventDetailScreen(
                  id: state.pathParameters['id']!,
                ),
              ),
            ],
          ),
          GoRoute(
            path: 'leaderboard',
            builder: (context, state) => const LeaderboardScreen(),
          ),
        ],
      ),
    ],
    redirect: (BuildContext context, GoRouterState state) {
      // For now, simplify the redirect logic to avoid context issues
      // This can be improved later with proper dependency injection
      return null;
    },
    refreshListenable: null, // TODO: Fix refresh listenable
  );
}

/// A `Listenable` that notifies listeners when the `AuthBloc` state changes.
class GoRouterRefreshStream extends ChangeNotifier {
  GoRouterRefreshStream(Stream<AuthState> stream) {
    _subscription = stream.listen((_) => notifyListeners());
  }

  late final StreamSubscription<AuthState> _subscription;

  @override
  void dispose() {
    _subscription.cancel();
    super.dispose();
  }
}
