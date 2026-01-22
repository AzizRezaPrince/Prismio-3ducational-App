# Prismio - 3D Educational App

A comprehensive Flutter educational application that leverages 3D models, interactive quizzes, and AI-powered learning features to create an immersive educational experience.

## 📱 Features

- **3D Model Visualization**: Interactive 3D model viewer for educational content
- **Interactive Quizzes**: Comprehensive quiz system with real-time feedback
- **AI-Powered Learning**: Gemini AI integration for personalized learning assistance
- **Offline Mode**: Download content for offline access
- **User Management**: Authentication and profile management
- **Learning Paths**: Structured learning journeys for students
- **Real-time Chat**: In-app messaging and discussion features
- **Progress Tracking**: Detailed student progress analytics
- **Subscription System**: Premium features via RevenueCat
- **Multi-language Support**: English and Spanish localization
- **Push Notifications**: Firebase Cloud Messaging integration
- **Dark/Light Theme**: Dynamic theme switching

## 🛠️ Tech Stack

- **Framework**: Flutter 3.24.0+
- **Language**: Dart 3.2.0+
- **Backend**: Firebase (Auth, Firestore, Storage, Messaging)
- **AI**: Google Generative AI (Gemini)
- **Monetization**: RevenueCat
- **Local Storage**: SharedPreferences
- **State Management**: BLoC (flutter_bloc)
- **Routing**: GoRouter
- **3D Models**: model_viewer_plus
- **Notifications**: flutter_local_notifications
- **Video**: Chewie

## 📋 Prerequisites

- Flutter SDK 3.24.0 or higher
- Dart SDK 3.2.0 or higher
- Android SDK (for Android development)
- Firebase project
- Google Gemini API key
- RevenueCat account (optional)
- 3D Model API credentials (optional)

## 🚀 Getting Started

### 1. Clone the Repository

```bash
git clone https://github.com/AzizRezaPrince/Prismio-3ducational-App.git
cd Prismio-3ducational-App
```

### 2. Install Dependencies

```bash
flutter pub get
```

### 3. Configure Firebase

#### Option A: Using FlutterFire CLI (Recommended)

```bash
dart pub global activate flutterfire_cli
flutterfire configure
```

#### Option B: Manual Configuration

