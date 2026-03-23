import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:mobile/features/onboarding/presentation/pages/plan_summary_page.dart';
import 'package:mobile/features/onboarding/presentation/pages/widgets/onboarding_option_card.dart';
import 'package:mobile/features/onboarding/presentation/pages/widgets/onboarding_shell.dart';
import 'package:mobile/features/onboarding/presentation/providers/onboarding_providers.dart';
import 'package:mobile/features/onboarding/presentation/state/onboarding_state.dart';
import 'package:mobile/features/onboarding/presentation/widgets/info_card.dart';
import 'package:mobile/features/onboarding/presentation/widgets/summary_item_card.dart';

class CommitmentMethodPage extends ConsumerWidget {
  const CommitmentMethodPage({super.key});

  static const String routeName = 'commitment-method';
  static const String routePath = '/onboarding/commitment-method';

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(onboardingProvider);
    final notifier = ref.read(onboardingProvider.notifier);

    return OnboardingShell(
      currentStep: 7,
      totalSteps: 8,
      title: 'Lock in how strict this plan should be',
      subtitle:
          'Review your choices and choose how much lateness you want to allow before the plan counts as missed.',
      primaryButtonLabel: 'Review my plan',
      onPrimaryPressed: () => context.go(PlanSummaryPage.routePath),
      child: Column(
        children: <Widget>[
          SummaryItemCard(
            label: 'Chosen daily risk',
            value: state.dailyRisk.label,
            icon: Icons.local_fire_department_rounded,
          ),
          const SizedBox(height: 14),
          SummaryItemCard(
            label: 'Verification type',
            value: state.verificationMethod.label,
            icon: Icons.verified_user_rounded,
          ),
          const SizedBox(height: 18),
          Align(
            alignment: Alignment.centerLeft,
            child: Text(
              'Tolerance window',
              style: Theme.of(context).textTheme.titleMedium,
            ),
          ),
          const SizedBox(height: 14),
          ...ToleranceOption.values.map(
            (option) => Padding(
              padding: const EdgeInsets.only(bottom: 14),
              child: OnboardingOptionCard(
                title: option.label,
                subtitle:
                    'Your wake-up can be late by up to ${option.minutes} minutes before the day is marked missed.',
                isSelected: state.toleranceOption == option,
                onTap: () => notifier.selectToleranceOption(option),
              ),
            ),
          ),
          const SizedBox(height: 4),
          const InfoCard(
            icon: Icons.warning_amber_rounded,
            title: 'Keep the rules believable',
            message:
                'Choose a tolerance that is strict enough to matter but not so strict that one small miss breaks the habit.',
            isWarning: true,
          ),
        ],
      ),
    );
  }
}
