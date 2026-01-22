import 'dart:async';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'connectivity_event.dart';
import 'connectivity_state.dart';

class ConnectivityBloc extends Bloc<ConnectivityEvent, ConnectivityState> {
  final Connectivity _connectivity = Connectivity();
  late StreamSubscription<ConnectivityResult> _streamSubscription;

  ConnectivityBloc() : super(const ConnectivityState()) {
    on<ConnectivityChanged>(_onConnectivityChanged);
    _streamSubscription = _connectivity.onConnectivityChanged.listen((result) {
      add(ConnectivityChanged(isConnected: result != ConnectivityResult.none));
    });
  }

  Future<void> _onConnectivityChanged(
    ConnectivityChanged event,
    Emitter<ConnectivityState> emit,
  ) async {
    emit(state.copyWith(isConnected: event.isConnected));
  }

  @override
  Future<void> close() {
    _streamSubscription.cancel();
    return super.close();
  }
}
