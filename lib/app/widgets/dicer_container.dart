// import 'dart:ffi';
import 'dart:math';
import 'dicer_button.dart';
import "dicer_text.dart";

import 'package:flutter/material.dart';

// class Dicer extends StatelessWidget {
//   Dicer({super.key});
//   int s = 0;
//   void onpressed(){
//     // print(Random().nextInt(6));
//     s = Random().nextInt(6);
//     print(s);
//     // setState();
//   }
//   @override
//   Widget build(BuildContext context) {
//     return Column(children: [Text('$s'),FilledButton(onPressed: onpressed, child: const Text('Filled'))]) ;
//   }
// }
class Dicercontainer extends StatelessWidget {
  const Dicercontainer({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(child: Padding(
      padding: const EdgeInsets.only(top:50,bottom:100 ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(height: MediaQuery.sizeOf(context).height*0.25),
          DicerText(),
          // Spacer(),
          SizedBox(height: 50),
          DicerButton()
          ]
          ),
    )
      );;
  }
}


