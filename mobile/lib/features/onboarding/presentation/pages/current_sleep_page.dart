import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:mobile/features/onboarding/presentation/providers/onboarding_providers.dart';
import 'package:mobile/features/onboarding/presentation/state/onboarding_state.dart';

import 'target_sleep_page.dart';
import 'widgets/onboarding_shell.dart';
import 'widgets/time_selection_card.dart';

class CurrentSleepPage extends ConsumerWidget {
  const CurrentSleepPage({super.key});

  static const String routeName = 'current-sleep';
  static const String routePath = '/onboarding/current-sleep';

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final OnboardingState state = ref.watch(onboardingProvider);
    final OnboardingNotifier notifier = ref.read(onboardingProvider.notifier);
    final DateFormat formatter = DateFormat('h:mm a');

    return OnboardingShell(
      currentStep: 3,
      totalSteps: 8,
      title: 'What does your current sleep schedule look like?',
      subtitle:
          'Pick the times that are closest to your real routine, even if they change a bit.',
      primaryButtonLabel: 'Continue',
      onPrimaryPressed: () => context.go(TargetSleepPage.routePath),
      child: Column(
        children: <Widget>[
          TimeSelectionCard(
            label: 'Usually asleep by',
            value: formatter.format(state.currentBedtime),
            icon: Icons.bedtime_rounded,
            onTap: () => _pickTime(
              context: context,
              initialValue: state.currentBedtime,
              onSelected: notifier.updateCurrentBedtime,
            ),
          ),
          const SizedBox(height: 16),
          TimeSelectionCard(
            label: 'Usually awake by',
            value: formatter.format(state.currentWakeTime),
            icon: Icons.wb_sunny_rounded,
            onTap: () => _pickTime(
              context: context,
              initialValue: state.currentWakeTime,
              onSelected: notifier.updateCurrentWakeTime,
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _pickTime({
    required BuildContext context,
    required DateTime initialValue,
    required ValueChanged<DateTime> onSelected,
  }) async {
    final TimeOfDay initialTime = TimeOfDay.fromDateTime(initialValue);
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: initialTime,
    );

    if (picked == null || !context.mounted) {
      return;
    }

    final DateTime now = DateTime.now();
    onSelected(
      DateTime(now.year, now.month, now.day, picked.hour, picked.minute),
    );
  }
}
