import "package:cloud_firestore/cloud_firestore.dart";
import "package:firebase_auth/firebase_auth.dart";
import "package:flutter_dotenv/flutter_dotenv.dart";
import "package:get_it/get_it.dart";
import "package:http/http.dart" as http;

import "../../features/auth/data/datasources/auth_remote_data_source.dart";
import "../../features/auth/data/repositories/auth_repository_impl.dart";
import "../../features/auth/domain/repositories/auth_repository.dart";
import "../../features/auth/domain/usecases/get_current_user.dart";
import "../../features/auth/domain/usecases/sign_in_with_google.dart";
import "../../features/auth/domain/usecases/sign_out.dart";
import "../../features/auth/presentation/bloc/auth_bloc.dart";

import "../../features/onboarding/data/datasources/onboarding_remote_data_source.dart";
import "../../features/onboarding/data/repositories/onboarding_repository_impl.dart";
import "../../features/onboarding/domain/repositories/onboarding_repository.dart";
import "../../features/onboarding/domain/usecases/save_user_interests.dart";
import "../../features/onboarding/presentation/bloc/onboarding_bloc.dart";

import "../../features/chat/data/datasources/chat_remote_data_source.dart";
import "../../features/chat/data/repositories/chat_repository_impl.dart";
import "../../features/chat/domain/repositories/chat_repository.dart";
import "../../features/chat/domain/usecases/send_message.dart";

import "../../features/gamification/data/datasources/gamification_remote_data_source.dart";
import "../../features/gamification/data/repositories/gamification_repository_impl.dart";
import "../../features/gamification/domain/repositories/gamification_repository.dart";
import "../../features/gamification/domain/usecases/get_leaderboard.dart";
import "../../features/gamification/domain/usecases/record_chat_interaction.dart";
import "../../features/gamification/presentation/bloc/gamification_bloc.dart";


final sl = GetIt.instance;

Future<void> initDependencies() async {
  // ---- External / firm-wide singletons ----
  sl.registerLazySingleton(() => FirebaseAuth.instance);
  sl.registerLazySingleton(() => FirebaseFirestore.instance);
  sl.registerLazySingleton(() => http.Client());

  _initAuth();
  _initOnboarding();
  _initChat();
  _initGamification();
}

void _initAuth() {
  sl.registerLazySingleton<AuthRemoteDataSource>(
        () => AuthRemoteDataSourceImpl(firebaseAuth: sl(), firestore: sl()),
  );
  sl.registerLazySingleton<AuthRepository>(() => AuthRepositoryImpl(sl()));
  sl.registerLazySingleton(() => SignInWithGoogle(sl()));
  sl.registerLazySingleton(() => SignOut(sl()));
  sl.registerLazySingleton(() => GetCurrentUser(sl()));
  sl.registerFactory(
        () => AuthBloc(
      signInWithGoogle: sl(),
      signOutUseCase: sl(),
      getCurrentUser: sl(),
      repository: sl(),
    ),
  );
}

void _initOnboarding() {
  sl.registerLazySingleton<OnboardingRemoteDataSource>(() => OnboardingRemoteDataSourceImpl(sl()));
  sl.registerLazySingleton<OnboardingRepository>(() => OnboardingRepositoryImpl(sl()));
  sl.registerLazySingleton(() => SaveUserInterests(sl()));
  sl.registerFactory(() => OnboardingBloc(saveUserInterests: sl()));
}

void _initChat() {
  final apiKey = dotenv.env["GEMINI_API_KEY"] ?? "";
  sl.registerLazySingleton<ChatRemoteDataSource>(
        () => GeminiChatRemoteDataSource(client: sl(), apiKey: apiKey),
  );
  sl.registerLazySingleton<ChatRepository>(() => ChatRepositoryImpl(sl()));
  sl.registerLazySingleton(() => SendMessage(sl()));

}

void _initGamification() {
  sl.registerLazySingleton<GamificationRemoteDataSource>(() => GamificationRemoteDataSourceImpl(sl()));
  sl.registerLazySingleton<GamificationRepository>(() => GamificationRepositoryImpl(sl()));
  sl.registerLazySingleton(() => RecordChatInteraction(sl()));
  sl.registerLazySingleton(() => GetLeaderboard(sl()));
  sl.registerFactory(() => GamificationBloc(recordChatInteraction: sl(), repository: sl()));
}