import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

import 'blocs/auth_bloc/auth_bloc.dart';
import 'blocs/connectivity_bloc/connectivity_bloc.dart';
import 'blocs/offline_mode_bloc/offline_mode_bloc.dart';
import 'blocs/subscription_bloc/subscription_bloc.dart';
import 'blocs/theme_bloc/theme_bloc.dart';
import 'firebase_options.dart';
import 'repositories/auth_repository.dart';
import 'repositories/offline_data_repository.dart';
import 'repositories/subscription_repository.dart';
import 'repositories/user_repository.dart';
import 'services/firebase_auth_service.dart';
import 'services/firestore_service.dart';
import 'services/local_storage_service.dart';
import 'utils/logger.dart';
import 'utils/notification_util.dart';
import 'app.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  try {
    // Initialize Firebase
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
  } catch (e) {
    print('Firebase initialization error: $e');
  }

  // Configure orientation
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  // Services for Dependency Injection
  final firebaseAuthService = FirebaseAuthService();
  final firestoreService = FirestoreService();
  final localStorageService = LocalStorageService();
  
  try {
    await localStorageService.initialize();
  } catch (e) {
    print('LocalStorage initialization error: $e');
  }

  // Repositories
  final authRepository = AuthRepository(firebaseAuthService: firebaseAuthService);
  final userRepository = UserRepository(firestoreService: firestoreService);
  final subscriptionRepository = SubscriptionRepository();
  final offlineDataRepository = OfflineDataRepository();
  
  try {
    await offlineDataRepository.initialize();
  } catch (e) {
    print('OfflineData initialization error: $e');
  }

  try {
    final flutterLocalNotificationsPlugin = FlutterLocalNotificationsPlugin();
    await NotificationUtil.initialize(flutterLocalNotificationsPlugin);
  } catch (e) {
    print('Notification initialization error: $e');
  }

  runApp(
    MultiRepositoryProvider(
      providers: [
        RepositoryProvider<AuthRepository>(create: (context) => authRepository),
        RepositoryProvider<UserRepository>(create: (context) => userRepository),
        RepositoryProvider<SubscriptionRepository>(
            create: (context) => subscriptionRepository),
        RepositoryProvider<OfflineDataRepository>(
            create: (context) => offlineDataRepository),
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider<AuthBloc>(
            create: (context) => AuthBloc(firebaseAuthService: firebaseAuthService),
          ),
          BlocProvider<ConnectivityBloc>(
            create: (context) => ConnectivityBloc(),
          ),
          BlocProvider<ThemeBloc>(
            create: (context) => ThemeBloc(),
          ),
          BlocProvider<OfflineModeBloc>(
            create: (context) => OfflineModeBloc(),
          ),
          BlocProvider<SubscriptionBloc>(
            create: (context) => SubscriptionBloc(),
          ),
        ],
        child: const PrismioApp(),
      ),
    ),
  );
}

