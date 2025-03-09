import 'dart:math';

import 'package:bloc/bloc.dart';

class Dicer_cubit extends Cubit<int> {
  Dicer_cubit(Random r) :_r = r, super(r.nextInt(6) + 1);
  final Random _r;
  void roll() {
    emit(_r.nextInt(6) + 1);
  }
}