enum SleepChallenge {
  fallingAsleep(
    label: 'I struggle to fall asleep on time',
    description:
        'My nights drift later than I want and it is hard to settle down.',
  ),
  wakingUp(
    label: 'I have trouble waking up consistently',
    description:
        'Mornings feel different every day and I want a steadier routine.',
  ),
  screenTime(
    label: 'Late screen time keeps me up',
    description:
        'I stay on my phone or laptop longer than I intend before bed.',
  ),
  balance(
    label: 'I want a healthier overall sleep rhythm',
    description:
        'I am looking for a more balanced schedule that I can maintain.',
  );

  const SleepChallenge({
    required this.label,
    required this.description,
  });

  final String label;
  final String description;
}

enum DailyRisk {
  low(
    label: 'Low risk',
    description: 'Gentle accountability with fewer consequences.',
  ),
  medium(
    label: 'Medium risk',
    description: 'Balanced pressure for staying close to the plan.',
  ),
  high(
    label: 'High risk',
    description: 'Strong accountability if you miss your target.',
  );

  const DailyRisk({
    required this.label,
    required this.description,
  });

  final String label;
  final String description;
}

enum VerificationMethod {
  selfie(
    label: 'Morning selfie',
    description: 'Upload a quick proof photo when you wake up.',
  ),
  qrCode(
    label: 'QR check-in',
    description: 'Scan a QR code placed away from your bed.',
  ),
  focusCheck(
    label: 'Focus challenge',
    description: 'Complete a short alertness check before snoozing.',
  );

  const VerificationMethod({
    required this.label,
    required this.description,
  });

  final String label;
  final String description;
}

enum ToleranceOption {
  five(label: '5 min', minutes: 5),
  ten(label: '10 min', minutes: 10),
  fifteen(label: '15 min', minutes: 15);

  const ToleranceOption({
    required this.label,
    required this.minutes,
  });

  final String label;
  final int minutes;
}

class WeeklyTarget {
  const WeeklyTarget({
    required this.weekNumber,
    required this.wakeTime,
    required this.bedtime,
  });

  final int weekNumber;
  final DateTime wakeTime;
  final DateTime bedtime;
}

class OnboardingState {
  const OnboardingState({
    required this.selectedChallenge,
    required this.currentBedtime,
    required this.currentWakeTime,
    required this.targetBedtime,
    required this.targetWakeTime,
    required this.dailyRisk,
    required this.verificationMethod,
    required this.toleranceOption,
    required this.weeklyTargets,
  });

  final SleepChallenge? selectedChallenge;
  final DateTime currentBedtime;
  final DateTime currentWakeTime;
  final DateTime targetBedtime;
  final DateTime targetWakeTime;
  final DailyRisk dailyRisk;
  final VerificationMethod verificationMethod;
  final ToleranceOption toleranceOption;
  final List<WeeklyTarget> weeklyTargets;

  factory OnboardingState.initial() {
    final DateTime now = DateTime.now();
    final DateTime currentBedtime =
        DateTime(now.year, now.month, now.day, 0, 30);
    final DateTime currentWakeTime =
        DateTime(now.year, now.month, now.day, 8, 30);
    final DateTime targetBedtime =
        DateTime(now.year, now.month, now.day, 23, 0);
    final DateTime targetWakeTime =
        DateTime(now.year, now.month, now.day, 7, 0);

    return OnboardingState(
      selectedChallenge: null,
      currentBedtime: currentBedtime,
      currentWakeTime: currentWakeTime,
      targetBedtime: targetBedtime,
      targetWakeTime: targetWakeTime,
      dailyRisk: DailyRisk.medium,
      verificationMethod: VerificationMethod.qrCode,
      toleranceOption: ToleranceOption.ten,
      weeklyTargets: _buildWeeklyTargets(
        currentWakeTime: currentWakeTime,
        targetWakeTime: targetWakeTime,
        currentBedtime: currentBedtime,
        targetBedtime: targetBedtime,
      ),
    );
  }

  OnboardingState copyWith({
    SleepChallenge? selectedChallenge,
    DateTime? currentBedtime,
    DateTime? currentWakeTime,
    DateTime? targetBedtime,
    DateTime? targetWakeTime,
    DailyRisk? dailyRisk,
    VerificationMethod? verificationMethod,
    ToleranceOption? toleranceOption,
    List<WeeklyTarget>? weeklyTargets,
  }) {
    final DateTime nextCurrentBedtime = currentBedtime ?? this.currentBedtime;
    final DateTime nextCurrentWakeTime =
        currentWakeTime ?? this.currentWakeTime;
    final DateTime nextTargetBedtime = targetBedtime ?? this.targetBedtime;
    final DateTime nextTargetWakeTime = targetWakeTime ?? this.targetWakeTime;

    return OnboardingState(
      selectedChallenge: selectedChallenge ?? this.selectedChallenge,
      currentBedtime: nextCurrentBedtime,
      currentWakeTime: nextCurrentWakeTime,
      targetBedtime: nextTargetBedtime,
      targetWakeTime: nextTargetWakeTime,
      dailyRisk: dailyRisk ?? this.dailyRisk,
      verificationMethod: verificationMethod ?? this.verificationMethod,
      toleranceOption: toleranceOption ?? this.toleranceOption,
      weeklyTargets: weeklyTargets ??
          _buildWeeklyTargets(
            currentWakeTime: nextCurrentWakeTime,
            targetWakeTime: nextTargetWakeTime,
            currentBedtime: nextCurrentBedtime,
            targetBedtime: nextTargetBedtime,
          ),
    );
  }
}

List<WeeklyTarget> _buildWeeklyTargets({
  required DateTime currentWakeTime,
  required DateTime targetWakeTime,
  required DateTime currentBedtime,
  required DateTime targetBedtime,
}) {
  const int totalWeeks = 4;
  final int wakeDelta = targetWakeTime.difference(currentWakeTime).inMinutes;
  final int bedDelta = targetBedtime.difference(currentBedtime).inMinutes;

  return List<WeeklyTarget>.generate(totalWeeks, (int index) {
    final int step = index + 1;
    final double progress = step / totalWeeks;

    return WeeklyTarget(
      weekNumber: step,
      wakeTime: currentWakeTime.add(
        Duration(minutes: (wakeDelta * progress).round()),
      ),
      bedtime: currentBedtime.add(
        Duration(minutes: (bedDelta * progress).round()),
      ),
    );
  });
}
