import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "../../../../core/constants/app_colors.dart";
import "../../../../core/constants/app_text_styles.dart";
import "../../../auth/presentation/bloc/auth_bloc.dart";
import "../../domain/entities/badge_entity.dart";
import "../bloc/gamification_bloc.dart";
import "../widgets/badge_tile.dart";
import "../widgets/level_progress_bar.dart";
import "leaderboard_page.dart";

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final user = context.select((AuthBloc bloc) => bloc.state.user);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Profile"),
        actions: [
          IconButton(
            icon: const Icon(Icons.leaderboard_outlined),
            onPressed: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const LeaderboardPage())),
          ),
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () => context.read<AuthBloc>().add(AuthSignOutRequested()),
          ),
        ],
      ),
      body: BlocBuilder<GamificationBloc, GamificationState>(
        builder: (context, state) {
          final stats = state.stats;
          if (stats == null) return const Center(child: CircularProgressIndicator(color: AppColors.moss));

          return ListView(
            padding: const EdgeInsets.all(20),
            children: [
              CircleAvatar(
                radius: 34,
                backgroundColor: AppColors.mossPale,
                backgroundImage: user?.photoUrl != null ? NetworkImage(user!.photoUrl!) : null,
                child: user?.photoUrl == null ? const Icon(Icons.person, color: AppColors.moss, size: 32) : null,
              ),
              const SizedBox(height: 12),
              Text(user?.displayName ?? "Bloom user", style: AppTextStyles.display(size: 20)),
              if (user?.interests.isNotEmpty ?? false)
                Padding(
                  padding: const EdgeInsets.only(top: 4),
                  child: Text(user!.interests.join(" \u00B7 "), style: AppTextStyles.body(color: AppColors.inkSoft)),
                ),
              const SizedBox(height: 20),
              LevelProgressBar(stats: stats),
              const SizedBox(height: 20),
              Row(
                children: [
                  _StatCard(label: "Current streak", value: "${stats.currentStreak} d"),
                  const SizedBox(width: 12),
                  _StatCard(label: "Questions asked", value: "${stats.totalInteractions}"),
                ],
              ),
              const SizedBox(height: 24),
              Text("Badges", style: AppTextStyles.display(size: 18)),
              const SizedBox(height: 12),
              Wrap(
                spacing: 10,
                runSpacing: 10,
                children: BadgeCatalogue.all
                    .map((badge) => BadgeTile(badge: badge, earned: stats.earnedBadgeIds.contains(badge.id)))
                    .toList(),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String label;
  final String value;
  const _StatCard({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: AppColors.line),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(value, style: AppTextStyles.display(size: 22)),
            Text(label, style: AppTextStyles.label(size: 11)),
          ],
        ),
      ),
    );
  }
}