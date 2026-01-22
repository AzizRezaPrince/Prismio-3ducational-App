import 'package:equatable/equatable.dart';

enum SubscriptionStatus { initial, active, inactive, expired, loading, failure }

class SubscriptionState extends Equatable {
  final SubscriptionStatus status;
  final bool isSubscriptionActive;
  final String? errorMessage;

  const SubscriptionState({
    this.status = SubscriptionStatus.initial,
    this.isSubscriptionActive = false,
    this.errorMessage,
  });

  SubscriptionState copyWith({
    SubscriptionStatus? status,
    bool? isSubscriptionActive,
    String? errorMessage,
  }) {
    return SubscriptionState(
      status: status ?? this.status,
      isSubscriptionActive: isSubscriptionActive ?? this.isSubscriptionActive,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, isSubscriptionActive, errorMessage];
}
