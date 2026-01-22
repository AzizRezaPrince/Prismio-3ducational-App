import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import 'blocs/auth_bloc/auth_bloc.dart';
import 'blocs/auth_bloc/auth_state.dart';
import 'blocs/connectivity_bloc/connectivity_bloc.dart';
import 'blocs/connectivity_bloc/connectivity_state.dart';
import 'blocs/offline_mode_bloc/offline_mode_bloc.dart';
import 'blocs/offline_mode_bloc/offline_mode_state.dart';
import 'blocs/subscription_bloc/subscription_bloc.dart';
import 'blocs/subscription_bloc/subscription_event.dart';
import 'blocs/subscription_bloc/subscription_state.dart';
import 'blocs/theme_bloc/theme_bloc.dart';
import 'blocs/theme_bloc/theme_state.dart';
import 'generated/l10n.dart';
import 'router/app_router.dart';
import 'ui/theme/app_theme.dart';
import 'ui/widgets/offline_banner.dart';

class PrismioApp extends StatelessWidget {
  const PrismioApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocListener(
      listeners: [
        BlocListener<AuthBloc, AuthState>(
          listener: (context, state) {
            if (state.status == AuthStatus.authenticated) {
              AppRouter.router.go('/home');
              context.read<SubscriptionBloc>().add(const SubscriptionLoadStatus());
            } else if (state.status == AuthStatus.unauthenticated) {
              AppRouter.router.go('/login');
            } else if (state.status == AuthStatus.initial) {
              AppRouter.router.go('/splash');
            }
          },
        ),
        BlocListener<ConnectivityBloc, ConnectivityState>(
          listener: (context, state) {
            if (!state.isConnected) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(S.current.offlineModeWarning),
                  backgroundColor: Colors.red,
                  duration: const Duration(seconds: 3),
                ),
              );
            }
          },
        ),
        BlocListener<OfflineModeBloc, OfflineModeState>(
          listener: (context, state) {
            // Handle offline mode specific UI changes or data syncing
            if (state.isOfflineModeEnabled) {
              // Potentially show a persistent banner or change UI
            }
          },
        ),
        BlocListener<SubscriptionBloc, SubscriptionState>(
          listener: (context, state) {
            // Handle subscription status changes, e.g., show a dialog for expired subscription
          },
        ),
      ],
      child: BlocBuilder<ThemeBloc, ThemeState>(
        builder: (context, themeState) {
          return MaterialApp.router(
            title: 'Prismio',
            debugShowCheckedModeBanner: false,
            theme: AppTheme.lightTheme,
            darkTheme: AppTheme.darkTheme,
            themeMode: themeState.themeMode,
            routerConfig: AppRouter.router,
            localizationsDelegates: [
              S.delegate,
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            supportedLocales: const [
              Locale('en'),
              Locale('es'),
            ],
            builder: (context, child) {
              return Stack(
                children: [
                  child!,
                  BlocBuilder<ConnectivityBloc, ConnectivityState>(
                    builder: (context, connectivityState) {
                      if (!connectivityState.isConnected) {
                        return Positioned(
                          top: 0,
                          left: 0,
                          right: 0,
                          child: OfflineBanner(
                            message: S.of(context).offlineModeWarning,
                            onTap: () {
                              // Optionally, navigate to offline content screen or show more info
                            },
                          ),
                        );
                      }
                      return const SizedBox.shrink();
                    },
                  ),
                ],
              );
            },
          );
        },
      ),
    );
  }
}
