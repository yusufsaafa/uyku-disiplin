import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mobile/app/providers/app_session_provider.dart';
import 'package:mobile/features/onboarding/presentation/widgets/info_card.dart';
import 'package:mobile/features/onboarding/presentation/state/onboarding_state.dart';
import 'package:mobile/features/report/presentation/widgets/report_bar_chart.dart';
import 'package:mobile/features/report/presentation/widgets/report_stat_card.dart';

class WeeklyReportPage extends ConsumerWidget {
  const WeeklyReportPage({super.key});

  static const String routeName = 'weekly-report';
  static const String routePath = '/report/weekly';

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final onboarding = ref.watch(appSessionProvider).onboardingState;
    final int toleranceBonus = switch (onboarding.toleranceOption) {
      ToleranceOption.five => 0,
      ToleranceOption.ten => 1,
      ToleranceOption.fifteen => 2,
    };
    final int riskPenalty = switch (onboarding.dailyRisk) {
      DailyRisk.low => 0,
      DailyRisk.medium => 1,
      DailyRisk.high => 2,
    };
    final int wakeGapHours = onboarding.currentWakeTime
        .difference(onboarding.targetWakeTime)
        .inHours;
    final int successfulDays =
        (5 + toleranceBonus - riskPenalty - (wakeGapHours > 0 ? 1 : 0))
            .clamp(2, 7);
    final int missedDays = 7 - successfulDays;
    final int currentStreak = (successfulDays - riskPenalty).clamp(1, 7);
    final int lostCredits = missedDays *
        switch (onboarding.dailyRisk) {
          DailyRisk.low => 8,
          DailyRisk.medium => 14,
          DailyRisk.high => 22,
        };
    final List<double> weeklyBars = <double>[
      0.58,
      0.72,
      0.66,
      0.81,
      0.84,
      0.92,
      successfulDays / 7,
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Weekly Report'),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              GridView.count(
                crossAxisCount: 2,
                shrinkWrap: true,
                crossAxisSpacing: 14,
                mainAxisSpacing: 14,
                physics: const NeverScrollableScrollPhysics(),
                childAspectRatio: 1.2,
                children: <Widget>[
                  ReportStatCard(
                    label: 'Successful wake-ups',
                    value: '$successfulDays',
                  ),
                  ReportStatCard(
                    label: 'Current streak',
                    value: '$currentStreak days',
                  ),
                  ReportStatCard(label: 'Missed days', value: '$missedDays'),
                  ReportStatCard(
                    label: 'Lost credits',
                    value: '$lostCredits',
                  ),
                ],
              ),
              const SizedBox(height: 20),
              Text(
                'This week at a glance',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 14),
              ReportBarChart(
                values: weeklyBars,
                labels: const <String>['M', 'T', 'W', 'T', 'F', 'S', 'S'],
              ),
              const SizedBox(height: 18),
              InfoCard(
                icon: Icons.flag_circle_rounded,
                title: 'Next goal',
                message:
                    'Hold ${onboarding.targetWakeTime.hour.toString().padLeft(2, '0')}:${onboarding.targetWakeTime.minute.toString().padLeft(2, '0')} for four days in a row and this routine becomes your new baseline.',
              ),
              const SizedBox(height: 18),
              Text(
                'You are trending in the right direction. The misses are clustered after shorter nights, which suggests consistency at bedtime is still the highest-leverage improvement.',
                style: Theme.of(context).textTheme.bodyLarge,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
