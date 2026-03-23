import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:mobile/app/theme/app_colors.dart';
import 'package:mobile/features/onboarding/presentation/pages/commitment_settings_page.dart';
import 'package:mobile/features/onboarding/presentation/pages/widgets/onboarding_shell.dart';
import 'package:mobile/features/onboarding/presentation/providers/onboarding_providers.dart';
import 'package:mobile/features/onboarding/presentation/widgets/info_card.dart';
import 'package:mobile/features/onboarding/presentation/widgets/weekly_target_card.dart';

class GradualPlanPage extends ConsumerWidget {
  const GradualPlanPage({super.key});

  static const String routeName = 'gradual-plan';
  static const String routePath = '/onboarding/gradual-plan';

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(onboardingProvider);
    final DateFormat formatter = DateFormat('h:mm a');

    return OnboardingShell(
      currentStep: 5,
      totalSteps: 8,
      title: 'Here is your gradual wake-up plan',
      subtitle:
          'We will shift your routine in small weekly steps so the target feels sustainable.',
      primaryButtonLabel: 'Set commitment rules',
      onPrimaryPressed: () => context.go(CommitmentSettingsPage.routePath),
      child: Column(
        children: <Widget>[
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: AppColors.border),
            ),
            child: Row(
              children: <Widget>[
                Expanded(
                  child: _TimeColumn(
                    label: 'Current wake time',
                    value: formatter.format(state.currentWakeTime),
                    icon: Icons.history_rounded,
                  ),
                ),
                const SizedBox(width: 12),
                const Icon(
                  Icons.arrow_forward_rounded,
                  color: AppColors.textSecondary,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _TimeColumn(
                    label: 'Target wake time',
                    value: formatter.format(state.targetWakeTime),
                    icon: Icons.flag_rounded,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          const InfoCard(
            icon: Icons.lightbulb_rounded,
            title: 'Why gradual works',
            message:
                'Moving your schedule a bit each week lowers friction and makes it easier to stay consistent.',
          ),
          const SizedBox(height: 16),
          ...state.weeklyTargets.map(
            (target) => Padding(
              padding: const EdgeInsets.only(bottom: 14),
              child: WeeklyTargetCard(target: target),
            ),
          ),
        ],
      ),
    );
  }
}

class _TimeColumn extends StatelessWidget {
  const _TimeColumn({
    required this.label,
    required this.value,
    required this.icon,
  });

  final String label;
  final String value;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Icon(icon, color: AppColors.primaryDark),
        const SizedBox(height: 10),
        Text(
          label,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w700,
              ),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: Theme.of(context).textTheme.headlineMedium,
        ),
      ],
    );
  }
}
