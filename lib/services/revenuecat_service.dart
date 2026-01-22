import 'package:purchases_flutter/purchases_flutter.dart';

import '../utils/logger.dart';

/// A service class for interacting with RevenueCat SDK.
/// This acts as a wrapper around `purchases_flutter` to centralize subscription logic.
class RevenueCatService {
  /// Ensures the Purchases SDK is configured.
  /// This should be called once at app startup (e.g., in main.dart).
  /// Configuration happens in main.dart to ensure platform-specific keys are handled.

  /// Associates the current user with RevenueCat.
  /// Call this after a user logs in to tie their purchases to their user ID.
  Future<void> identify(String userId) async {
    try {
      await Purchases.logIn(userId);
      AppLogger.log('RevenueCat identified user: $userId', level: Level.info);
    } catch (e, st) {
      AppLogger.log('Error identifying RevenueCat user $userId: $e', level: Level.error, error: e, stackTrace: st);
    }
  }

  /// Logs out the current user from RevenueCat.
  /// Call this when a user logs out of your app.
  Future<void> logout() async {
    try {
      await Purchases.logOut();
      AppLogger.log('RevenueCat user logged out.', level: Level.info);
    } catch (e, st) {
      AppLogger.log('Error logging out RevenueCat user: $e', level: Level.error, error: e, stackTrace: st);
    }
  }

  /// Fetches all available offerings (subscription products) from RevenueCat.
  Future<Offerings?> getOfferings() async {
    try {
      return await Purchases.getOfferings();
    } on PurchasesException catch (e, st) {
      AppLogger.log('RevenueCat error fetching offerings: ${e.message}', level: Level.error, error: e, stackTrace: st);
      return null;
    } catch (e, st) {
      AppLogger.log('Unexpected error fetching offerings: $e', level: Level.error, error: e, stackTrace: st);
      return null;
    }
  }

  /// Initiates a purchase for a given [Package].
  /// Returns the updated [CustomerInfo] upon successful purchase.
  Future<CustomerInfo?> purchasePackage(Package package) async {
    try {
      AppLogger.log('Attempting RevenueCat purchase for package: ${package.identifier}', level: Level.info);
      final CustomerInfo customerInfo = await Purchases.purchasePackage(package);
      AppLogger.log('Purchase successful for package: ${package.identifier}', level: Level.info);
      return customerInfo;
    } on PurchasesException catch (e, st) {
      AppLogger.log('RevenueCat purchase error for ${package.identifier}: ${e.message}', level: Level.error, error: e, stackTrace: st);
      return null;
    } catch (e, st) {
      AppLogger.log('Unexpected error during RevenueCat purchase of ${package.identifier}: $e', level: Level.error, error: e, stackTrace: st);
      return null;
    }
  }

  /// Restores previous purchases for the current user.
  /// Returns the updated [CustomerInfo] upon successful restoration.
  Future<CustomerInfo?> restorePurchases() async {
    try {
      AppLogger.log('Attempting RevenueCat purchase restoration.', level: Level.info);
      final CustomerInfo customerInfo = await Purchases.restorePurchases();
      AppLogger.log('Purchases restored successfully.', level: Level.info);
      return customerInfo;
    } on PurchasesException catch (e, st) {
      AppLogger.log('RevenueCat restore purchases error: ${e.message}', level: Level.error, error: e, stackTrace: st);
      return null;
    } catch (e, st) {
      AppLogger.log('Unexpected error during RevenueCat purchase restoration: $e', level: Level.error, error: e, stackTrace: st);
      return null;
    }
  }

  /// Gets the current customer information, including active entitlements.
  Future<CustomerInfo?> getCustomerInfo() async {
    try {
      return await Purchases.getCustomerInfo();
    } on PurchasesException catch (e, st) {
      AppLogger.log('RevenueCat error getting customer info: ${e.message}', level: Level.error, error: e, stackTrace: st);
      return null;
    } catch (e, st) {
      AppLogger.log('Unexpected error getting customer info: $e', level: Level.error, error: e, stackTrace: st);
      return null;
    }
  }

  /// Checks if the current user has an active premium entitlement.
  Future<bool> hasPremiumAccess() async {
    try {
      final CustomerInfo customerInfo = await Purchases.getCustomerInfo();
      // Replace 'premium' with your actual entitlement ID configured in RevenueCat
      return customerInfo.entitlements.active.containsKey('premium');
    } on PurchasesException catch (e, st) {
      AppLogger.log('RevenueCat error checking premium access: ${e.message}', level: Level.error, error: e, stackTrace: st);
      return false;
    } catch (e, st) {
      AppLogger.log('Unexpected error checking premium access: $e', level: Level.error, error: e, stackTrace: st);
      return false;
    }
  }

  /// Listens to customer info updates (e.g., subscription changes).
  Stream<CustomerInfo> get customerInfoStream => Purchases.getCustomerInfoStream();
}
