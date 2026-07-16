import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "../../../../core/constants/app_colors.dart";
import "../../../../core/constants/app_interests.dart";
import "../../../../core/constants/app_text_styles.dart";
import "../../../auth/presentation/bloc/auth_bloc.dart";
import "../bloc/onboarding_bloc.dart";
import "../widgets/interest_chip.dart";

/// Shown once, right after signup, before the user ever reaches chat.
/// Selections are written to Firestore and later injected into every
/// AI system prompt so responses stay personalized.
class InterestSelectionPage extends StatelessWidget {
  const InterestSelectionPage({super.key});

  @override
  Widget build(BuildContext context) {
    final uid = context.select((AuthBloc bloc) => bloc.state.user?.uid);

    return Scaffold(
      body: SafeArea(
        child: BlocConsumer<OnboardingBloc, OnboardingState>(
          listener: (context, state) {
            if (state.status == OnboardingStatus.failure) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(state.errorMessage ?? "Could not save preferences")),
              );
            }
            // On success, AuthBloc.authStateChanges will pick up the Firestore
            // update via AuthCheckRequested (see MainNavigator) and route to chat.
          },
          builder: (context, state) {
            return Padding(
              padding: const EdgeInsets.fromLTRB(24, 24, 24, 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("What matters to you?", style: AppTextStyles.display(size: 24)),
                  const SizedBox(height: 8),
                  Text(
                    "Pick a few topics. Your AI companion will tailor every answer around them.",
                    style: AppTextStyles.body(color: AppColors.inkSoft),
                  ),
                  const SizedBox(height: 24),
                  Wrap(
                    spacing: 10,
                    runSpacing: 10,
                    children: kAvailableInterests.map((interest) {
                      final selected = state.selectedInterests.contains(interest.id);
                      return InterestChip(
                        interest: interest,
                        selected: selected,
                        onTap: () => context.read<OnboardingBloc>().add(InterestToggled(interest.id)),
                      );
                    }).toList(),
                  ),
                  const Spacer(),
                  Text("You can change these anytime from your profile.", style: AppTextStyles.label(size: 11)),
                  const SizedBox(height: 14),
                  ElevatedButton(
                    onPressed: state.canSubmit && uid != null
                        ? () {
                      context.read<OnboardingBloc>().add(OnboardingSubmitted(uid));
                      context.read<AuthBloc>().add(AuthCheckRequested());
                    }
                        : null,
                    child: state.status == OnboardingStatus.submitting
                        ? const SizedBox(
                      height: 20, width: 20,
                      child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
                    )
                        : const Text("Continue"),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}