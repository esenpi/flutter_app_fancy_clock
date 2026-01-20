part of 'clock_bloc.dart';

abstract class ClockEvent extends Equatable {
  const ClockEvent();

  @override
  List<Object?> get props => [];
}

class ClockStarted extends ClockEvent {}

class NumberReceived extends ClockEvent {
  final int number;

  const NumberReceived(this.number);

  @override
  List<Object?> get props => [number];
}

class PopupClosed extends ClockEvent {}
