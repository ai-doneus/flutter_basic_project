import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../cubit/dicer_cubit.dart';

class Dicerview extends StatelessWidget {
  const Dicerview({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;
    return BlocBuilder<Dicer_cubit,int>(builder: (context, state){
      return Image.asset(
            'assets/images/dice-$state.png',
            width: width > height ? height * 0.5 : width * 0.5,
          );
    });
  }
}