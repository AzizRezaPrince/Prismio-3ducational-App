import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:get_it/get_it.dart';
import 'package:google_generative_ai/google_generative_ai.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:connectivity_plus/connectivity_plus.dart';

import '../core/constants/api_constants.dart';
import '../core/network/network_info.dart';
import '../core/config/backend_config.dart';
import '../features/auth/data/repositories/auth_repository_impl.dart';
import '../features/auth/data/repositories/mock_auth_repository.dart';
import '../features/auth/domain/repositories/auth_repository.dart';
import '../features/auth/presentation/bloc/auth_bloc.dart';
import '../features/teacher/data/datasources/teacher_api_client.dart';
import '../features/teacher/presentation/bloc/teacher_bloc.dart';
import '../features/explore/data/repositories/mock_explore_repository.dart';
import '../features/explore/domain/repositories/explore_repository.dart';
import '../features/explore/presentation/bloc/explore_bloc.dart';
import '../features/home/presentation/bloc/home_bloc.dart';
// TODO: Uncomment when switching to Firebase repositories
// import '../features/lessons/data/repositories/lessons_repository_impl.dart';
import '../features/lessons/data/repositories/mock_lessons_repository.dart';
import '../features/lessons/domain/repositories/lessons_repository.dart';
import '../features/lessons/presentation/bloc/lessons_bloc.dart';
// TODO: Uncomment when switching to Firebase repositories
// import '../features/quiz/data/repositories/quiz_repository_impl.dart';
import '../features/quiz/data/repositories/mock_quiz_repository.dart';
import '../features/quiz/data/repositories/quiz_repository_impl.dart';
import '../features/quiz/data/datasources/quiz_remote_data_source.dart';
import '../features/quiz/domain/repositories/quiz_repository.dart';
import '../features/quiz/presentation/bloc/quiz_bloc.dart';
import '../services/ai/quiz_generation_service.dart';
import '../features/classroom/data/repositories/mock_meeting_repository.dart';
import '../features/classroom/domain/repositories/meeting_repository.dart';
import '../features/classroom/presentation/bloc/meeting_bloc.dart';
import '../features/classroom/presentation/bloc/video_meeting_bloc.dart';
import '../features/classroom/data/repositories/video_meeting_repository_impl.dart';
import '../features/classroom/domain/repositories/video_meeting_repository.dart';

final GetIt sl = GetIt.instance;

/// Flag to track if Firebase is enabled
bool _firebaseEnabled = false;

/// Initialize all dependencies
Future<void> initializeDependencies({bool firebaseEnabled = true}) async {
  _firebaseEnabled = firebaseEnabled;

  // External
  await _initExternal();

  // Core
  _initCore();

  // Repositories
  _initRepositories();

  // BLoCs
  _initBlocs();
}

Future<void> _initExternal() async {
  // Only register Firebase services if Firebase is enabled
  if (_firebaseEnabled) {
    // Firebase
    sl.registerLazySingleton<FirebaseAuth>(() => FirebaseAuth.instance);
    sl.registerLazySingleton<FirebaseFirestore>(
      () => FirebaseFirestore.instance,
    );
    sl.registerLazySingleton<FirebaseStorage>(() => FirebaseStorage.instance);

    // Google Sign In
    sl.registerLazySingleton<GoogleSignIn>(() => GoogleSignIn());
  }

  // Connectivity
  sl.registerLazySingleton<Connectivity>(() => Connectivity());

  // Gemini AI - use environment variable or placeholder
  // In production, load from secure storage
  const geminiApiKey = 'AIzaSyDwkuKKN_ifzJhIHOp7zQT4VaE6zN5vpa4';
  sl.registerLazySingleton<GenerativeModel>(
    () =>
        GenerativeModel(model: ApiConstants.geminiModel, apiKey: geminiApiKey),
  );

  // Quiz Generation AI Service
  sl.registerLazySingleton<QuizGenerationService>(
    () => QuizGenerationService(apiKey: geminiApiKey),
  );

  // Hive Boxes
  final lessonsBox = await Hive.openBox<Map<dynamic, dynamic>>('lessons_cache');
  sl.registerLazySingleton<Box<Map<dynamic, dynamic>>>(
    () => lessonsBox,
    instanceName: 'lessonsBox',
  );

  // Teacher Backend API Client
  final firebaseAuth = _firebaseEnabled ? FirebaseAuth.instance : null;
  sl.registerLazySingleton<TeacherAPIClient>(
    () => TeacherAPIClient(
      baseUrl: BackendConfig.getBaseUrl(isDevelopment: true),
      firebaseAuth: firebaseAuth,
    ),
  );
}

