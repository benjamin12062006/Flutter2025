import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:forms_app/presentation/blocs/blocs_IncrementNumber/cubit/counter_cubit.dart';

part 'counter_event.dart';
part 'counter_state.dart';

class CounterBloc extends Bloc<CounterEvent, CounterState> {
  CounterBloc() : super(const _CounterState()) {
    on<CounterIncreased>(_onCounterIncreased);
    on<CounterReset>(_onCounterReset);
  }

  void _onCounterIncreased(CounterIncreased event, Emitter<CounterState> emit){
    emit(state.copyWith(
      counter: state.counter + event.value,
      transactionCounter: state.transactionCounter + 1
    ));
  }
  void _onCounterReset(CounterReset event, Emitter<CounterState> emit){
    emit(state.copyWith(
      counter: 0,
    ));
  }

  void increaseBy([int value = 1]){ // Método para incrementar el contador
    add(CounterIncreased(value));
  }
  void reset(){ // Método para resetear el contador
    add(const CounterReset());
  }
}
