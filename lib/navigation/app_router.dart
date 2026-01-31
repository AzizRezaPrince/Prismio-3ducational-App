import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../di/injection_container.dart';
import '../features/auth/presentation/screens/forgot_password_screen.dart';
import '../features/auth/presentation/screens/login_screen.dart';
import '../features/auth/presentation/screens/signup_screen.dart';
import '../features/explore/presentation/screens/explore_screen.dart';
import '../features/explore/presentation/screens/explore_model_detail_screen.dart';
import '../features/lessons/presentation/screens/home_screen.dart';
import '../features/lessons/presentation/screens/lesson_detail_screen.dart';
import '../features/model_viewer/presentation/screens/model_viewer_screen.dart';
import '../features/quiz/presentation/screens/quiz_list_screen.dart';
import '../features/quiz/presentation/screens/quiz_screen.dart';
import '../features/quiz/presentation/bloc/quiz_bloc.dart';
import '../features/quiz/presentation/bloc/quiz_event.dart';
import '../features/profile/presentation/screens/profile_screen.dart';
import '../features/profile/presentation/screens/edit_profile_screen.dart';
import '../features/classroom/presentation/screens/class_list_screen.dart';
import '../features/classroom/presentation/screens/create_meeting_screen.dart';
import '../features/classroom/presentation/screens/video_conference_screen.dart';
import 'main_navigation.dart';

/// Route names
class Routes {
  Routes._();

  // Auth
  static const String login = '/login';
  static const String signUp = '/signup';
  static const String forgotPassword = '/forgot-password';

  // Main
  static const String home = '/';
  static const String lessons = '/lessons';
  static const String lessonDetail = '/lessons/:id';
  static const String search = '/search';

  // Explore
  static const String explore = '/explore';
  static const String exploreModelDetail = '/explore/model';

  // 3D Models
  static const String modelViewer = '/model/:id';

  // Quiz
  static const String quizList = '/quizzes';
  static const String quiz = '/quiz/:id';
  static const String quizResult = '/quiz/:id/result';

  // Classroom / Meetings
  static const String classList = '/classes';
  static const String createMeeting = '/classes/create';
  static const String meetingDetail = '/classes/meeting';
  static const String videoCall = '/classes/call';

  // Profile
  static const String profile = '/profile';
  static const String editProfile = '/edit-profile';
  static const String settings = '/settings';
  static const String analytics = '/analytics';
}

/// App router configuration
class AppRouter {
  final bool isAuthenticated;

  AppRouter({required this.isAuthenticated});

