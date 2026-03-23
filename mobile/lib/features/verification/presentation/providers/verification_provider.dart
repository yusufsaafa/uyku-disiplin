import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mobile/features/verification/presentation/state/verification_state.dart';

final StateNotifierProvider<VerificationNotifier, VerificationState>
    verificationProvider =
    StateNotifierProvider<VerificationNotifier, VerificationState>(
  (Ref ref) => VerificationNotifier(),
);

class VerificationNotifier extends StateNotifier<VerificationState> {
  VerificationNotifier() : super(VerificationState.initial());

  void selectTab(VerificationTab tab) {
    state = state.copyWith(selectedTab: tab);
  }

  void capturePhoto() {
    state = state.copyWith(photoCaptured: true);
  }

  void completeMotion() {
    state = state.copyWith(motionCompleted: true);
  }

  void reset() {
    state = VerificationState.initial();
  }
}
