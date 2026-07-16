import "package:cloud_firestore/cloud_firestore.dart";
import "../../domain/entities/user_entity.dart";


class UserModel extends UserEntity {
  const UserModel({
    required super.uid,
    super.email,
    super.displayName,
    super.photoUrl,
    super.hasCompletedOnboarding,
    super.interests,
  });

  factory UserModel.fromFirebaseUser(dynamic firebaseUser) {
    return UserModel(
      uid: firebaseUser.uid,
      email: firebaseUser.email,
      displayName: firebaseUser.displayName,
      photoUrl: firebaseUser.photoUrl,
    );
  }

  factory UserModel.fromFirestore(Map<String, dynamic> data, String uid) {
    return UserModel(
      uid: uid,
      email: data["email"] as String?,
      displayName: data["displayName"] as String?,
      photoUrl: data["photoUrl"] as String?,
      hasCompletedOnboarding: data["hasCompletedOnboarding"] as bool? ?? false,
      interests: List<String>.from(data["interests"] as List? ?? const []),
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      "email": email,
      "displayName": displayName,
      "photoUrl": photoUrl,
      "hasCompletedOnboarding": hasCompletedOnboarding,
      "interests": interests,
      "createdAt": FieldValue.serverTimestamp(),
    };
  }

  factory UserModel.fromEntity(UserEntity entity) => UserModel(
    uid: entity.uid,
    email: entity.email,
    displayName: entity.displayName,
    photoUrl: entity.photoUrl,
    hasCompletedOnboarding: entity.hasCompletedOnboarding,
    interests: entity.interests,
  );
}