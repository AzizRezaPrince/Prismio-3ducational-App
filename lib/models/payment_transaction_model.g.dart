// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'payment_transaction_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$PaymentTransactionImpl _$$PaymentTransactionImplFromJson(
        Map<String, dynamic> json) =>
    _$PaymentTransactionImpl(
      id: json['id'] as String,
      userId: json['userId'] as String,
      productId: json['productId'] as String,
      amount: (json['amount'] as num).toDouble(),
      currency: json['currency'] as String,
      status: $enumDecode(_$PaymentStatusEnumMap, json['status']),
      gateway: $enumDecode(_$PaymentGatewayEnumMap, json['gateway']),
      transactionId: json['transactionId'] as String?,
      subscriptionId: json['subscriptionId'] as String?,
      transactionDate: json['transactionDate'] == null
          ? null
          : DateTime.parse(json['transactionDate'] as String),
      createdAt: json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
    );

Map<String, dynamic> _$$PaymentTransactionImplToJson(
        _$PaymentTransactionImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'userId': instance.userId,
      'productId': instance.productId,
      'amount': instance.amount,
      'currency': instance.currency,
      'status': _$PaymentStatusEnumMap[instance.status]!,
      'gateway': _$PaymentGatewayEnumMap[instance.gateway]!,
      'transactionId': instance.transactionId,
      'subscriptionId': instance.subscriptionId,
      'transactionDate': instance.transactionDate?.toIso8601String(),
      'createdAt': instance.createdAt?.toIso8601String(),
    };

const _$PaymentStatusEnumMap = {
  PaymentStatus.pending: 'pending',
  PaymentStatus.completed: 'completed',
  PaymentStatus.failed: 'failed',
  PaymentStatus.refunded: 'refunded',
};

const _$PaymentGatewayEnumMap = {
  PaymentGateway.revenueCat: 'revenuecat',
  PaymentGateway.stripe: 'stripe',
  PaymentGateway.appleAppStore: 'apple_app_store',
  PaymentGateway.googlePlayStore: 'google_play_store',
  PaymentGateway.other: 'other',
};
