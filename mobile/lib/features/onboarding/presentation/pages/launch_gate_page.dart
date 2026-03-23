import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:mobile/app/providers/app_session_provider.dart';
import 'package:mobile/app/theme/app_colors.dart';
import 'package:mobile/features/auth/presentation/pages/sign_in_page.dart';
import 'package:mobile/features/home/presentation/pages/home_page.dart';
import 'package:mobile/features/onboarding/presentation/pages/welcome_page.dart';
import 'package:mobile/features/verification/presentation/pages/wake_trigger_page.dart';
import 'package:mobile/features/verification/presentation/providers/wake_trigger_scheduler_provider.dart';

class LaunchGatePage extends ConsumerWidget {
  const LaunchGatePage({super.key});

  static const String routeName = 'launch-gate';
  static const String routePath = '/';

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final session = ref.watch(appSessionProvider);
    final wakeSnapshot = ref.watch(wakeTriggerSnapshotProvider);

    if (session.isRestored) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!context.mounted) {
          return;
        }

        if (session.isAuthenticated &&
            wakeSnapshot.isDueNow &&
            !session.hasVerifiedToday) {
          context.go(WakeTriggerPage.routePath);
        } else if (session.isAuthenticated) {
          context.go(HomePage.routePath);
        } else if (session.onboardingCompleted) {
          context.go(SignInPage.routePath);
        } else {
          context.go(WelcomePage.routePath);
        }
      });
    }

    return const Scaffold(
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            _LaunchMark(),
            SizedBox(height: 18),
            CircularProgressIndicator(),
            SizedBox(height: 14),
            Text(
              'Preparing your session...',
              style: TextStyle(color: AppColors.textSecondary),
            ),
          ],
        ),
      ),
    );
  }
}

class _LaunchMark extends StatelessWidget {
  const _LaunchMark();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 84,
      height: 84,
      decoration: BoxDecoration(
        color: AppColors.selectedCard,
        borderRadius: BorderRadius.circular(26),
      ),
      alignment: Alignment.center,
      child: const Icon(
        Icons.nights_stay_rounded,
        size: 40,
        color: AppColors.primaryDark,
      ),
    );
  }
}
