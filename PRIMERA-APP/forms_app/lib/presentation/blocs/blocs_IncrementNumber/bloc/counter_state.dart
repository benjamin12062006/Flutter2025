part of 'counter_bloc.dart';

sealed class CounterState extends Equatable {
  final int counter;
  final int transactionCounter;
  const CounterState(
      { this.counter=10,  this.transactionCounter=0}
  );

  CounterState copyWith({
    int? counter,
    int? transactionCounter,
  })=> _CounterState (
    counter: counter ?? this.counter,
    transactionCounter: transactionCounter ?? this.transactionCounter,
  );
  
  @override
  List<Object> get props => [counter, transactionCounter];
}

class _CounterState extends CounterState {
  const _CounterState({
    super.counter,
    super.transactionCounter,
  });

}


