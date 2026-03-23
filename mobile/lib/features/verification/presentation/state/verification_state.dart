enum VerificationTab {
  photo,
  motion,
}

class VerificationState {
  const VerificationState({
    required this.selectedTab,
    required this.photoCaptured,
    required this.motionCompleted,
  });

  final VerificationTab selectedTab;
  final bool photoCaptured;
  final bool motionCompleted;

  factory VerificationState.initial() {
    return const VerificationState(
      selectedTab: VerificationTab.photo,
      photoCaptured: false,
      motionCompleted: false,
    );
  }

  bool get canVerify {
    return switch (selectedTab) {
      VerificationTab.photo => photoCaptured,
      VerificationTab.motion => motionCompleted,
    };
  }

  VerificationState copyWith({
    VerificationTab? selectedTab,
    bool? photoCaptured,
    bool? motionCompleted,
  }) {
    return VerificationState(
      selectedTab: selectedTab ?? this.selectedTab,
      photoCaptured: photoCaptured ?? this.photoCaptured,
      motionCompleted: motionCompleted ?? this.motionCompleted,
    );
  }
}
