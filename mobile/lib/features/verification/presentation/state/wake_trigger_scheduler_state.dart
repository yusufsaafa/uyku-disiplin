enum WakeTriggerSimulationMode {
  automatic,
  upcoming,
  dueNow,
  missed,
  completed,
}

enum WakeTriggerWindowStatus {
  upcoming,
  dueNow,
  missed,
  completed,
}

class WakeTriggerSchedulerState {
  const WakeTriggerSchedulerState({
    required this.simulationMode,
  });

  final WakeTriggerSimulationMode simulationMode;

  factory WakeTriggerSchedulerState.initial() {
    return const WakeTriggerSchedulerState(
      simulationMode: WakeTriggerSimulationMode.automatic,
    );
  }

  WakeTriggerSchedulerState copyWith({
    WakeTriggerSimulationMode? simulationMode,
  }) {
    return WakeTriggerSchedulerState(
      simulationMode: simulationMode ?? this.simulationMode,
    );
  }
}

class WakeTriggerWindowSnapshot {
  const WakeTriggerWindowSnapshot({
    required this.status,
    required this.simulationMode,
    required this.windowStart,
    required this.windowEnd,
    this.relativeDuration,
  });

  final WakeTriggerWindowStatus status;
  final WakeTriggerSimulationMode simulationMode;
  final DateTime windowStart;
  final DateTime windowEnd;
  final Duration? relativeDuration;

  bool get isDueNow => status == WakeTriggerWindowStatus.dueNow;
  bool get isCompleted => status == WakeTriggerWindowStatus.completed;
  bool get isSimulated => simulationMode != WakeTriggerSimulationMode.automatic;
}
