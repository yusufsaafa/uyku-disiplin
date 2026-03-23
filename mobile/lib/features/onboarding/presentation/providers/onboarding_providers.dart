import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mobile/app/providers/app_session_provider.dart';

import '../state/onboarding_state.dart';

final StateNotifierProvider<OnboardingNotifier, OnboardingState>
    onboardingProvider =
    StateNotifierProvider<OnboardingNotifier, OnboardingState>(
  (Ref ref) => OnboardingNotifier(
    ref.read(appSessionProvider.notifier),
    ref.read(appSessionProvider).onboardingState,
  ),
);

class OnboardingNotifier extends StateNotifier<OnboardingState> {
  OnboardingNotifier(this._sessionNotifier, OnboardingState initialState)
      : super(initialState);

  final AppSessionNotifier _sessionNotifier;

  void _updateState(OnboardingState newState) {
    state = newState;
    _sessionNotifier.updateOnboardingState(newState);
  }

  void selectChallenge(SleepChallenge challenge) {
    _updateState(state.copyWith(selectedChallenge: challenge));
  }

  void updateCurrentBedtime(DateTime value) {
    _updateState(state.copyWith(currentBedtime: value));
  }

  void updateCurrentWakeTime(DateTime value) {
    _updateState(state.copyWith(currentWakeTime: value));
  }

  void updateTargetBedtime(DateTime value) {
    _updateState(state.copyWith(targetBedtime: value));
  }

  void updateTargetWakeTime(DateTime value) {
    _updateState(state.copyWith(targetWakeTime: value));
  }

  void selectDailyRisk(DailyRisk value) {
    _updateState(state.copyWith(dailyRisk: value));
  }

  void selectVerificationMethod(VerificationMethod value) {
    _updateState(state.copyWith(verificationMethod: value));
  }

  void selectToleranceOption(ToleranceOption value) {
    _updateState(state.copyWith(toleranceOption: value));
  }
}
