import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_game_1/app/dicer/view/dicer_page.dart';
import 'dicer/bloc/dicer_bloc.dart';
// import 'dicer/cubit/dicer_cubit.dart';
class MainApp extends StatelessWidget {
  const MainApp({super.key});
  final seedColor = Colors.blue;
  @override
  Widget build(BuildContext context) {

    return  BlocProvider(
      create: (context) => DicerBloc(Random()),
      child: MaterialApp(
        title:"Dicer app",
        debugShowCheckedModeBanner: false,
        theme: ThemeData(useMaterial3: true,colorSchemeSeed: seedColor,brightness: Brightness.light,
        // scaffoldBackgroundColor: Colors.white24
        ),
        darkTheme:ThemeData(useMaterial3: true,colorSchemeSeed: seedColor,brightness: Brightness.dark,
        // scaffoldBackgroundColor: Colors.white24 
        ),
        themeMode: ThemeMode.system,
        home: DicerButton(),
        
      ),
    );
    
  }
}
