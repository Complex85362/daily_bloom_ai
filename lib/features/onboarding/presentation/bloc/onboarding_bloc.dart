import "package:equatable/equatable.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "../../domain/usecases/save_user_interests.dart";

part "onboarding_event.dart";
part "onboarding_state.dart";

class OnboardingBloc extends Bloc<OnboardingEvent, OnboardingState> {
  final SaveUserInterests saveUserInterests;

  OnboardingBloc({required this.saveUserInterests}) : super(const OnboardingState()) {
    on<InterestToggled>(_onToggled);
    on<OnboardingSubmitted>(_onSubmitted);
  }

  void _onToggled(InterestToggled event, Emitter<OnboardingState> emit) {
    final current = Set<String>.from(state.selectedInterests);
    current.contains(event.interestId) ? current.remove(event.interestId) : current.add(event.interestId);
    emit(state.copyWith(selectedInterests: current));
  }

  Future<void> _onSubmitted(OnboardingSubmitted event, Emitter<OnboardingState> emit) async {
    emit(state.copyWith(status: OnboardingStatus.submitting));
    final result = await saveUserInterests(
      SaveUserInterestsParams(uid: event.uid, interestIds: state.selectedInterests.toList()),
    );
    result.fold(
          (failure) => emit(state.copyWith(status: OnboardingStatus.failure, errorMessage: failure.message)),
          (_) => emit(state.copyWith(status: OnboardingStatus.success)),
    );
  }
}