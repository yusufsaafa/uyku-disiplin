import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:mobile/app/theme/app_colors.dart';
import 'package:mobile/features/onboarding/presentation/pages/gradual_plan_page.dart';
import 'package:mobile/features/onboarding/presentation/providers/onboarding_providers.dart';
import 'package:mobile/features/onboarding/presentation/state/onboarding_state.dart';
import 'package:go_router/go_router.dart';

import 'widgets/onboarding_shell.dart';
import 'widgets/time_selection_card.dart';

class TargetSleepPage extends ConsumerWidget {
  const TargetSleepPage({super.key});

  static const String routeName = 'target-sleep';
  static const String routePath = '/onboarding/target-sleep';

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final OnboardingState state = ref.watch(onboardingProvider);
    final OnboardingNotifier notifier = ref.read(onboardingProvider.notifier);
    final DateFormat formatter = DateFormat('h:mm a');

    return OnboardingShell(
      currentStep: 4,
      totalSteps: 8,
      title: 'What schedule would you like to build toward?',
      subtitle:
          'Choose a target bedtime and wake time that feel realistic for the next few weeks.',
      primaryButtonLabel: 'See my gradual plan',
      onPrimaryPressed: () => context.go(GradualPlanPage.routePath),
      child: Column(
        children: <Widget>[
          TimeSelectionCard(
            label: 'Target bedtime',
            value: formatter.format(state.targetBedtime),
            icon: Icons.dark_mode_rounded,
            onTap: () => _pickTime(
              context: context,
              initialValue: state.targetBedtime,
              onSelected: notifier.updateTargetBedtime,
            ),
          ),
          const SizedBox(height: 16),
          TimeSelectionCard(
            label: 'Target wake time',
            value: formatter.format(state.targetWakeTime),
            icon: Icons.wb_sunny_rounded,
            onTap: () => _pickTime(
              context: context,
              initialValue: state.targetWakeTime,
              onSelected: notifier.updateTargetWakeTime,
            ),
          ),
          const SizedBox(height: 18),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: AppColors.selectedCard,
              borderRadius: BorderRadius.circular(22),
            ),
            child: Text(
              'Selected focus: ${state.selectedChallenge?.label ?? 'Balanced sleep routine'}',
              style: Theme.of(context).textTheme.bodyLarge,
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
