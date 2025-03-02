// import 'dart:ffi';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_game_1/app/states/dicer_state.dart';
import 'package:flutter_game_1/app/widgets/dicertext.dart';
import 'package:provider/provider.dart';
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
class Dicer extends StatelessWidget {
  Dicer({super.key});
  
  @override
  Widget build(BuildContext context) {
    final h = MediaQuery.sizeOf(context).height;
    final w = MediaQuery.sizeOf(context).width;
    return SingleChildScrollView(
      child: Center(child: Padding(
        padding: const EdgeInsets.only(top:50,bottom:100 ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            DicerText(),
            // Spacer(),
            SizedBox(height: h*0.25),
            // SizedBox(height: 50),
            Align(
              alignment: Alignment.bottomCenter,
              child: FilledButton(
                onPressed: () => context.read<DicerState>().rollDice(), 
                child: const Text('Filled')
                ),
            )
            ]
            ),
      )
        ),
    );
  }
}
// class Dicer extends StatefulWidget {
//   const Dicer({super.key});

//   @override
//   State<Dicer> createState() => _DicerState();
// }

// class _DicerState extends State<Dicer> {
//   int s = 6;

//   void onpressed(){
//     // print(Random().nextInt(6));
//     setState(()=>s = Random().nextInt(6)+1);
//     // print(s);
//   }

//   @override
//   Widget build(BuildContext context) {
//     final h = MediaQuery.sizeOf(context).height;
//     final w = MediaQuery.sizeOf(context).width;
//     return SingleChildScrollView(
//       child: Center(child: Padding(
//         padding: const EdgeInsets.only(top:50,bottom:100 ),
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Image.asset(
//               "assets/images/dice-$s.png", 
//               width: w > h ? h * 0.5 : w * 0.5
//               // width: w*0.5,
//               // sheight: h*0.5
//               ),
            
//             Text('$s',style:Theme.of(context).textTheme.displayMedium),
//             // Spacer(),
//             SizedBox(height: h*0.25),
//             // SizedBox(height: 50),
//             Align(
//               alignment: Alignment.bottomCenter,
//               child: FilledButton(
//                 onPressed: onpressed, 
//                 child: const Text('Filled')
//                 ),
//             )
//             ]
//             ),
//       )
//         ),
//     );
//   }
// }
