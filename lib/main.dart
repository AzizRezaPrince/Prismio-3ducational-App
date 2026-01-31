import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'core/theme/app_theme.dart';
import 'di/injection_container.dart' as di;
import 'features/auth/presentation/bloc/auth_bloc.dart';
import 'features/auth/presentation/bloc/auth_event.dart';
import 'features/auth/presentation/bloc/auth_state.dart';
import 'features/classroom/presentation/bloc/video_meeting_bloc.dart';
import 'features/home/presentation/bloc/home_bloc.dart';
import 'features/home/presentation/bloc/home_event.dart';
import 'features/lessons/presentation/bloc/lessons_bloc.dart';
import 'features/quiz/presentation/bloc/quiz_bloc.dart';
import 'firebase_options.dart';
import 'navigation/app_router.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // System UI overlay style
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
    ),
  );

  // Preferred orientations
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  // Initialize Firebase (with error handling for missing config)
  bool firebaseInitialized = false;
  try {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
    firebaseInitialized = true;
  } catch (e) {
    debugPrint('Firebase initialization failed: $e');
    debugPrint('Running in demo mode without Firebase');
  }

  // Initialize Hive
  await Hive.initFlutter();

  // Initialize dependencies (pass firebase status)
  await di.initializeDependencies(firebaseEnabled: firebaseInitialized);

  runApp(const PrismioApp());
}

/// Main Prismio application
class PrismioApp extends StatelessWidget {
  const PrismioApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<AuthBloc>(
          create: (_) => di.sl<AuthBloc>()..add(const AuthCheckRequested()),
        ),
        BlocProvider<LessonsBloc>(create: (_) => di.sl<LessonsBloc>()),
        BlocProvider<QuizBloc>(create: (_) => di.sl<QuizBloc>()),
        BlocProvider<HomeBloc>(
          create: (_) => di.sl<HomeBloc>()..add(const HomeLoadRequested()),
        ),
        BlocProvider<VideoMeetingBloc>(create: (_) => di.sl<VideoMeetingBloc>()),
      ],
      child: BlocBuilder<AuthBloc, AuthState>(
        builder: (context, state) {
          // Consider user authenticated for these states
          final isAuthenticated =
              state is AuthAuthenticated ||
              state is AuthProfileUpdated ||
              state is AuthEmailVerified ||
              state is AuthEmailUpdated ||
              state is AuthPasswordChanged ||
              state is AuthEmailVerificationSent;
          final router = AppRouter(isAuthenticated: isAuthenticated);

          return MaterialApp.router(
            title: 'Prismio',
            debugShowCheckedModeBanner: false,
            theme: AppTheme.lightTheme,
            darkTheme: AppTheme.darkTheme,
            themeMode: ThemeMode.system,
            routerConfig: router.router,
          );
        },
      ),
    );
  }
}

/// Splash screen (shown while checking auth)
class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Logo
            Container(
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                color: Theme.of(context).primaryColor,
                borderRadius: BorderRadius.circular(24),
              ),
              child: const Icon(
                Icons.view_in_ar,
                size: 60,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 24),
            Text(
              'Prismio',
              style: Theme.of(
                context,
              ).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              'Interactive 3D Learning',
              style: Theme.of(
                context,
              ).textTheme.bodyMedium?.copyWith(color: Colors.grey),
            ),
            const SizedBox(height: 48),
            const CircularProgressIndicator(),
          ],
        ),
      ),
    );
  }
}
