import "package:flutter/material.dart";
import "../../../../core/constants/app_colors.dart";
import "../../../../core/constants/app_text_styles.dart";
import "../../../../core/di/injection_container.dart";
import "../../domain/entities/user_stats_entity.dart";
import "../../domain/usecases/get_leaderboard.dart";

class LeaderboardPage extends StatefulWidget {
  const LeaderboardPage({super.key});

  @override
  State<LeaderboardPage> createState() => _LeaderboardPageState();
}

class _LeaderboardPageState extends State<LeaderboardPage> {
  late Future<List<UserStatsEntity>> _future;

  @override
  void initState() {
    super.initState();
    _future = sl<GetLeaderboard>()(const GetLeaderboardParams()).then(
          (either) => either.fold((failure) => throw Exception(failure.message), (list) => list),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Leaderboard")),
      body: FutureBuilder<List<UserStatsEntity>>(
        future: _future,
        builder: (context, snapshot) {
          if (snapshot.connectionState != ConnectionState.done) {
            return const Center(child: CircularProgressIndicator(color: AppColors.moss));
          }
          if (snapshot.hasError || !snapshot.hasData) {
            return const Center(child: Text("Could not load the leaderboard."));
          }
          final entries = snapshot.data!;
          if (entries.isEmpty) return const Center(child: Text("No scores yet -- start chatting!"));

          return ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: entries.length,
            separatorBuilder: (_, __) => const SizedBox(height: 8),
            itemBuilder: (context, index) {
              final entry = entries[index];
              return Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: AppColors.line),
                ),
                child: Row(
                  children: [
                    Text("#${index + 1}", style: AppTextStyles.display(size: 16, color: AppColors.moss)),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Text(
                        entry.displayName.isEmpty ? "Bloom user" : entry.displayName,
                        style: AppTextStyles.body(weight: FontWeight.w600),
                      ),
                    ),
                    Text("${entry.points} pts", style: AppTextStyles.label(color: AppColors.moss)),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }
}