  late final GoRouter router = GoRouter(
    initialLocation: isAuthenticated ? Routes.home : Routes.login,
    debugLogDiagnostics: true,
    routes: [
      // Auth routes
      GoRoute(
        path: Routes.login,
        name: 'login',
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: Routes.signUp,
        name: 'signup',
        builder: (context, state) => const SignUpScreen(),
      ),
      GoRoute(
        path: Routes.forgotPassword,
        name: 'forgotPassword',
        builder: (context, state) => const ForgotPasswordScreen(),
      ),

      // Main navigation shell
      ShellRoute(
        builder: (context, state, child) => MainNavigation(child: child),
        routes: [
          GoRoute(
            path: Routes.home,
            name: 'home',
            builder: (context, state) => const HomeScreen(),
          ),
          GoRoute(
            path: Routes.explore,
            name: 'explore',
            builder: (context, state) => const ExploreScreen(),
          ),
          GoRoute(
            path: Routes.quizList,
            name: 'quizzes',
            builder: (context, state) => const QuizListScreen(),
          ),
          GoRoute(
            path: Routes.profile,
            name: 'profile',
            builder: (context, state) => const ProfileScreen(),
          ),
        ],
      ),

      // Edit Profile route (outside shell)
      GoRoute(
        path: Routes.editProfile,
        name: 'editProfile',
        builder: (context, state) => const EditProfileScreen(),
      ),

      // Explore model detail route (outside shell)
      GoRoute(
        path: '${Routes.exploreModelDetail}/:id',
        name: 'exploreModelDetail',
        builder: (context, state) {
          final id = state.pathParameters['id']!;
          return ExploreModelDetailScreen(modelId: id);
        },
      ),

      // Detail routes (outside shell)
      GoRoute(
        path: Routes.lessonDetail,
        name: 'lessonDetail',
        builder: (context, state) {
          final id = state.pathParameters['id']!;
          return LessonDetailScreen(lessonId: id);
        },
      ),
      GoRoute(
        path: Routes.modelViewer,
        name: 'modelViewer',
        builder: (context, state) {
          final id = state.pathParameters['id']!;
          final extra = state.extra as Map<String, dynamic>?;
          return ModelViewerScreen(
            modelId: id,
            modelUrl: extra?['modelUrl'],
            title: extra?['title'],
          );
        },
      ),
      GoRoute(
        path: Routes.quiz,
        name: 'quiz',
        builder: (context, state) {
          final id = state.pathParameters['id']!;
          return BlocProvider(
            create: (_) => sl<QuizBloc>()..add(QuizStarted(quizId: id)),
            child: QuizScreen(quizId: id),
          );
        },
      ),

      // Classroom routes
      GoRoute(
        path: Routes.classList,
        name: 'classList',
        builder: (context, state) => const ClassListScreen(),
      ),
      GoRoute(
        path: Routes.createMeeting,
        name: 'createMeeting',
        builder: (context, state) => const CreateMeetingScreen(),
      ),
      GoRoute(
        path: '${Routes.meetingDetail}/:id',
        name: 'meetingDetail',
        builder: (context, state) {
          final id = state.pathParameters['id']!;
          return CreateMeetingScreen(meetingId: id);
        },
      ),
      GoRoute(
        path: '${Routes.videoCall}/:id',
        name: 'videoCall',
        builder: (context, state) {
          final id = state.pathParameters['id']!;
          return VideoConferenceScreen(
            meetingId: id,
            userId: 'user123',
            userName: 'User',
            userRole: 'student',
          );
        },
      ),
    ],
    redirect: (context, state) {
      final isLoggingIn =
          state.matchedLocation == Routes.login ||
          state.matchedLocation == Routes.signUp;

      if (!isAuthenticated && !isLoggingIn) {
        return Routes.login;
      }

      if (isAuthenticated && isLoggingIn) {
        return Routes.home;
      }

      return null;
    },
    errorBuilder: (context, state) => Scaffold(
      appBar: AppBar(title: const Text('Page Not Found')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.error_outline, size: 64),
            const SizedBox(height: 16),
            Text(
              'Page not found',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 8),
            Text(state.matchedLocation),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () => context.go(Routes.home),
              child: const Text('Go Home'),
            ),
          ],
        ),
      ),
    ),
  );
}

/// Navigation helper extensions
extension NavigationExtensions on BuildContext {
  void goToLogin() => go(Routes.login);
  void goToSignUp() => go(Routes.signUp);
  void goToHome() => go(Routes.home);
  void goToExplore() => go(Routes.explore);
  void goToExploreModelDetail(String id) =>
      push('${Routes.exploreModelDetail}/$id');
  void goToLessonDetail(String id) => go('/lessons/$id');
  void goToModelViewer(String id, {String? modelUrl, String? title}) {
    go('/model/$id', extra: {'modelUrl': modelUrl, 'title': title});
  }

  void goToQuiz(String id) => go('/quiz/$id');
  void goToProfile() => go(Routes.profile);
  void goToClassList() => go(Routes.classList);
  void goToCreateMeeting() => push(Routes.createMeeting);
  void goToMeetingDetail(String id) => push('${Routes.meetingDetail}/$id');
  void goToVideoCall(String id) => push('${Routes.videoCall}/$id');
}
