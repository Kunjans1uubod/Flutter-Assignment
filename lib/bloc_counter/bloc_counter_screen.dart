import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:project/bloc_counter/counter_event.dart';
import 'counter_bloc.dart';
import 'counter_state.dart';

class BlocCounterScreen extends StatelessWidget {
  const BlocCounterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => CounterBloc(),
      child: Scaffold(
        appBar: AppBar(title: const Text('BLoC Counter'), centerTitle: true),
        body: BlocBuilder<CounterBloc, CounterState>(
          builder: (context, state) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.countertops,
                    size: 100,
                    color: Theme.of(context).colorScheme.primary,
                  ),
                  const SizedBox(height: 20),
                  Text(
                    'Count:',
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    '${state.counter}',
                    style: Theme.of(context).textTheme.displayLarge?.copyWith(
                      color: Theme.of(context).colorScheme.primary,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            );
          },
        ),
        floatingActionButton: const _CounterButtons(),
      ),
    );
  }
}

class _CounterButtons extends StatelessWidget {
  const _CounterButtons({super.key});

  @override
  Widget build(BuildContext context) {
    final counterBloc = context.read<CounterBloc>();

    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        FloatingActionButton.small(
          heroTag: 'decrement',
          onPressed: () => counterBloc.add(DecrementEvent()),
          child: const Icon(Icons.remove),
          tooltip: 'Decrement',
        ),
        const SizedBox(width: 12),
        FloatingActionButton(
          heroTag: 'increment',
          onPressed: () => counterBloc.add(IncrementEvent()),
          child: const Icon(Icons.add),
          tooltip: 'Increment',
        ),
      ],
    );
  }
}
