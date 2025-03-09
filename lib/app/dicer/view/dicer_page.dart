import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../cubit/dicer_cubit.dart';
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
              onPressed:  ()=> context.read<Dicer_cubit>().roll(),
              child: const Text('Roll dice')
              ),
          ),]
        ),
      ),
    );
  }
}
