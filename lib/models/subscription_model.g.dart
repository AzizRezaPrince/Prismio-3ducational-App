// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'subscription_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$SubscriptionModelImpl _$$SubscriptionModelImplFromJson(
        Map<String, dynamic> json) =>
    _$SubscriptionModelImpl(
      id: json['id'] as String,
      userId: json['userId'] as String,
      isActive: json['isActive'] as bool,
      entitlementId: json['entitlementId'] as String?,
      productId: json['productId'] as String?,
      purchaseDate: json['purchaseDate'] == null
          ? null
          : DateTime.parse(json['purchaseDate'] as String),
      expirationDate: json['expirationDate'] == null
          ? null
          : DateTime.parse(json['expirationDate'] as String),
      store: json['store'] as String?,
    );

Map<String, dynamic> _$$SubscriptionModelImplToJson(
        _$SubscriptionModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'userId': instance.userId,
      'isActive': instance.isActive,
      'entitlementId': instance.entitlementId,
      'productId': instance.productId,
      'purchaseDate': instance.purchaseDate?.toIso8601String(),
      'expirationDate': instance.expirationDate?.toIso8601String(),
      'store': instance.store,
    };
