
import 'dart:math';

import 'package:flutter/material.dart';

class ThemeState extends ChangeNotifier {
  int _s = 1;
  void rollDice(){
    _s = (_s+1)%2;
    notifyListeners();
  }
  int get s => this._s;
}