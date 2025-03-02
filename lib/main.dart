import 'package:flutter/material.dart';
import 'package:flutter_game_1/app/pages/home_page.dart';
import 'package:flutter_game_1/app/states/dicer_state.dart';
import 'package:provider/provider.dart';
import 'app.dart';
import 'app/states/theme_state.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => DicerState()),
        ChangeNotifierProvider(create: (_) => ThemeState())
      ],
      child: MainApp()

    )
  );
}
