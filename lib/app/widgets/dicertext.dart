import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../states/dicer_state.dart';

class DicerText extends StatelessWidget {
  const DicerText({super.key});
   @override
  Widget build(BuildContext context) {
    final h = MediaQuery.sizeOf(context).height;
    final w = MediaQuery.sizeOf(context).width;
    
    return Image.asset(
      "assets/images/dice-${context.watch<DicerState>().s}.png", 
      width: w > h ? h * 0.5 : w * 0.5
      // width: w*0.5,
      // sheight: h*0.5
      );
  }
}