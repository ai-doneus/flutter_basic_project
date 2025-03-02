
import 'dart:math';

import 'package:flutter/material.dart';

class DicerState extends ChangeNotifier {
  int _s = 1;
  void rollDice(){
    _s = Random().nextInt(6)+1;
    notifyListeners();
  }
  int get s => this._s;
}