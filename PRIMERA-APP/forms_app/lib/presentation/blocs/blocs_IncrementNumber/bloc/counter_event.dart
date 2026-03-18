part of 'counter_bloc.dart';

abstract class CounterEvent extends Equatable {
  const CounterEvent();

}


class CounterIncreased extends CounterEvent {
  final int value;
  const CounterIncreased(this.value);
  

  @override
  List<Object?> get props => [value]; // Constructor para inicializar el valor a incrementar
}


class CounterReset extends CounterEvent { // Evento para resetear el contador
  const CounterReset();

  @override
  List<Object?> get props => [];
}
