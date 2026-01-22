import 'package:equatable/equatable.dart';

abstract class OfflineModeEvent extends Equatable {
  const OfflineModeEvent();

  @override
  List<Object?> get props => [];
}

class OfflineModeToggled extends OfflineModeEvent {
  const OfflineModeToggled();
}

class OfflineModeEnabled extends OfflineModeEvent {
  const OfflineModeEnabled();
}

class OfflineModeDisabled extends OfflineModeEvent {
  const OfflineModeDisabled();
}
