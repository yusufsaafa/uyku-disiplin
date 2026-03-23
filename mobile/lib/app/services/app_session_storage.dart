import 'package:mobile/app/providers/app_session_provider.dart';
import 'package:mobile/features/onboarding/presentation/state/onboarding_state.dart';
import 'package:mobile/features/verification/presentation/state/wake_trigger_scheduler_state.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AppSessionStorage {
  const AppSessionStorage();

  static const String _isAuthenticatedKey = 'app_session.is_authenticated';
  static const String _onboardingCompletedKey =
      'app_session.onboarding_completed';
  static const String _selectedChallengeKey =
      'app_session.onboarding.selected_challenge';
  static const String _currentBedtimeKey =
      'app_session.onboarding.current_bedtime';
  static const String _currentWakeTimeKey =
      'app_session.onboarding.current_wake_time';
  static const String _targetBedtimeKey =
      'app_session.onboarding.target_bedtime';
  static const String _targetWakeTimeKey =
      'app_session.onboarding.target_wake_time';
  static const String _dailyRiskKey = 'app_session.onboarding.daily_risk';
  static const String _verificationMethodKey =
      'app_session.onboarding.verification_method';
  static const String _toleranceOptionKey =
      'app_session.onboarding.tolerance_option';
  static const String _lastVerificationAtKey =
      'app_session.last_verification_at';
  static const String _wakeTriggerSimulationModeKey =
      'app_session.wake_trigger.simulation_mode';
  static const String _wakeTriggerSimulationDateKey =
      'app_session.wake_trigger.simulation_date';

  Future<AppSessionState> load() async {
    final SharedPreferences preferences = await SharedPreferences.getInstance();
    final OnboardingState initialOnboarding = OnboardingState.initial();

    final String? selectedChallengeName =
        preferences.getString(_selectedChallengeKey);
    final String? currentBedtimeValue =
        preferences.getString(_currentBedtimeKey);
    final String? currentWakeTimeValue =
        preferences.getString(_currentWakeTimeKey);
    final String? targetBedtimeValue = preferences.getString(_targetBedtimeKey);
    final String? targetWakeTimeValue =
        preferences.getString(_targetWakeTimeKey);
    final String? dailyRiskName = preferences.getString(_dailyRiskKey);
    final String? verificationMethodName =
        preferences.getString(_verificationMethodKey);
    final String? toleranceOptionName =
        preferences.getString(_toleranceOptionKey);
    final String? wakeTriggerSimulationModeName =
        preferences.getString(_wakeTriggerSimulationModeKey);
    final String? wakeTriggerSimulationDateValue =
        preferences.getString(_wakeTriggerSimulationDateKey);

    final OnboardingState onboardingState = OnboardingState(
      selectedChallenge: selectedChallengeName == null
          ? null
          : SleepChallenge.values.byName(selectedChallengeName),
      currentBedtime: currentBedtimeValue == null
          ? initialOnboarding.currentBedtime
          : DateTime.parse(currentBedtimeValue),
      currentWakeTime: currentWakeTimeValue == null
          ? initialOnboarding.currentWakeTime
          : DateTime.parse(currentWakeTimeValue),
      targetBedtime: targetBedtimeValue == null
          ? initialOnboarding.targetBedtime
          : DateTime.parse(targetBedtimeValue),
      targetWakeTime: targetWakeTimeValue == null
          ? initialOnboarding.targetWakeTime
          : DateTime.parse(targetWakeTimeValue),
      dailyRisk: dailyRiskName == null
          ? initialOnboarding.dailyRisk
          : DailyRisk.values.byName(dailyRiskName),
      verificationMethod: verificationMethodName == null
          ? initialOnboarding.verificationMethod
          : VerificationMethod.values.byName(verificationMethodName),
      toleranceOption: toleranceOptionName == null
          ? initialOnboarding.toleranceOption
          : ToleranceOption.values.byName(toleranceOptionName),
      weeklyTargets: initialOnboarding.weeklyTargets,
    ).copyWith();

    return AppSessionState(
      isAuthenticated: preferences.getBool(_isAuthenticatedKey) ?? false,
      onboardingCompleted:
          preferences.getBool(_onboardingCompletedKey) ?? false,
      onboardingState: onboardingState,
      isRestored: true,
      lastVerificationAt: preferences.getString(_lastVerificationAtKey) == null
          ? null
          : DateTime.parse(preferences.getString(_lastVerificationAtKey)!),
      wakeTriggerSimulationMode: wakeTriggerSimulationModeName == null
          ? WakeTriggerSimulationMode.automatic
          : WakeTriggerSimulationMode.values.byName(
              wakeTriggerSimulationModeName,
            ),
      wakeTriggerSimulationDate: wakeTriggerSimulationDateValue == null
          ? null
          : DateTime.parse(wakeTriggerSimulationDateValue),
    );
  }

  Future<void> save(AppSessionState state) async {
    final SharedPreferences preferences = await SharedPreferences.getInstance();
    final OnboardingState onboarding = state.onboardingState;

    await preferences.setBool(_isAuthenticatedKey, state.isAuthenticated);
    await preferences.setBool(
      _onboardingCompletedKey,
      state.onboardingCompleted,
    );

    if (onboarding.selectedChallenge == null) {
      await preferences.remove(_selectedChallengeKey);
    } else {
      await preferences.setString(
        _selectedChallengeKey,
        onboarding.selectedChallenge!.name,
      );
    }

    await preferences.setString(
      _currentBedtimeKey,
      onboarding.currentBedtime.toIso8601String(),
    );
    await preferences.setString(
      _currentWakeTimeKey,
      onboarding.currentWakeTime.toIso8601String(),
    );
    await preferences.setString(
      _targetBedtimeKey,
      onboarding.targetBedtime.toIso8601String(),
    );
    await preferences.setString(
      _targetWakeTimeKey,
      onboarding.targetWakeTime.toIso8601String(),
    );
    await preferences.setString(_dailyRiskKey, onboarding.dailyRisk.name);
    await preferences.setString(
      _verificationMethodKey,
      onboarding.verificationMethod.name,
    );
    await preferences.setString(
      _toleranceOptionKey,
      onboarding.toleranceOption.name,
    );

    if (state.lastVerificationAt == null) {
      await preferences.remove(_lastVerificationAtKey);
    } else {
      await preferences.setString(
        _lastVerificationAtKey,
        state.lastVerificationAt!.toIso8601String(),
      );
    }

    await preferences.setString(
      _wakeTriggerSimulationModeKey,
      state.wakeTriggerSimulationMode.name,
    );

    if (state.wakeTriggerSimulationDate == null) {
      await preferences.remove(_wakeTriggerSimulationDateKey);
    } else {
      await preferences.setString(
        _wakeTriggerSimulationDateKey,
        state.wakeTriggerSimulationDate!.toIso8601String(),
      );
    }
  }
}
