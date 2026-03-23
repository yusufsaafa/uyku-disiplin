import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mobile/app/services/app_session_storage.dart';
import 'package:mobile/features/onboarding/presentation/state/onboarding_state.dart';
import 'package:mobile/features/verification/presentation/state/wake_trigger_scheduler_state.dart';

const Object _noValue = Object();

class AppSessionState {
  const AppSessionState({
    required this.isAuthenticated,
    required this.onboardingCompleted,
    required this.onboardingState,
    required this.isRestored,
    required this.lastVerificationAt,
    required this.wakeTriggerSimulationMode,
    required this.wakeTriggerSimulationDate,
  });

  final bool isAuthenticated;
  final bool onboardingCompleted;
  final OnboardingState onboardingState;
  final bool isRestored;
  final DateTime? lastVerificationAt;
  final WakeTriggerSimulationMode wakeTriggerSimulationMode;
  final DateTime? wakeTriggerSimulationDate;

  bool get hasVerifiedToday {
    if (lastVerificationAt == null) {
      return false;
    }

    final DateTime now = DateTime.now();

    return lastVerificationAt!.year == now.year &&
        lastVerificationAt!.month == now.month &&
        lastVerificationAt!.day == now.day;
  }

  factory AppSessionState.initial() {
    return AppSessionState(
      isAuthenticated: false,
      onboardingCompleted: false,
      onboardingState: OnboardingState.initial(),
      isRestored: false,
      lastVerificationAt: null,
      wakeTriggerSimulationMode: WakeTriggerSimulationMode.automatic,
      wakeTriggerSimulationDate: null,
    );
  }

  AppSessionState copyWith({
    bool? isAuthenticated,
    bool? onboardingCompleted,
    OnboardingState? onboardingState,
    bool? isRestored,
    Object? lastVerificationAt = _noValue,
    Object? wakeTriggerSimulationDate = _noValue,
    WakeTriggerSimulationMode? wakeTriggerSimulationMode,
  }) {
    return AppSessionState(
      isAuthenticated: isAuthenticated ?? this.isAuthenticated,
      onboardingCompleted: onboardingCompleted ?? this.onboardingCompleted,
      onboardingState: onboardingState ?? this.onboardingState,
      isRestored: isRestored ?? this.isRestored,
      lastVerificationAt: identical(lastVerificationAt, _noValue)
          ? this.lastVerificationAt
          : lastVerificationAt as DateTime?,
      wakeTriggerSimulationDate: identical(wakeTriggerSimulationDate, _noValue)
          ? this.wakeTriggerSimulationDate
          : wakeTriggerSimulationDate as DateTime?,
      wakeTriggerSimulationMode:
          wakeTriggerSimulationMode ?? this.wakeTriggerSimulationMode,
    );
  }
}

final Provider<AppSessionStorage> appSessionStorageProvider =
    Provider<AppSessionStorage>(
  (Ref ref) => const AppSessionStorage(),
);

final StateNotifierProvider<AppSessionNotifier, AppSessionState>
    appSessionProvider =
    StateNotifierProvider<AppSessionNotifier, AppSessionState>(
  (Ref ref) => AppSessionNotifier(ref.read(appSessionStorageProvider)),
);

class AppSessionNotifier extends StateNotifier<AppSessionState> {
  AppSessionNotifier(this._storage) : super(AppSessionState.initial()) {
    _restore();
  }

  final AppSessionStorage _storage;

  Future<void> _restore() async {
    try {
      state = await _storage.load();
    } catch (_) {
      state = state.copyWith(isRestored: true);
    }
  }

  void _persist() {
    unawaited(_storage.save(state));
  }

  void updateOnboardingState(OnboardingState onboardingState) {
    state = state.copyWith(onboardingState: onboardingState);
    _persist();
  }

  void completeOnboarding() {
    state = state.copyWith(onboardingCompleted: true);
    _persist();
  }

  void authenticate() {
    state = state.copyWith(isAuthenticated: true);
    _persist();
  }

  void authenticateAndCompleteOnboarding() {
    state = state.copyWith(
      isAuthenticated: true,
      onboardingCompleted: true,
    );
    _persist();
  }

  void signOut() {
    state = state.copyWith(
      isAuthenticated: false,
      onboardingCompleted: true,
    );
    _persist();
  }

  void completeTodayVerification() {
    state = state.copyWith(
      lastVerificationAt: DateTime.now(),
      wakeTriggerSimulationMode:
          state.wakeTriggerSimulationMode == WakeTriggerSimulationMode.automatic
              ? WakeTriggerSimulationMode.automatic
              : WakeTriggerSimulationMode.completed,
      wakeTriggerSimulationDate:
          state.wakeTriggerSimulationMode == WakeTriggerSimulationMode.automatic
              ? null
              : DateTime.now(),
    );
    _persist();
  }

  void simulateWakeTriggerStatus(WakeTriggerSimulationMode mode) {
    state = state.copyWith(
      wakeTriggerSimulationMode: mode,
      wakeTriggerSimulationDate: DateTime.now(),
      lastVerificationAt: mode == WakeTriggerSimulationMode.completed
          ? DateTime.now()
          : null,
    );
    _persist();
  }

  void resetTodayWakeStatus() {
    state = state.copyWith(
      lastVerificationAt: null,
      wakeTriggerSimulationMode: WakeTriggerSimulationMode.upcoming,
      wakeTriggerSimulationDate: DateTime.now(),
    );
    _persist();
  }
}
