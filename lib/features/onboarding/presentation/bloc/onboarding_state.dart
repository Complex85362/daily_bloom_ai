part of "onboarding_bloc.dart";

enum OnboardingStatus { initial, submitting, success, failure }

class OnboardingState extends Equatable {
  final Set<String> selectedInterests;
  final OnboardingStatus status;
  final String? errorMessage;

  const OnboardingState({
    this.selectedInterests = const {},
    this.status = OnboardingStatus.initial,
    this.errorMessage,
  });

  bool get canSubmit => selectedInterests.isNotEmpty && status != OnboardingStatus.submitting;

  OnboardingState copyWith({Set<String>? selectedInterests, OnboardingStatus? status, String? errorMessage}) {
    return OnboardingState(
      selectedInterests: selectedInterests ?? this.selectedInterests,
      status: status ?? this.status,
      errorMessage: errorMessage,
    );
  }

  @override
  List<Object?> get props => [selectedInterests, status, errorMessage];
}