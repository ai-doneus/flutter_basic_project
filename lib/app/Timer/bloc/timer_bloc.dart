import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_game_1/app/ticker.dart';
part 'timer_event.dart';
part 'timer_state.dart';

class TimerBloc extends Bloc<TimerEvent, TimerState> {
  static const int _duration = 60; 
  final Ticker _ticker;
  TimerBloc({required Ticker ticker }) : _ticker = ticker, super(TimerInitial(_duration)){
    on<TimerStarted>(_onTimerStarted);
    on<TimerPaused>(_onTimerPaused);
    on<TimerResumed>(_onTimerResumed);
    on<TimerReset>(_onTimerReset);
    on<_TimerTicked>(_onTimerTicked);
  }
  StreamSubscription<int>? _tickerSubscription;
  void _onTimerStarted(TimerStarted event, Emitter<TimerState> emit) {
    emit(TimerRunInprogress(event.duration));
    _tickerSubscription?.cancel();
    _tickerSubscription = _ticker.tick(ticks: event.duration).listen((duration) => add(_TimerTicked(duration: duration)));
  }
  void _onTimerPaused(TimerPaused event, Emitter<TimerState> emit) {
    if (state is TimerRunInprogress) {
      _tickerSubscription?.pause();
      emit(TimerRunPause(state.duration));
    }
  }
  void _onTimerResumed(TimerResumed event, Emitter<TimerState> emit) {
    if (state is TimerRunPause) {
      _tickerSubscription?.resume();
      emit(TimerRunInprogress(state.duration));
    }
  }
  void _onTimerReset(TimerReset event, Emitter<TimerState> emit) {
    _tickerSubscription?.cancel();
    emit(TimerInitial(_duration));
  }
  void _onTimerTicked(_TimerTicked event, Emitter<TimerState> emit) {
    emit(event.duration > 0 ? TimerRunInprogress(event.duration) : TimerRunComplete());
  }
  
}