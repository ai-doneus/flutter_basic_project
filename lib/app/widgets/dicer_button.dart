import 'dart:math';
import 'package:flutter/material.dart';
// import 'dicer_text.dart';
class DicerButton extends StatelessWidget {
  const DicerButton ({super.key});
  void onpressed(context){ 
      int s =  Random().nextInt(6) +1;
      context.findAncestorStateOfType<_DicerState>()?.updatenumber(s);
    }
  @override
  Widget build(BuildContext context) {
    
    
    return  Align(
      alignment: Alignment.bottomCenter,
      child: FilledButton(
        onPressed:  ()=>onpressed(context),
        child: const Text('Roll dice')
        ),
    );
  }
}


class DicerText extends StatefulWidget {
  const DicerText({super.key});
  
  @override
  State<DicerText> createState() => _DicerState();
}

class _DicerState extends State<DicerText> {
  int s = 0;

  void updatenumber(int newNum){
    // print(Random().nextInt(6));
    // setState(()=>s = Random().nextInt(6));
    // print(s);
    setState(()=>s=newNum);
  }

  @override
  Widget build(BuildContext context) {
    return Text('$s',style:Theme.of(context).textTheme.displayMedium);
 }
}