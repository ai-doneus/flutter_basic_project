part of 'dicer_bloc.dart';
//  Import the Equatable package to use Equatable class. compare two objects for equality. 
// how the object shoud b ecompared to determine whether they are equal or not 
abstract class DicerState {
  const DicerState(this.s);
  final int s ; 
  
}
class DicerInitial extends DicerState{
  const DicerInitial() : super(1);
}
class DicerRolled extends DicerState{
  const DicerRolled(super.s);
}

