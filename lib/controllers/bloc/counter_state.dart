part of 'counter_bloc.dart';

sealed class CounterState extends Equatable {
  final int count;

  const CounterState(this.count);

  @override
  List<Object?> get props => [count];
}

class InitialState extends CounterState {
  const InitialState() : super(0);
}

class CounterUpdate extends CounterState {
  const CounterUpdate(super.count);
}
