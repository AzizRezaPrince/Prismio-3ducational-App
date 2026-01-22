import 'package:freezed_annotation/freezed_annotation.dart';

part 'subscription_model.freezed.dart';
part 'subscription_model.g.dart';

/// Represents a user's subscription status, typically managed by RevenueCat.
@freezed
class SubscriptionModel with _$SubscriptionModel {
  const factory SubscriptionModel({
    required String id, // ID from RevenueCat (e.g., app user ID)
    required String userId, // Our internal user ID
    required bool isActive,
    String? entitlementId, // The entitlement ID granted
    String? productId, // The product ID purchased
    DateTime? purchaseDate,
    DateTime? expirationDate,
    String? store, // 'app_store', 'play_store', 'stripe', etc.
    // Add other relevant subscription details from RevenueCat
  }) = _SubscriptionModel;

  factory SubscriptionModel.fromJson(Map<String, dynamic> json) => _$SubscriptionModelFromJson(json);
}
