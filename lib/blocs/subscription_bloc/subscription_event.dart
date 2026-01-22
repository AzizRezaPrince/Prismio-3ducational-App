import 'package:equatable/equatable.dart';

abstract class SubscriptionEvent extends Equatable {
  const SubscriptionEvent();

  @override
  List<Object?> get props => [];
}

class SubscriptionLoadStatus extends SubscriptionEvent {
  const SubscriptionLoadStatus();
}

class SubscriptionStatusChanged extends SubscriptionEvent {
  final String status;
  final bool isActive;

  const SubscriptionStatusChanged({
    required this.status,
    required this.isActive,
  });

  @override
  List<Object?> get props => [status, isActive];
}
