import 'package:freezed_annotation/freezed_annotation.dart';

part 'payment_transaction_model.freezed.dart';
part 'payment_transaction_model.g.dart';

/// Represents a payment transaction, typically for subscriptions or in-app purchases.
@freezed
class PaymentTransaction with _$PaymentTransaction {
  const factory PaymentTransaction({
    required String id,
    required String userId,
    required String productId,
    required double amount,
    required String currency,
    required PaymentStatus status,
    required PaymentGateway gateway, // e.g., RevenueCat, Stripe, Apple, Google
    String? transactionId, // ID from the payment gateway
    String? subscriptionId, // If related to a subscription
    DateTime? transactionDate,
    DateTime? createdAt,
  }) = _PaymentTransaction;

  factory PaymentTransaction.fromJson(Map<String, dynamic> json) => _$PaymentTransactionFromJson(json);
}

/// Defines the status of a payment transaction.
enum PaymentStatus {
  @JsonValue('pending')
  pending,
  @JsonValue('completed')
  completed,
  @JsonValue('failed')
  failed,
  @JsonValue('refunded')
  refunded,
}

/// Defines the payment gateway used for the transaction.
enum PaymentGateway {
  @JsonValue('revenuecat')
  revenueCat,
  @JsonValue('stripe')
  stripe,
  @JsonValue('apple_app_store')
  appleAppStore,
  @JsonValue('google_play_store')
  googlePlayStore,
  @JsonValue('other')
  other,
}
