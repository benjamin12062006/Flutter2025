import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forms_app/presentation/blocs/blocs_IncrementNumber/cubit/counter_cubit.dart';

class CubitCounterScreen extends StatelessWidget {
  const CubitCounterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => CounterCubit(),
      child: _CibitCounterView(),
    );
  }
}

class _CibitCounterView extends StatelessWidget {
  const _CibitCounterView({super.key});


  void increaseCounterBy(BuildContext context, [int value = 1]){
    context.read<CounterCubit>().increaseBy(value);
  }


  @override
  Widget build(BuildContext context) {

    // final consterState = context.watch<CounterCubit>().state; // Escucha todos los cambios del cubit


    return Scaffold(
      appBar: AppBar(
        title: context.select((CounterCubit cubit) {
          return Text('Cubit Counter: ${cubit.state.transactionCount}'); // Solo se redibuja cuando cambia el transactionCount
        }),
        actions: [
          IconButton(
            onPressed: () {
              context.read<CounterCubit>().reset();
            },
            icon: const Icon(Icons.refresh_outlined),
          ),
        ],
      ),
      body:  Center(
        child: BlocBuilder<CounterCubit, CounterState>(
          builder: (context, state) {
            print('counter cambio');
            return Text('Counter value: ${state.counter}');
          },
        ),
      ),
      floatingActionButton: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          FloatingActionButton(
            heroTag: '1',
            child: const Text('+3'),
            onPressed: () {
              increaseCounterBy(context, 3);
            },
          ),
          const SizedBox(height: 10),
          FloatingActionButton(
            heroTag: '2',
            child: const Text('+2'),
            onPressed: () {
              increaseCounterBy(context, 2);
            },
          ),
          const SizedBox(height: 10),
          FloatingActionButton(
            heroTag: '3',
            child: const Text('+1'),
            onPressed: () {
              increaseCounterBy(context);
            },
          ),
        ],
      ),
    );
  }
}
