import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:mobile/features/auth/presentation/pages/sign_up_page.dart';
import 'package:mobile/features/onboarding/presentation/pages/widgets/onboarding_shell.dart';
import 'package:mobile/features/onboarding/presentation/providers/onboarding_providers.dart';
import 'package:mobile/features/onboarding/presentation/widgets/info_card.dart';
import 'package:mobile/features/onboarding/presentation/widgets/summary_item_card.dart';

class PlanSummaryPage extends ConsumerWidget {
  const PlanSummaryPage({super.key});

  static const String routeName = 'plan-summary';
  static const String routePath = '/onboarding/plan-summary';

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(onboardingProvider);
    final DateFormat formatter = DateFormat('h:mm a');

    return OnboardingShell(
      currentStep: 8,
      totalSteps: 8,
      title: 'Your plan is ready',
      subtitle:
          'This is the routine and accountability setup you will start with once you create your account.',
      primaryButtonLabel: 'Create my account',
      onPrimaryPressed: () => context.go(SignUpPage.routePath),
      child: Column(
        children: <Widget>[
          SummaryItemCard(
            label: 'Target schedule',
            value:
                '${formatter.format(state.targetBedtime)} to ${formatter.format(state.targetWakeTime)}',
            icon: Icons.schedule_rounded,
          ),
          const SizedBox(height: 14),
          SummaryItemCard(
            label: 'Verification method',
            value: state.verificationMethod.label,
            icon: Icons.verified_rounded,
          ),
          const SizedBox(height: 14),
          SummaryItemCard(
            label: 'Tolerance',
            value: state.toleranceOption.label,
            icon: Icons.timer_rounded,
          ),
          const SizedBox(height: 14),
          SummaryItemCard(
            label: 'Daily risk',
            value: state.dailyRisk.label,
            icon: Icons.shield_moon_rounded,
          ),
          const SizedBox(height: 16),
          const InfoCard(
            icon: Icons.info_rounded,
            title: 'This plan starts simple',
            message:
                'You can adjust the strictness later, but the first version should be easy enough to repeat every day.',
          ),
        ],
      ),
    );
  }
}
