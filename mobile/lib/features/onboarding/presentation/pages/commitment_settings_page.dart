import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:mobile/features/onboarding/presentation/pages/commitment_method_page.dart';
import 'package:mobile/features/onboarding/presentation/pages/widgets/onboarding_option_card.dart';
import 'package:mobile/features/onboarding/presentation/pages/widgets/onboarding_shell.dart';
import 'package:mobile/features/onboarding/presentation/providers/onboarding_providers.dart';
import 'package:mobile/features/onboarding/presentation/state/onboarding_state.dart';

class CommitmentSettingsPage extends ConsumerWidget {
  const CommitmentSettingsPage({super.key});

  static const String routeName = 'commitment-settings';
  static const String routePath = '/onboarding/commitment-settings';

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(onboardingProvider);
    final notifier = ref.read(onboardingProvider.notifier);

    return OnboardingShell(
      currentStep: 6,
      totalSteps: 8,
      title: 'Choose your accountability settings',
      subtitle:
          'Pick the pressure level and the type of check-in that will help you follow through.',
      primaryButtonLabel: 'Continue',
      onPrimaryPressed: () => context.go(CommitmentMethodPage.routePath),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(
            'Daily risk',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 14),
          ...DailyRisk.values.map(
            (risk) => Padding(
              padding: const EdgeInsets.only(bottom: 14),
              child: OnboardingOptionCard(
                title: risk.label,
                subtitle: risk.description,
                isSelected: state.dailyRisk == risk,
                onTap: () => notifier.selectDailyRisk(risk),
              ),
            ),
          ),
          const SizedBox(height: 10),
          Text(
            'Verification method',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 14),
          ...VerificationMethod.values.map(
            (method) => Padding(
              padding: const EdgeInsets.only(bottom: 14),
              child: OnboardingOptionCard(
                title: method.label,
                subtitle: method.description,
                isSelected: state.verificationMethod == method,
                onTap: () => notifier.selectVerificationMethod(method),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
