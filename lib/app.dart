import 'package:flutter/material.dart';
import 'package:flutter_game_1/app/pages/home_page.dart';
class MainApp extends StatelessWidget {
  const MainApp({super.key});
  final seedColor = Colors.blue;
  @override
  Widget build(BuildContext context) {

    return  MaterialApp(
      title:"Dicer app",
      debugShowCheckedModeBanner: false,
      theme: ThemeData(useMaterial3: true,colorSchemeSeed: seedColor,brightness: Brightness.light,
      // scaffoldBackgroundColor: Colors.white24
      ),
      darkTheme:ThemeData(useMaterial3: true,colorSchemeSeed: seedColor,brightness: Brightness.dark,
      // scaffoldBackgroundColor: Colors.white24 
      ),
      themeMode: ThemeMode.system,
      home: HomePage(),
      
    );
  }
}