import 'package:flutter/material.dart';
// import 'package:flutter_game_1/app/widgets/backend.dart';
import 'package:flutter_game_1/app/widgets/dicer.dart';
// import '../widgets/dicer_container.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    
    return Scaffold(
        // appBar: AppBar(
        //   backgroundColor: Colors.blueGrey,
        //   title: Text('Throw dice'),
        // ),
        
        body:  SafeArea(child: 
          // MyWidget()
          Dicer()
        ));
  }
}