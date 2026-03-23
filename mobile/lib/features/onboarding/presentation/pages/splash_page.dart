import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:mobile/app/providers/app_session_provider.dart';
import 'package:mobile/app/theme/app_colors.dart';
import 'package:mobile/features/auth/presentation/pages/sign_in_page.dart';
import 'package:mobile/features/home/presentation/pages/home_page.dart';

import 'how_it_works_page.dart';

class SplashPage extends ConsumerWidget {
  const SplashPage({super.key});

  static const String routeName = 'splash';
  static const String routePath = '/';

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ThemeData theme = Theme.of(context);
    final session = ref.watch(appSessionProvider);

    if (!session.isRestored) {
      return const Scaffold(
        body: Center(
          child: CircularProgressIndicator(),
        ),
      );
    }

    final String ctaLabel;
    final VoidCallback onPressed;

    if (session.isAuthenticated && session.onboardingCompleted) {
      ctaLabel = 'Go to home';
      onPressed = () => context.go(HomePage.routePath);
    } else if (session.onboardingCompleted) {
      ctaLabel = 'Continue to sign in';
      onPressed = () => context.go(SignInPage.routePath);
    } else {
      ctaLabel = 'Start onboarding';
      onPressed = () => context.go(HowItWorksPage.routePath);
    }

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              const Spacer(),
              Container(
                height: 88,
                width: 88,
                decoration: BoxDecoration(
                  color: AppColors.selectedCard,
                  borderRadius: BorderRadius.circular(28),
                ),
                child: const Icon(
                  Icons.nights_stay_rounded,
                  size: 42,
                  color: AppColors.primaryDark,
                ),
              ),
              const SizedBox(height: 28),
              Text(
                'Build a sleep rhythm you can actually keep.',
                style: theme.textTheme.headlineLarge,
              ),
              const SizedBox(height: 16),
              Text(
                'Sleep Discipline helps you understand your habits, set a realistic target, and start a healthier routine step by step.',
                style: theme.textTheme.bodyLarge?.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
              const SizedBox(height: 28),
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(color: AppColors.border),
                ),
                child: const Row(
                  children: <Widget>[
                    Icon(Icons.auto_graph_rounded, color: AppColors.primary),
                    SizedBox(width: 14),
                    Expanded(
                      child: Text(
                        'A calm onboarding flow that adapts to your current routine.',
                        style: TextStyle(
                          color: AppColors.textPrimary,
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const Spacer(),
              ElevatedButton(
                onPressed: onPressed,
                child: Text(ctaLabel),
              ),
              const SizedBox(height: 12),
              Center(
                child: Text(
                  'Takes about 2 minutes',
                  style: theme.textTheme.bodyMedium,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
