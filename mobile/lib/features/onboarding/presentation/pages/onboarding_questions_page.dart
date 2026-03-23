import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:mobile/features/onboarding/presentation/providers/onboarding_providers.dart';
import 'package:mobile/features/onboarding/presentation/state/onboarding_state.dart';

import 'current_sleep_page.dart';
import 'widgets/onboarding_option_card.dart';
import 'widgets/onboarding_shell.dart';

class OnboardingQuestionsPage extends ConsumerWidget {
  const OnboardingQuestionsPage({super.key});

  static const String routeName = 'onboarding-questions';
  static const String routePath = '/onboarding/questions';

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final OnboardingState state = ref.watch(onboardingProvider);
    final OnboardingNotifier notifier = ref.read(onboardingProvider.notifier);

    return OnboardingShell(
      currentStep: 2,
      totalSteps: 8,
      title: 'What best describes your current sleep challenge?',
      subtitle:
          'Choose the option that feels most true today. This helps us tailor the next steps.',
      primaryButtonLabel: 'Continue',
      onPrimaryPressed: state.selectedChallenge == null
          ? null
          : () => context.go(CurrentSleepPage.routePath),
      child: Column(
        children: SleepChallenge.values.map((SleepChallenge challenge) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 14),
            child: OnboardingOptionCard(
              title: challenge.label,
              subtitle: challenge.description,
              isSelected: state.selectedChallenge == challenge,
              onTap: () => notifier.selectChallenge(challenge),
            ),
          );
        }).toList(),
      ),
    );
  }
}
