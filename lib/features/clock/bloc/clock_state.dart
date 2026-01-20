part of 'clock_bloc.dart';

class ClockState extends Equatable {
  final int? currentNumber;
  final int? lastPrimeNumber;
  final DateTime? lastPrimeTime;
  final int popupTriggerId;
  final bool popupVisible;

  const ClockState({
    this.currentNumber,
    this.lastPrimeNumber,
    this.lastPrimeTime,
    this.popupTriggerId = 0,
    this.popupVisible = false,
  });

  ClockState copyWith({
    int? currentNumber,
    int? lastPrimeNumber,
    DateTime? lastPrimeTime,
    int? popupTriggerId,
    bool? popupVisible,
  }) {
    return ClockState(
      currentNumber: currentNumber ?? this.currentNumber,
      lastPrimeNumber: lastPrimeNumber ?? this.lastPrimeNumber,
      lastPrimeTime: lastPrimeTime ?? this.lastPrimeTime,
      popupTriggerId: popupTriggerId ?? this.popupTriggerId,
      popupVisible: popupVisible ?? this.popupVisible,
    );
  }

  @override
  List<Object?> get props =>
      [currentNumber, lastPrimeNumber, lastPrimeTime, popupTriggerId, popupVisible];
}
