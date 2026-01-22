import 'package:flutter_bloc/flutter_bloc.dart';
import '../../utils/logger.dart';
import 'subscription_event.dart';
import 'subscription_state.dart';

class SubscriptionBloc extends Bloc<SubscriptionEvent, SubscriptionState> {
  SubscriptionBloc() : super(const SubscriptionState()) {
    on<SubscriptionLoadStatus>(_onSubscriptionLoadStatus);
    on<SubscriptionStatusChanged>(_onSubscriptionStatusChanged);
  }

  Future<void> _onSubscriptionLoadStatus(
    SubscriptionLoadStatus event,
    Emitter<SubscriptionState> emit,
  ) async {
    emit(state.copyWith(status: SubscriptionStatus.loading));
    try {
      // TODO: Fetch subscription status from RevenueCat or backend
      // For now, we'll set it to inactive by default
      emit(state.copyWith(
        status: SubscriptionStatus.inactive,
        isSubscriptionActive: false,
      ));
    } catch (e) {
      AppLogger.log('Error loading subscription status: $e');
      emit(state.copyWith(
        status: SubscriptionStatus.failure,
        errorMessage: e.toString(),
      ));
    }
  }

  Future<void> _onSubscriptionStatusChanged(
    SubscriptionStatusChanged event,
    Emitter<SubscriptionState> emit,
  ) async {
    final status = event.isActive ? SubscriptionStatus.active : SubscriptionStatus.inactive;
    emit(state.copyWith(
      status: status,
      isSubscriptionActive: event.isActive,
    ));
  }
}
