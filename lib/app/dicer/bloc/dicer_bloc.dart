import 'dart:math';

import 'package:bloc/bloc.dart';
part 'dicer_state.dart';
part 'dicer_event.dart';

class DicerBloc extends Bloc<DicerEvent, DicerState> {
  DicerBloc(Random r) : _r = r, super(DicerInitial()){
    on<Roll>((event, emit) {
      emit(DicerRolled(_r.nextInt(6) + 1));
    });
  }
  final Random _r;
}
  // @override
  // Stream<DicerState> mapEventToState(DicerEvent event) async* {
  //   if (event is Roll) {
  //     yield DicerRolled(_r.nextInt(6) + 1);
  //   }
  // }
// }
// class Dicer_cubit extends Cubit<int> {
//   Dicer_cubit(Random r) :_r = r, super(r.nextInt(6) + 1);
//   final Random _r;
//   void roll() {
//     emit(_r.nextInt(6) + 1);
//   }
// }