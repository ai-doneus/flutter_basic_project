part of 'timer_bloc.dart';

//  Import the Equatable package to use Equatable class. compare two objects for equality. 
// how the object shoud b ecompared to determine whether they are equal or not 


sealed class TimerState extends Equatable {
  // sealed class => all children classes wil be defined in the same file

  const TimerState(this.duration);
  final int duration ; 
  @override
  List<Object> get props => [duration];
  // which shold be used in comparison
  // @override
  // String toString() => 'TimerState { duration: $duration }';
}
final class TimerInitial extends TimerState{
  // final => child class cannot be further extended into further children classes
  const TimerInitial(super.duration);
  @override
  String toString() => 'TimerInitial { duration: $duration }';
}
final class TimerRunPause extends TimerState{
  const TimerRunPause(super.duration);
  @override
  String toString() => 'TimerRunPause { duration: $duration }';
}
final class TimerRunInprogress extends TimerState{
  const TimerRunInprogress(super.duration);
  @override
  String toString() => 'TimerRunInprogress { duration: $duration }';
}
final class TimerRunComplete extends TimerState{
  const TimerRunComplete():super(0);
}
