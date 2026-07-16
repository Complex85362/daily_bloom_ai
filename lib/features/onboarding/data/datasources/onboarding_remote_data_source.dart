import "package:cloud_firestore/cloud_firestore.dart";
import "../../../../core/error/exceptions.dart";

abstract class OnboardingRemoteDataSource {
  Future<void> saveInterests({required String uid, required List<String> interestIds});
}

class OnboardingRemoteDataSourceImpl implements OnboardingRemoteDataSource {
  final FirebaseFirestore firestore;
  OnboardingRemoteDataSourceImpl(this.firestore);

  @override
  Future<void> saveInterests({required String uid, required List<String> interestIds}) async {
    try {
      await firestore.collection("users").doc(uid).update({
        "interests": interestIds,
        "hasCompletedOnboarding": true,
      });
    } catch (e) {
      throw ServerException(e.toString());
    }
  }
}