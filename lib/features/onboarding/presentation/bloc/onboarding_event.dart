part of "onboarding_bloc.dart";

abstract class OnboardingEvent extends Equatable {
  const OnboardingEvent();
  @override
  List<Object?> get props => [];
}

class InterestToggled extends OnboardingEvent {
  final String interestId;
  const InterestToggled(this.interestId);
  @override
  List<Object?> get props => [interestId];
}

class OnboardingSubmitted extends OnboardingEvent {
  final String uid;
  const OnboardingSubmitted(this.uid);
  @override
  List<Object?> get props => [uid];
}