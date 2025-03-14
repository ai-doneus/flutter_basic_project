import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/dicer_bloc.dart';
// import '../cubit/dicer_cubit.dart';
import 'dicer_view.dart';
// import 'dicer_text.dart';
class DicerButton extends StatelessWidget {
  const DicerButton ({super.key});
  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Dicerview(),
            Align(
            alignment: Alignment.bottomCenter,
            child: FilledButton(
              // addding events to the bloc queue
              onPressed:  ()=> context.read<DicerBloc>().add(Roll()),
              child: const Text('Roll dice')
              ),
          ),]
        ),
      ),
    );
  }
}
