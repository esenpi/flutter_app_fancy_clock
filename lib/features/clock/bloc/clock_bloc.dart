import 'dart:async';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import '../../../core/utils/prime_utils.dart';
import '../repository/random_number_repository.dart';

part 'clock_event.dart';
part 'clock_state.dart';

class ClockBloc extends Bloc<ClockEvent, ClockState> {
  final RandomNumberRepository _repository = RandomNumberRepository();
  late final Timer _timer;

  ClockBloc() : super(const ClockState()) {
    on<ClockStarted>(_onStarted);
    on<NumberReceived>(_onNumberReceived);
    on<PopupClosed>(_onPopupClosed);
  }

  void _onStarted(ClockStarted event, Emitter<ClockState> emit) {
    _timer = Timer.periodic(const Duration(seconds: 10), (_) async {
      try {
        final number = await _repository.fetchRandomNumber();
        add(NumberReceived(number));
      } catch (_) {}
    });
  }

  void _onNumberReceived(NumberReceived event, Emitter<ClockState> emit) {
    final now = DateTime.now();
    final isPrime = PrimeUtils.isPrime(event.number);
    if (isPrime && event.number != state.lastPrimeNumber) {
      emit(state.copyWith(
        currentNumber: event.number,
        lastPrimeNumber: event.number,
        lastPrimeTime: now,
        popupVisible: true,
      ));
    } else {
      emit(state.copyWith(currentNumber: event.number));
    }
  }

  void _onPopupClosed(PopupClosed event, Emitter<ClockState> emit) {
    emit(state.copyWith(popupVisible: false));
  }

  @override
  Future<void> close() {
    _timer.cancel();
    return super.close();
  }
}
