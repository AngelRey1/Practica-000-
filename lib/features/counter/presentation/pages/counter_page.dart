import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:counterapp/core/theme/text_styles.dart';
import 'package:counterapp/features/counter/presentation/cubit/counter_cubit.dart';
import 'package:counterapp/features/counter/presentation/widgets/custom_floating_action_button.dart';

class CounterPage extends StatelessWidget {
  const CounterPage({super.key});
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => CounterCubit(),
      child: const CounterView(),
    );
  }
}

class CounterView extends StatelessWidget {
  const CounterView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CounterCubit, int>(
      builder: (context, count) {
        return Scaffold(
          appBar: AppBar(
            title: const Text('Counter App'),
          ),
          body: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('$count', style: AppTextStyles.counterNumber),
                Text(
                  count == 1 ? 'click...' : 'clicks...',
                  style: AppTextStyles.counterLabel,
                ),
              ],
            ),
          ),
          floatingActionButton: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Decrement button
              CustomFloatingActionButton(
                icon: Icons.exposure_minus_1_outlined,
                onPressed: () => context.read<CounterCubit>().decrement(),
                isEnabled: count > 0,
              ),
              const SizedBox(width: 10),
              // Reset button
              CustomFloatingActionButton(
                icon: Icons.refresh,
                onPressed: () => context.read<CounterCubit>().reset(),
                isEnabled: count > 0,
              ),
              const SizedBox(width: 10),
              // Increment button (always enabled)
              CustomFloatingActionButton(
                icon: Icons.plus_one,
                onPressed: () => context.read<CounterCubit>().increment(),
              ),
            ],
          ),
        );
      },
    );
  }
}
