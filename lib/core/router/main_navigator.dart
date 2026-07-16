import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "../../features/auth/presentation/bloc/auth_bloc.dart";
import "../../features/auth/presentation/pages/login_page.dart";
import "../../features/auth/presentation/pages/splash_page.dart";
import "../../features/chat/presentation/bloc/chat_bloc.dart";
import "../../features/chat/presentation/pages/chat_page.dart";
import "../../features/gamification/presentation/bloc/gamification_bloc.dart";
import "../../features/onboarding/presentation/bloc/onboarding_bloc.dart";
import "../../features/onboarding/presentation/pages/interest_selection_page.dart";
import "../di/injection_container.dart";


class MainNavigator extends StatelessWidget {
  const MainNavigator({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthBloc, AuthState>(
      builder: (context, state) {
        switch (state.status) {
          case AuthStatus.unknown:
          case AuthStatus.loading:
            return const SplashPage();

          case AuthStatus.unauthenticated:
          case AuthStatus.error:
            return const LoginPage();

          case AuthStatus.authenticatedNeedsOnboarding:
            return BlocProvider(
              create: (_) => OnboardingBloc(saveUserInterests: sl()),
              child: const InterestSelectionPage(),
            );

          case AuthStatus.authenticated:
            final user = state.user!;
            return MultiBlocProvider(
              providers: [
                BlocProvider(
                  create: (_) => sl<GamificationBloc>()..add(GamificationStarted(user.uid)),
                ),
                BlocProvider(
                  create: (context) => ChatBloc(
                    sendMessage: sl(),
                    onMessageExchanged: () {}, // Actual trigger lives in ChatPage listener.
                  ),
                ),
              ],
              child: const ChatPage(),
            );
        }
      },
    );
  }
}