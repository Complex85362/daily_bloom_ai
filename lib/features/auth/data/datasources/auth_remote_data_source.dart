import "package:cloud_firestore/cloud_firestore.dart";
import "package:firebase_auth/firebase_auth.dart" as fb;
import "package:google_sign_in/google_sign_in.dart";
import "../../../../core/error/exceptions.dart";
import "../models/user_model.dart";


abstract class AuthRemoteDataSource {
  Future<UserModel> signInWithGoogle();
  Future<void> signOut();
  Future<UserModel?> getCurrentUser();
  Stream<UserModel?> get authStateChanges;
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final fb.FirebaseAuth firebaseAuth;
  final FirebaseFirestore firestore;
  final GoogleSignIn googleSignIn;

  AuthRemoteDataSourceImpl({
    required this.firebaseAuth,
    required this.firestore,
    GoogleSignIn? googleSignIn,
  }) : googleSignIn = googleSignIn ?? GoogleSignIn();

  @override
  Future<UserModel> signInWithGoogle() async {
    try {
      final googleUser = await googleSignIn.signIn();
      if (googleUser == null) {
        throw AuthException("Google sign-in was cancelled.");
      }
      final googleAuth = await googleUser.authentication;
      final credential = fb.GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );
      final userCredential = await firebaseAuth.signInWithCredential(credential);
      return _upsertUserDocument(userCredential.user!, userCredential.additionalUserInfo?.isNewUser ?? false);
    } on fb.FirebaseAuthException catch (e) {
      throw AuthException(e.message ?? "Google sign-in failed.");
    }
  }

  /// Creates the Firestore profile doc on first sign-in, otherwise reads it.
  /// This is where `hasCompletedOnboarding` and `interests` come from --
  /// they never live in Firebase Auth itself, only Firestore.
  Future<UserModel> _upsertUserDocument(fb.User firebaseUser, bool isNewUser) async {
    final docRef = firestore.collection("users").doc(firebaseUser.uid);
    if (isNewUser) {
      final newUser = UserModel.fromFirebaseUser(firebaseUser);
      await docRef.set(newUser.toFirestore());
      return newUser;
    }
    final snapshot = await docRef.get();
    if (!snapshot.exists) {
      final newUser = UserModel.fromFirebaseUser(firebaseUser);
      await docRef.set(newUser.toFirestore());
      return newUser;
    }
    return UserModel.fromFirestore(snapshot.data()!, firebaseUser.uid);
  }

  @override
  Future<void> signOut() async {
    await Future.wait([
      firebaseAuth.signOut(),
      googleSignIn.signOut(),
    ]);
  }

  @override
  Future<UserModel?> getCurrentUser() async {
    final user = firebaseAuth.currentUser;
    if (user == null) return null;
    final snapshot = await firestore.collection("users").doc(user.uid).get();
    if (!snapshot.exists) return UserModel.fromFirebaseUser(user);
    return UserModel.fromFirestore(snapshot.data()!, user.uid);
  }

  @override
  Stream<UserModel?> get authStateChanges {
    return firebaseAuth.authStateChanges().asyncMap((user) async {
      if (user == null) return null;
      final snapshot = await firestore.collection("users").doc(user.uid).get();
      if (!snapshot.exists) return UserModel.fromFirebaseUser(user);
      return UserModel.fromFirestore(snapshot.data()!, user.uid);
    });
  }
}