void _initCore() {
  // Network Info
  sl.registerLazySingleton<NetworkInfo>(
    () => NetworkInfoImpl(connectivity: sl<Connectivity>()),
  );
}

void _initRepositories() {
  if (_firebaseEnabled) {
    // Auth Repository - Use mock on web (Google Sign-In requires client ID setup)
    // For production, add <meta name="google-signin-client_id" content="YOUR_CLIENT_ID" />
    // to web/index.html
    if (kIsWeb) {
      // Use mock auth and quiz for web until Google Sign-In is configured
      sl.registerLazySingleton<AuthRepository>(() => MockAuthRepository());
      sl.registerLazySingleton<QuizRepository>(() => MockQuizRepository());
    } else {
      // Auth Repository - Firebase for native platforms
      sl.registerLazySingleton<AuthRepository>(
        () => AuthRepositoryImpl(
          firebaseAuth: sl<FirebaseAuth>(),
          firestore: sl<FirebaseFirestore>(),
          googleSignIn: sl<GoogleSignIn>(),
          networkInfo: sl<NetworkInfo>(),
        ),
      );

      // Quiz Repository - Firebase implementation with AI service for native platforms
      sl.registerLazySingleton<QuizRemoteDataSource>(
        () => QuizRemoteDataSourceImpl(sl<FirebaseFirestore>()),
      );

      sl.registerLazySingleton<QuizRepository>(
        () => QuizRepositoryImpl(
          firestore: sl<FirebaseFirestore>(),
          networkInfo: sl<NetworkInfo>(),
          geminiModel: sl<GenerativeModel>(),
          auth: sl<FirebaseAuth>(),
        ),
      );
    }

    // Lessons Repository - Use mock for demo (Firestore has no lesson data yet)
    // TODO: Switch to LessonsRepositoryImpl when Firestore data is populated
    sl.registerLazySingleton<LessonsRepository>(() => MockLessonsRepository());

    // Explore Repository - Use mock for demo (Firestore has no explore data yet)
    sl.registerLazySingleton<ExploreRepository>(() => MockExploreRepository());

    // Meeting Repository - Use mock for demo
    sl.registerLazySingleton<MeetingRepository>(() => MockMeetingRepository());

    // Video Meeting Repository - Firebase implementation
    sl.registerLazySingleton<VideoMeetingRepository>(
      () => VideoMeetingRepositoryImpl(firestore: sl<FirebaseFirestore>()),
    );
  } else {
    // Use mock repositories when Firebase is not available
    sl.registerLazySingleton<AuthRepository>(() => MockAuthRepository());
    sl.registerLazySingleton<LessonsRepository>(() => MockLessonsRepository());
    sl.registerLazySingleton<QuizRepository>(() => MockQuizRepository());
    sl.registerLazySingleton<ExploreRepository>(() => MockExploreRepository());
    sl.registerLazySingleton<MeetingRepository>(() => MockMeetingRepository());
  }
}

void _initBlocs() {
  // Auth BLoC - Factory (new instance each time)
  sl.registerFactory<AuthBloc>(
    () => AuthBloc(authRepository: sl<AuthRepository>()),
  );

  // Lessons BLoC - Factory
  sl.registerFactory<LessonsBloc>(
    () => LessonsBloc(lessonsRepository: sl<LessonsRepository>()),
  );

  // Quiz BLoC - Factory
  // Note: userId is optional at creation time, should be set when user logs in
  sl.registerFactory<QuizBloc>(
    () => QuizBloc(
      quizRepository: sl<QuizRepository>(),
      userId: '', // Will be updated when user authenticates
    ),
  );

  // Home BLoC - Factory
  sl.registerFactory<HomeBloc>(
    () => HomeBloc(
      lessonsRepository: sl<LessonsRepository>(),
      quizRepository: sl<QuizRepository>(),
    ),
  );

  // Explore BLoC - Factory
  sl.registerFactory<ExploreBloc>(
    () => ExploreBloc(exploreRepository: sl<ExploreRepository>()),
  );

  // Meeting BLoC - Factory
  sl.registerFactory<MeetingBloc>(
    () => MeetingBloc(meetingRepository: sl<MeetingRepository>()),
  );

  // Video Meeting BLoC - Factory
  sl.registerFactory<VideoMeetingBloc>(
    () => VideoMeetingBloc(repository: sl<VideoMeetingRepository>()),
  );

  // Teacher BLoC - Factory
  sl.registerFactory<TeacherBloc>(
    () => TeacherBloc(apiClient: sl<TeacherAPIClient>()),
  );
}

/// Reset all dependencies (useful for testing)
Future<void> resetDependencies() async {
  await sl.reset();
}
