import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:mobile/app/providers/app_session_provider.dart';
import 'package:mobile/app/theme/app_colors.dart';
import 'package:mobile/features/home/presentation/widgets/home_shortcut_card.dart';
import 'package:mobile/features/plan/presentation/pages/plan_detail_page.dart';
import 'package:mobile/features/report/presentation/pages/weekly_report_page.dart';
import 'package:mobile/features/science/presentation/pages/science_page.dart';
import 'package:mobile/features/settings/presentation/pages/settings_page.dart';
import 'package:mobile/features/verification/presentation/pages/wake_trigger_page.dart';
import 'package:mobile/features/verification/presentation/providers/wake_trigger_scheduler_provider.dart';
import 'package:mobile/features/verification/presentation/state/wake_trigger_scheduler_state.dart';
import 'package:mobile/features/wallet/presentation/pages/wallet_page.dart';

class HomePage extends ConsumerWidget {
  const HomePage({super.key});

  static const String routeName = 'home';
  static const String routePath = '/home';

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final session = ref.watch(appSessionProvider);
    final sessionNotifier = ref.read(appSessionProvider.notifier);
    final onboarding = session.onboardingState;
    final DateFormat formatter = DateFormat('h:mm a');
    final wakeSnapshot = ref.watch(wakeTriggerSnapshotProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Sleep Discipline'),
        actions: <Widget>[
          IconButton(
            onPressed: () => context.push(SettingsPage.routePath),
            icon: const Icon(Icons.settings_outlined),
            tooltip: 'Settings',
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(
                'Good morning, Yusuf',
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              const SizedBox(height: 10),
              Text(
                'Your next best action is to protect tonight so tomorrow morning stays on track.',
                style: Theme.of(context).textTheme.bodyLarge,
              ),
              const SizedBox(height: 22),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(22),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: <Color>[
                      AppColors.primary,
                      AppColors.primaryDark,
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(28),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.16),
                        borderRadius: BorderRadius.circular(99),
                      ),
                      child: const Text(
                        'Today summary',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    Text(
                      'Wake-up target',
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                            color: Colors.white.withValues(alpha: 0.84),
                          ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      formatter.format(onboarding.targetWakeTime),
                      style:
                          Theme.of(context).textTheme.headlineLarge?.copyWith(
                                color: Colors.white,
                              ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      session.hasVerifiedToday
                          ? 'Bugun dogrulama tamamlandi.'
                          : 'Risk: ${onboarding.dailyRisk.label} • Verification: ${onboarding.verificationMethod.label}',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: Colors.white.withValues(alpha: 0.84),
                          ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Tolerance: ${onboarding.toleranceOption.label}',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: Colors.white.withValues(alpha: 0.84),
                          ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      _buildWakeStatusText(
                        snapshot: wakeSnapshot,
                        formatter: formatter,
                      ),
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: Colors.white.withValues(alpha: 0.84),
                          ),
                    ),
                    const SizedBox(height: 18),
                    OutlinedButton(
                      onPressed: () => context.push(WakeTriggerPage.routePath),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: Colors.white,
                        side: BorderSide(
                          color: Colors.white.withValues(alpha: 0.22),
                        ),
                      ),
                      child: const Text('Test verification'),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(color: AppColors.border),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      'Wake trigger simulation',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Temporary developer controls for testing today\'s wake state and launch routing.',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                    const SizedBox(height: 12),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 10,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.background,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Text(
                        'Active state: ${_statusLabel(wakeSnapshot.status)}${wakeSnapshot.isSimulated ? ' • Debug override: ${_simulationLabel(wakeSnapshot.simulationMode)}' : ' • Using schedule'}',
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ),
                    const SizedBox(height: 14),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: <Widget>[
                        _DebugActionChip(
                          label: 'Simulate Upcoming',
                          onTap: () => sessionNotifier.simulateWakeTriggerStatus(
                            WakeTriggerSimulationMode.upcoming,
                          ),
                        ),
                        _DebugActionChip(
                          label: 'Simulate Due Now',
                          onTap: () => sessionNotifier.simulateWakeTriggerStatus(
                            WakeTriggerSimulationMode.dueNow,
                          ),
                        ),
                        _DebugActionChip(
                          label: 'Simulate Missed',
                          onTap: () => sessionNotifier.simulateWakeTriggerStatus(
                            WakeTriggerSimulationMode.missed,
                          ),
                        ),
                        _DebugActionChip(
                          label: 'Simulate Completed',
                          onTap: () => sessionNotifier.simulateWakeTriggerStatus(
                            WakeTriggerSimulationMode.completed,
                          ),
                        ),
                        _DebugActionChip(
                          label: 'Reset Today',
                          isPrimary: true,
                          onTap: sessionNotifier.resetTodayWakeStatus,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 22),
              GridView.count(
                crossAxisCount: 2,
                shrinkWrap: true,
                crossAxisSpacing: 14,
                mainAxisSpacing: 14,
                physics: const NeverScrollableScrollPhysics(),
                childAspectRatio: 0.82,
                children: <Widget>[
                  HomeShortcutCard(
                    title: 'Plan Details',
                    subtitle: 'Review targets and rules.',
                    icon: Icons.event_note_rounded,
                    onTap: () => context.push(PlanDetailPage.routePath),
                  ),
                  HomeShortcutCard(
                    title: 'Wallet',
                    subtitle: 'Balance and packages.',
                    icon: Icons.account_balance_wallet_rounded,
                    onTap: () => context.push(WalletPage.routePath),
                  ),
                  HomeShortcutCard(
                    title: 'Weekly Report',
                    subtitle: 'Streaks and weekly progress.',
                    icon: Icons.insights_rounded,
                    onTap: () => context.push(WeeklyReportPage.routePath),
                  ),
                  HomeShortcutCard(
                    title: 'Science',
                    subtitle: 'Why the system works.',
                    icon: Icons.psychology_alt_rounded,
                    onTap: () => context.push(SciencePage.routePath),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              Center(
                child: Text(
                  'Small, consistent mornings compound faster than perfect weeks.',
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DebugActionChip extends StatelessWidget {
  const _DebugActionChip({
    required this.label,
    required this.onTap,
    this.isPrimary = false,
  });

  final String label;
  final VoidCallback onTap;
  final bool isPrimary;

  @override
  Widget build(BuildContext context) {
    return ActionChip(
      label: Text(label),
      backgroundColor: isPrimary ? AppColors.selectedCard : AppColors.surface,
      side: const BorderSide(color: AppColors.border),
      onPressed: onTap,
    );
  }
}

String _buildWakeStatusText({
  required WakeTriggerWindowSnapshot snapshot,
  required DateFormat formatter,
}) {
  switch (snapshot.status) {
    case WakeTriggerWindowStatus.upcoming:
      final Duration? duration = snapshot.relativeDuration;
      if (duration == null) {
        return 'Next verification window starts at ${formatter.format(snapshot.windowStart)}.';
      }

      return 'Next verification window starts in ${_formatDuration(duration)}.';
    case WakeTriggerWindowStatus.dueNow:
      final Duration? duration = snapshot.relativeDuration;
      if (duration == null) {
        return 'Verification window is active now.';
      }

      return 'Verification window is active now. ${_formatDuration(duration)} left.';
    case WakeTriggerWindowStatus.missed:
      return 'Today\'s verification window closed at ${formatter.format(snapshot.windowEnd)}.';
    case WakeTriggerWindowStatus.completed:
      return 'Today\'s wake-up proof is already complete.';
  }
}

String _simulationLabel(WakeTriggerSimulationMode mode) {
  switch (mode) {
    case WakeTriggerSimulationMode.automatic:
      return 'Auto';
    case WakeTriggerSimulationMode.upcoming:
      return 'Upcoming';
    case WakeTriggerSimulationMode.dueNow:
      return 'Due now';
    case WakeTriggerSimulationMode.missed:
      return 'Missed';
    case WakeTriggerSimulationMode.completed:
      return 'Completed';
  }
}

String _statusLabel(WakeTriggerWindowStatus status) {
  switch (status) {
    case WakeTriggerWindowStatus.upcoming:
      return 'Upcoming';
    case WakeTriggerWindowStatus.dueNow:
      return 'Due now';
    case WakeTriggerWindowStatus.missed:
      return 'Missed';
    case WakeTriggerWindowStatus.completed:
      return 'Completed';
  }
}

String _formatDuration(Duration duration) {
  final int totalMinutes = duration.inMinutes;
  final int hours = totalMinutes ~/ 60;
  final int minutes = totalMinutes % 60;

  if (hours <= 0) {
    return '$minutes min';
  }

  return '${hours}h ${minutes.toString().padLeft(2, '0')}m';
}
