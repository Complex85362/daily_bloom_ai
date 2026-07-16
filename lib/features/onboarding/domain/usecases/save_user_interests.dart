import "package:dartz/dartz.dart";
import "package:equatable/equatable.dart";
import "../../../../core/error/failures.dart";
import "../../../../core/usecase/usecase.dart";
import "../repositories/onboarding_repository.dart";

class SaveUserInterestsParams extends Equatable {
  final String uid;
  final List<String> interestIds;
  const SaveUserInterestsParams({required this.uid, required this.interestIds});
  @override
  List<Object?> get props => [uid, interestIds];
}

class SaveUserInterests implements UseCase<void, SaveUserInterestsParams> {
  final OnboardingRepository repository;
  SaveUserInterests(this.repository);

  @override
  Future<Either<Failure, void>> call(SaveUserInterestsParams params) {
    return repository.saveInterests(uid: params.uid, interestIds: params.interestIds);
  }
}