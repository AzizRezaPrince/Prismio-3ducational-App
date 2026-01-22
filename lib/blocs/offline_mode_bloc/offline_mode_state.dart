import 'package:equatable/equatable.dart';

class OfflineModeState extends Equatable {
  final bool isOfflineModeEnabled;

  const OfflineModeState({this.isOfflineModeEnabled = false});

  OfflineModeState copyWith({bool? isOfflineModeEnabled}) {
    return OfflineModeState(
      isOfflineModeEnabled: isOfflineModeEnabled ?? this.isOfflineModeEnabled,
    );
  }

  @override
  List<Object?> get props => [isOfflineModeEnabled];
}
