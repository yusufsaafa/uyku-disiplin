import 'package:go_router/go_router.dart';
import 'package:mobile/features/auth/presentation/pages/sign_in_page.dart';
import 'package:mobile/features/auth/presentation/pages/sign_up_page.dart';
import 'package:mobile/features/home/presentation/pages/home_page.dart';
import 'package:mobile/features/onboarding/presentation/pages/launch_gate_page.dart';
import 'package:mobile/features/onboarding/presentation/pages/welcome_page.dart';
import 'package:mobile/features/onboarding/presentation/pages/commitment_method_page.dart';
import 'package:mobile/features/onboarding/presentation/pages/commitment_settings_page.dart';
import 'package:mobile/features/onboarding/presentation/pages/current_sleep_page.dart';
import 'package:mobile/features/onboarding/presentation/pages/gradual_plan_page.dart';
import 'package:mobile/features/onboarding/presentation/pages/how_it_works_page.dart';
import 'package:mobile/features/onboarding/presentation/pages/onboarding_questions_page.dart';
import 'package:mobile/features/onboarding/presentation/pages/plan_summary_page.dart';
import 'package:mobile/features/onboarding/presentation/pages/target_sleep_page.dart';
import 'package:mobile/features/plan/presentation/pages/plan_detail_page.dart';
import 'package:mobile/features/report/presentation/pages/weekly_report_page.dart';
import 'package:mobile/features/science/presentation/pages/science_page.dart';
import 'package:mobile/features/settings/presentation/pages/settings_page.dart';
import 'package:mobile/features/verification/presentation/pages/verification_page.dart';
import 'package:mobile/features/verification/presentation/pages/wake_trigger_page.dart';
import 'package:mobile/features/wallet/presentation/pages/wallet_page.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: LaunchGatePage.routePath,
  routes: <RouteBase>[
    GoRoute(
      path: LaunchGatePage.routePath,
      name: LaunchGatePage.routeName,
      builder: (context, state) => const LaunchGatePage(),
    ),
    GoRoute(
      path: WelcomePage.routePath,
      name: WelcomePage.routeName,
      builder: (context, state) => const WelcomePage(),
    ),
    GoRoute(
      path: HowItWorksPage.routePath,
      name: HowItWorksPage.routeName,
      builder: (context, state) => const HowItWorksPage(),
    ),
    GoRoute(
      path: OnboardingQuestionsPage.routePath,
      name: OnboardingQuestionsPage.routeName,
      builder: (context, state) => const OnboardingQuestionsPage(),
    ),
    GoRoute(
      path: CurrentSleepPage.routePath,
      name: CurrentSleepPage.routeName,
      builder: (context, state) => const CurrentSleepPage(),
    ),
    GoRoute(
      path: TargetSleepPage.routePath,
      name: TargetSleepPage.routeName,
      builder: (context, state) => const TargetSleepPage(),
    ),
    GoRoute(
      path: GradualPlanPage.routePath,
      name: GradualPlanPage.routeName,
      builder: (context, state) => const GradualPlanPage(),
    ),
    GoRoute(
      path: CommitmentSettingsPage.routePath,
      name: CommitmentSettingsPage.routeName,
      builder: (context, state) => const CommitmentSettingsPage(),
    ),
    GoRoute(
      path: CommitmentMethodPage.routePath,
      name: CommitmentMethodPage.routeName,
      builder: (context, state) => const CommitmentMethodPage(),
    ),
    GoRoute(
      path: PlanSummaryPage.routePath,
      name: PlanSummaryPage.routeName,
      builder: (context, state) => const PlanSummaryPage(),
    ),
    GoRoute(
      path: SignUpPage.routePath,
      name: SignUpPage.routeName,
      builder: (context, state) => const SignUpPage(),
    ),
    GoRoute(
      path: SignInPage.routePath,
      name: SignInPage.routeName,
      builder: (context, state) => const SignInPage(),
    ),
    GoRoute(
      path: HomePage.routePath,
      name: HomePage.routeName,
      builder: (context, state) => const HomePage(),
    ),
    GoRoute(
      path: PlanDetailPage.routePath,
      name: PlanDetailPage.routeName,
      builder: (context, state) => const PlanDetailPage(),
    ),
    GoRoute(
      path: WalletPage.routePath,
      name: WalletPage.routeName,
      builder: (context, state) => const WalletPage(),
    ),
    GoRoute(
      path: WeeklyReportPage.routePath,
      name: WeeklyReportPage.routeName,
      builder: (context, state) => const WeeklyReportPage(),
    ),
    GoRoute(
      path: SciencePage.routePath,
      name: SciencePage.routeName,
      builder: (context, state) => const SciencePage(),
    ),
    GoRoute(
      path: SettingsPage.routePath,
      name: SettingsPage.routeName,
      builder: (context, state) => const SettingsPage(),
    ),
    GoRoute(
      path: WakeTriggerPage.routePath,
      name: WakeTriggerPage.routeName,
      builder: (context, state) => const WakeTriggerPage(),
    ),
    GoRoute(
      path: VerificationPage.routePath,
      name: VerificationPage.routeName,
      builder: (context, state) => const VerificationPage(),
    ),
  ],
);
