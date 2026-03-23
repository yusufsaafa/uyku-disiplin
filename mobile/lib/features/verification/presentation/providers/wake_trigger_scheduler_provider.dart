import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mobile/app/providers/app_session_provider.dart';
import 'package:mobile/features/verification/presentation/state/wake_trigger_scheduler_state.dart';

final Provider<WakeTriggerScheduler> wakeTriggerSchedulerProvider =
    Provider<WakeTriggerScheduler>(
  (Ref ref) => const WakeTriggerScheduler(),
);

final Provider<WakeTriggerWindowSnapshot> wakeTriggerSnapshotProvider =
    Provider<WakeTriggerWindowSnapshot>(
  (Ref ref) {
    final WakeTriggerScheduler scheduler =
        ref.watch(wakeTriggerSchedulerProvider);
    final AppSessionState session = ref.watch(appSessionProvider);

    return scheduler.resolveSnapshot(session: session);
  },
);

class WakeTriggerScheduler {
  const WakeTriggerScheduler();

  WakeTriggerWindowSnapshot resolveSnapshot({
    required AppSessionState session,
    DateTime? now,
  }) {
    final DateTime currentTime = now ?? DateTime.now();
    final WakeTriggerSimulationMode simulationMode =
        _effectiveSimulationMode(session, currentTime);

    switch (simulationMode) {
      case WakeTriggerSimulationMode.upcoming:
        final DateTime windowStart = currentTime.add(const Duration(minutes: 12));
        final DateTime windowEnd = windowStart.add(const Duration(minutes: 10));

        return WakeTriggerWindowSnapshot(
          status: WakeTriggerWindowStatus.upcoming,
          simulationMode: simulationMode,
          windowStart: windowStart,
          windowEnd: windowEnd,
          relativeDuration: windowStart.difference(currentTime),
        );
      case WakeTriggerSimulationMode.dueNow:
        final DateTime windowStart =
            currentTime.subtract(const Duration(minutes: 2));
        final DateTime windowEnd = currentTime.add(const Duration(minutes: 8));

        return WakeTriggerWindowSnapshot(
          status: WakeTriggerWindowStatus.dueNow,
          simulationMode: simulationMode,
          windowStart: windowStart,
          windowEnd: windowEnd,
          relativeDuration: windowEnd.difference(currentTime),
        );
      case WakeTriggerSimulationMode.missed:
        final DateTime windowEnd =
            currentTime.subtract(const Duration(minutes: 6));
        final DateTime windowStart =
            windowEnd.subtract(const Duration(minutes: 10));

        return WakeTriggerWindowSnapshot(
          status: WakeTriggerWindowStatus.missed,
          simulationMode: simulationMode,
          windowStart: windowStart,
          windowEnd: windowEnd,
        );
      case WakeTriggerSimulationMode.completed:
        final DateTime windowStart =
            currentTime.subtract(const Duration(minutes: 4));
        final DateTime windowEnd = currentTime.add(const Duration(minutes: 6));

        return WakeTriggerWindowSnapshot(
          status: WakeTriggerWindowStatus.completed,
          simulationMode: simulationMode,
          windowStart: windowStart,
          windowEnd: windowEnd,
        );
      case WakeTriggerSimulationMode.automatic:
        return _resolveAutomaticSnapshot(
          session: session,
          currentTime: currentTime,
        );
    }
  }

  WakeTriggerSimulationMode _effectiveSimulationMode(
    AppSessionState session,
    DateTime currentTime,
  ) {
    final DateTime? simulationDate = session.wakeTriggerSimulationDate;

    if (simulationDate == null) {
      return WakeTriggerSimulationMode.automatic;
    }

    final bool isSameDay = simulationDate.year == currentTime.year &&
        simulationDate.month == currentTime.month &&
        simulationDate.day == currentTime.day;

    if (!isSameDay) {
      return WakeTriggerSimulationMode.automatic;
    }

    return session.wakeTriggerSimulationMode;
  }

  WakeTriggerWindowSnapshot _resolveAutomaticSnapshot({
    required AppSessionState session,
    required DateTime currentTime,
  }) {
    final DateTime targetWakeTime = session.onboardingState.targetWakeTime;
    final DateTime windowStart = DateTime(
      currentTime.year,
      currentTime.month,
      currentTime.day,
      targetWakeTime.hour,
      targetWakeTime.minute,
    );
    final DateTime windowEnd = windowStart.add(
      Duration(minutes: session.onboardingState.toleranceOption.minutes),
    );

    if (session.hasVerifiedToday) {
      return WakeTriggerWindowSnapshot(
        status: WakeTriggerWindowStatus.completed,
        simulationMode: WakeTriggerSimulationMode.automatic,
        windowStart: windowStart,
        windowEnd: windowEnd,
      );
    }

    if (currentTime.isBefore(windowStart)) {
      return WakeTriggerWindowSnapshot(
        status: WakeTriggerWindowStatus.upcoming,
        simulationMode: WakeTriggerSimulationMode.automatic,
        windowStart: windowStart,
        windowEnd: windowEnd,
        relativeDuration: windowStart.difference(currentTime),
      );
    }

    if (!currentTime.isAfter(windowEnd)) {
      return WakeTriggerWindowSnapshot(
        status: WakeTriggerWindowStatus.dueNow,
        simulationMode: WakeTriggerSimulationMode.automatic,
        windowStart: windowStart,
        windowEnd: windowEnd,
        relativeDuration: windowEnd.difference(currentTime),
      );
    }

    return WakeTriggerWindowSnapshot(
      status: WakeTriggerWindowStatus.missed,
      simulationMode: WakeTriggerSimulationMode.automatic,
      windowStart: windowStart,
      windowEnd: windowEnd,
    );
  }
}
