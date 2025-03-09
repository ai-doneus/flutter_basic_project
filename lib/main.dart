import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'app/app.dart';
import 'app/bloc_observr.dart';
void main() {
  Bloc.observer = AppBlocObserver();
  runApp(const MainApp());
}

