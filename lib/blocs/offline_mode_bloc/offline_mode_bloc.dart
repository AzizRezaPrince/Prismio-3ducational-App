import 'package:flutter_bloc/flutter_bloc.dart';
import 'offline_mode_event.dart';
import 'offline_mode_state.dart';

class OfflineModeBloc extends Bloc<OfflineModeEvent, OfflineModeState> {
  OfflineModeBloc() : super(const OfflineModeState()) {
    on<OfflineModeToggled>(_onOfflineModeToggled);
    on<OfflineModeEnabled>(_onOfflineModeEnabled);
    on<OfflineModeDisabled>(_onOfflineModeDisabled);
  }

  Future<void> _onOfflineModeToggled(
    OfflineModeToggled event,
    Emitter<OfflineModeState> emit,
  ) async {
    emit(state.copyWith(isOfflineModeEnabled: !state.isOfflineModeEnabled));
  }

  Future<void> _onOfflineModeEnabled(
    OfflineModeEnabled event,
    Emitter<OfflineModeState> emit,
  ) async {
    emit(state.copyWith(isOfflineModeEnabled: true));
  }

  Future<void> _onOfflineModeDisabled(
    OfflineModeDisabled event,
    Emitter<OfflineModeState> emit,
  ) async {
    emit(state.copyWith(isOfflineModeEnabled: false));
  }
}
