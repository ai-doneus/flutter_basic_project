import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_game_1/app/Timer/bloc/timer_bloc.dart';
import 'package:flutter_game_1/app/ticker.dart';

class TimerPageWidget extends StatelessWidget {
  const TimerPageWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(create: (context) => TimerBloc(ticker: Ticker()), child: TimerView());
  }
  
}