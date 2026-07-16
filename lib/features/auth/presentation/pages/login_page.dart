import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "../../../../core/constants/app_colors.dart";
import "../../../../core/constants/app_text_styles.dart";
import "../bloc/auth_bloc.dart";
import "../widgets/social_sign_in_button.dart";

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocConsumer<AuthBloc, AuthState>(
        listener: (context, state) {
          if (state.status == AuthStatus.error) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.errorMessage ?? "Sign-in failed"), backgroundColor: AppColors.danger),
            );
          }
        },
        builder: (context, state) {
          final loading = state.status == AuthStatus.loading;
          return SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 28),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Container(
                    width: 64,
                    height: 64,
                    alignment: Alignment.center,
                    decoration: const BoxDecoration(shape: BoxShape.circle, color: AppColors.moss),
                    child: const Icon(Icons.spa_outlined, color: Colors.white, size: 30),
                  ),
                  const SizedBox(height: 20),
                  Center(child: Text("Welcome to Daily Bloom", style: AppTextStyles.display(size: 24), textAlign: TextAlign.center)),
                  const SizedBox(height: 8),
                  Center(
                    child: Text(
                      "Sign in to get AI answers tailored to what you actually care about.",
                      style: AppTextStyles.body(color: AppColors.inkSoft),
                      textAlign: TextAlign.center,
                    ),
                  ),
                  const SizedBox(height: 40),
                  if (loading)
                    const Center(child: CircularProgressIndicator(color: AppColors.moss))
                  else ...[
                    SocialSignInButton(
                      label: "Continue with Google",
                      icon: Icons.g_mobiledata,
                      onPressed: () => context.read<AuthBloc>().add(AuthGoogleSignInRequested()),
                    ),
                    // Facebook sign-in intentionally omitted for now — no
                    // Facebook app has been configured yet. Add it back here
                    // (SocialSignInButton + AuthFacebookSignInRequested)
                    // once auth_bloc.dart / auth_repository.dart / the
                    // remote data source have Facebook restored too.
                  ],
                  const SizedBox(height: 24),
                  Text(
                    "By continuing you agree to our Terms & Privacy Policy.",
                    style: AppTextStyles.label(size: 11),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}