1. Go to [Firebase Console](https://console.firebase.google.com)
2. Create a new project
3. Add Android and iOS apps
4. Download `google-services.json` for Android
5. Update `lib/firebase_options.dart` with your credentials

### 4. Environment Configuration

Create a `.env` file in the project root:

```env
REVENUECAT_APPLE_API_KEY=your_apple_api_key
REVENUECAT_GOOGLE_API_KEY=your_google_api_key
GEMINI_API_KEY=your_gemini_api_key
THREE_D_MODEL_API_KEY=your_3d_model_api_key
THREE_D_MODEL_API_BASE_URL=https://api.sketchfab.com/v3
```

### 5. Generate Code

```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

### 6. Run the App

```bash
# Development
flutter run

# Release
flutter run --release
```

## 🏗️ Project Structure

```
lib/
├── blocs/                    # BLoC state management
│   ├── auth_bloc/
│   ├── connectivity_bloc/
│   ├── offline_mode_bloc/
│   ├── subscription_bloc/
│   └── theme_bloc/
├── models/                   # Data models
│   ├── user_model.dart
│   ├── lesson_model.dart
│   ├── quiz_model.dart
│   └── ...
├── repositories/             # Data layer
│   ├── auth_repository.dart
│   ├── user_repository.dart
│   ├── subscription_repository.dart
│   └── ...
├── services/                 # External services
│   ├── firebase_auth_service.dart
│   ├── firestore_service.dart
│   ├── firebase_storage_service.dart
│   ├── gemini_ai_service.dart
│   ├── revenuecat_service.dart
│   └── three_d_model_api_service.dart
├── ui/
│   ├── screens/              # App screens
│   ├── widgets/              # Reusable widgets
│   ├── theme/                # Theme configuration
│   └── ...
├── utils/                    # Utility functions
│   ├── logger.dart
│   ├── notification_util.dart
│   ├── permission_util.dart
│   ├── offline_manager.dart
│   └── ...
├── router/                   # Navigation routes
├── generated/                # Generated localization files
├── l10n/                     # Localization files
├── assets/                   # Images, icons, lottie
├── app.dart                  # Main app widget
├── main.dart                 # App entry point
└── firebase_options.dart     # Firebase configuration
```

## 📦 Build APK

### Debug APK
```bash
flutter build apk --debug
```

### Release APK
```bash
flutter clean
flutter pub get
flutter build apk --release
```

The APK will be generated at: `build/app/outputs/flutter-apk/app-release.apk`

## 🔐 API Keys & Secrets

This project requires several API keys. Do NOT commit these to version control:

1. **Firebase Credentials**: Configure via FlutterFire CLI
2. **Gemini API Key**: Get from [Google AI Studio](https://aistudio.google.com)
3. **RevenueCat API Key**: Get from [RevenueCat Dashboard](https://dashboard.revenuecat.com)
4. **3D Model API Key**: Get from your 3D model service provider

Store these in the `.env` file (gitignored).

## 🔄 State Management

The app uses **BLoC** pattern for state management:

- **AuthBloc**: Handles authentication state
- **ConnectivityBloc**: Monitors internet connectivity
- **ThemeBloc**: Manages app theme (light/dark)
- **OfflineModeBloc**: Handles offline mode state
- **SubscriptionBloc**: Manages subscription status

## 🌐 Localization

The app supports English and Spanish. Strings are managed in:
- `lib/l10n/app_en.arb` (English)
- `lib/l10n/app_es.arb` (Spanish)

To add new strings:
1. Add to `.arb` files
2. Run: `flutter pub get`
3. Use via: `S.of(context).stringKey`

## 📱 Firebase Setup

### Required Firebase Services:

1. **Authentication**: Email/Password, Google Sign-In
2. **Firestore Database**: For storing app data
3. **Storage**: For storing images and videos
4. **Cloud Messaging**: For push notifications
5. **Realtime Database** (Optional): For real-time features

### Security Rules:

- Firestore rules: `firestore.rules`
- Storage rules: `storage.rules`

## 🧪 Testing

```bash
# Run all tests
flutter test

# Run specific test file
flutter test test/widget_test.dart

# Run with coverage
flutter test --coverage
```

## 🐛 Troubleshooting

### Build Issues

```bash
# Clean build
flutter clean

# Get fresh dependencies
flutter pub get

# Rebuild generated files
flutter pub run build_runner build --delete-conflicting-outputs
```

### Firebase Issues

- Ensure `google-services.json` is in `android/app/`
- Run `flutterfire configure` to regenerate config
- Check Firebase Console for correct project settings

### Plugin Issues

```bash
# Update all dependencies
flutter pub upgrade

# Check for plugin issues
flutter pub get
flutter doctor
```

## 📄 Available Scripts

### In pubspec.yaml:
```yaml
# Code generation
flutter pub run build_runner build

# Run tests
flutter test

# Build APK
flutter build apk --release

# Build iOS
flutter build ios --release
```

## 🤝 Contributing

Contributions are welcome! Please follow these steps:

1. Fork the repository
2. Create your feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

## 📝 Code Style

- Follow [Dart style guide](https://dart.dev/guides/language/effective-dart/style)
- Use meaningful variable names
- Add comments for complex logic
- Format code: `dart format .`
- Analyze code: `dart analyze`

## 📊 Project Architecture

```
Data Layer (Models, Repositories)
    ↓
Business Logic Layer (BLoCs)
    ↓
Presentation Layer (UI, Widgets)
    ↓
External Services (Firebase, APIs)
```

## 🔐 Security Best Practices

- Never commit API keys or secrets
- Use `.env` for sensitive data
- Enable Firebase Security Rules
- Use HTTPS for all API calls
- Validate user input
- Sanitize data before storage

## 📞 Support

For issues and questions:
- Open an issue on GitHub
- Check existing issues for solutions
- Contact: arprincedabbu@gmail.com

## 📄 License

This project is licensed under the MIT License - see the LICENSE file for details.

## 🙏 Acknowledgments

- Flutter team for the amazing framework
- Firebase for backend services
- Google AI for Gemini API
- RevenueCat for monetization
- All contributors and users

## 📈 Version History

### v1.0.0 (Current)
- Initial release
- 3D model visualization
- Quiz system
- User authentication
- Progress tracking
- Offline mode support

---

**Made with ❤️ by AzizRezaPrince**

Last Updated: January 22, 2026
