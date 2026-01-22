import 'package:purchases_flutter/purchases_flutter.dart';

import '../generated/l10n.dart';
import 'app_utils.dart';
import 'logger.dart';

/// A helper class for RevenueCat operations.
class RevenueCatHelper {
  /// Fetches available offerings from RevenueCat.
  static Future<Offerings?> fetchOfferings() async {
    try {
      final offerings = await Purchases.getOfferings();
      if (offerings.current != null) {
        AppLogger.log('Fetched current offering: ${offerings.current!.identifier}', level: Level.info);
      } else {
        AppLogger.log('No current offering found.', level: Level.warning);
      }
      return offerings;
    } on PurchasesException catch (e, st) {
      AppLogger.log('Error fetching offerings: ${e.message}', level: Level.error, error: e, stackTrace: st);
      AppUtils.showSnackBar(S.current.errorFetchingSubscriptions);
      return null;
    } catch (e, st) {
      AppLogger.log('An unexpected error occurred while fetching offerings: $e', level: Level.error, error: e, stackTrace: st);
      AppUtils.showSnackBar(S.current.errorFetchingSubscriptions);
      return null;
    }
  }

  /// Purchases a package.
  /// Returns the [CustomerInfo] if successful, null otherwise.
  static Future<CustomerInfo?> purchasePackage(Package package) async {
    try {
      AppLogger.log('Attempting to purchase package: ${package.identifier}', level: Level.info);
      final customerInfo = await Purchases.purchasePackage(package);
      AppLogger.log('Package purchased successfully: ${package.identifier}', level: Level.info);
      return customerInfo;
    } on PurchasesException catch (e, st) {
      AppLogger.log('Error purchasing package: ${e.message}', level: Level.error, error: e, stackTrace: st);
      String errorMessage = S.current.purchaseFailed;
      if (e.code == PurchasesErrorCode.purchaseCancelledError) {
        errorMessage = S.current.purchaseCancelled;
      } else if (e.code == PurchasesErrorCode.storeProblemError) {
        errorMessage = S.current.storeProblem;
      }
      AppUtils.showSnackBar(errorMessage);
      return null;
    } catch (e, st) {
      AppLogger.log('An unexpected error occurred during purchase: $e', level: Level.error, error: e, stackTrace: st);
      AppUtils.showSnackBar(S.current.purchaseFailed);
      return null;
    }
  }

  /// Restores purchases for the current user.
  /// Returns the [CustomerInfo] if successful, null otherwise.
  static Future<CustomerInfo?> restorePurchases() async {
    try {
      AppLogger.log('Attempting to restore purchases.', level: Level.info);
      final customerInfo = await Purchases.restorePurchases();
      AppLogger.log('Purchases restored successfully.', level: Level.info);
      AppUtils.showSnackBar(S.current.purchasesRestored);
      return customerInfo;
    } on PurchasesException catch (e, st) {
      AppLogger.log('Error restoring purchases: ${e.message}', level: Level.error, error: e, stackTrace: st);
      AppUtils.showSnackBar(S.current.restoreFailed);
      return null;
    } catch (e, st) {
      AppLogger.log('An unexpected error occurred during purchase restoration: $e', level: Level.error, error: e, stackTrace: st);
      AppUtils.showSnackBar(S.current.restoreFailed);
      return null;
    }
  }

  /// Checks if the current user has an active subscription.
  static Future<bool> hasActiveSubscription() async {
    try {
      final customerInfo = await Purchases.getCustomerInfo();
      return customerInfo.entitlements.active.isNotEmpty;
    } on PurchasesException catch (e, st) {
      AppLogger.log('Error checking active subscription: ${e.message}', level: Level.error, error: e, stackTrace: st);
      return false;
    } catch (e, st) {
      AppLogger.log('An unexpected error occurred checking active subscription: $e', level: Level.error, error: e, stackTrace: st);
      return false;
    }
  }

  /// Gets the current customer info.
  static Future<CustomerInfo?> getCustomerInfo() async {
    try {
      return await Purchases.getCustomerInfo();
    } on PurchasesException catch (e, st) {
      AppLogger.log('Error getting customer info: ${e.message}', level: Level.error, error: e, stackTrace: st);
      return null;
    } catch (e, st) {
      AppLogger.log('An unexpected error occurred getting customer info: $e', level: Level.error, error: e, stackTrace: st);
      return null;
    }
  }
}
