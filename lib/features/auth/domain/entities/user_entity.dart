import "package:equatable/equatable.dart";

class UserEntity extends Equatable {
  final String uid;
  final String? email;
  final String? displayName;
  final String? photoUrl;
  final bool hasCompletedOnboarding;
  final List<String> interests;

  const UserEntity({
    required this.uid,
    this.email,
    this.displayName,
    this.photoUrl,
    this.hasCompletedOnboarding = false,
    this.interests = const [],
  });

  UserEntity copyWith({
    bool? hasCompletedOnboarding,
    List<String>? interests,
  }) {
    return UserEntity(
      uid: uid,
      email: email,
      displayName: displayName,
      photoUrl: photoUrl,
      hasCompletedOnboarding: hasCompletedOnboarding ?? this.hasCompletedOnboarding,
      interests: interests ?? this.interests,
    );
  }

  @override
  List<Object?> get props => [uid, email, displayName, photoUrl, hasCompletedOnboarding, interests];
}