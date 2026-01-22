import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';

import 'logger.dart';

/// A utility class to monitor and provide current network connectivity status.
class ConnectivityUtil {
  ConnectivityUtil._internal(); // Private constructor for singleton

  static final ConnectivityUtil _instance = ConnectivityUtil._internal();

  factory ConnectivityUtil() => _instance;

  final Connectivity _connectivity = Connectivity();
  StreamController<bool> _connectivityStreamController = StreamController<bool>.broadcast();
  StreamSubscription? _connectivitySubscription;

  /// Stream of connectivity status changes.
  Stream<bool> get connectivityStream => _connectivityStreamController.stream;

  /// Initializes the connectivity monitoring.
  void initialize() {
    _connectivitySubscription = _connectivity.onConnectivityChanged.listen((List<ConnectivityResult> results) {
      final isConnected = results.contains(ConnectivityResult.mobile) ||
          results.contains(ConnectivityResult.wifi) ||
          results.contains(ConnectivityResult.ethernet) ||
          results.contains(ConnectivityResult.vpn);
      _connectivityStreamController.add(isConnected);
      AppLogger.log('Connectivity changed: ${isConnected ? 'Connected' : 'Disconnected'}', level: isConnected ? Level.info : Level.warning);
    });
    // Check initial status
    checkConnectivity();
  }

  /// Disposes the connectivity monitoring.
  void dispose() {
    _connectivitySubscription?.cancel();
    _connectivityStreamController.close();
  }

  /// Checks the current connectivity status.
  /// Returns true if connected to any network (wifi, mobile, ethernet, vpn), false otherwise.
  Future<bool> checkConnectivity() async {
    try {
      final List<ConnectivityResult> results = await _connectivity.checkConnectivity();
      final isConnected = results.contains(ConnectivityResult.mobile) ||
          results.contains(ConnectivityResult.wifi) ||
          results.contains(ConnectivityResult.ethernet) ||
          results.contains(ConnectivityResult.vpn);
      _connectivityStreamController.add(isConnected);
      AppLogger.log('Initial connectivity check: ${isConnected ? 'Connected' : 'Disconnected'}', level: isConnected ? Level.info : Level.warning);
      return isConnected;
    } catch (e, st) {
      AppLogger.log('Error checking connectivity: $e', level: Level.error, error: e, stackTrace: st);
      _connectivityStreamController.add(false); // Assume disconnected on error
      return false;
    }
  }
}
