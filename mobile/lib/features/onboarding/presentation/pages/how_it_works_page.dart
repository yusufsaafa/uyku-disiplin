import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:mobile/app/theme/app_colors.dart';

import 'onboarding_questions_page.dart';
import 'widgets/onboarding_shell.dart';

class HowItWorksPage extends StatelessWidget {
  const HowItWorksPage({super.key});

  static const String routeName = 'how-it-works';
  static const String routePath = '/how-it-works';

  @override
  Widget build(BuildContext context) {
    return OnboardingShell(
      currentStep: 1,
      totalSteps: 8,
      title: 'How Sleep Discipline works',
      subtitle:
          'We begin with a few questions, understand your current rhythm, then help you choose a realistic target schedule.',
      primaryButtonLabel: 'Continue',
      onPrimaryPressed: () => context.go(OnboardingQuestionsPage.routePath),
      child: Column(
        children: const <Widget>[
          _FeatureCard(
            icon: Icons.quiz_rounded,
            title: 'Quick questions',
            description:
                'We learn about your sleep routine and what feels hardest.',
          ),
          SizedBox(height: 16),
          _FeatureCard(
            icon: Icons.bedtime_rounded,
            title: 'Current schedule',
            description:
                'You tell us when you usually sleep and wake up right now.',
          ),
          SizedBox(height: 16),
          _FeatureCard(
            icon: Icons.flag_rounded,
            title: 'Target rhythm',
            description:
                'We help you choose a sleep window that feels sustainable.',
          ),
        ],
      ),
    );
  }
}

class _FeatureCard extends StatelessWidget {
  const _FeatureCard({
    required this.icon,
    required this.title,
    required this.description,
  });

  final IconData icon;
  final String title;
  final String description;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: AppColors.selectedCard,
              borderRadius: BorderRadius.circular(18),
            ),
            child: Icon(icon, color: AppColors.primaryDark),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  title,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 8),
                Text(
                  description,
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
