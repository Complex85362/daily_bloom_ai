import "package:flutter/material.dart";
import "../../../../core/constants/app_colors.dart";
import "../../../../core/constants/app_text_styles.dart";
import "../../domain/entities/user_stats_entity.dart";

class LevelProgressBar extends StatelessWidget {
  final UserStatsEntity stats;
  const LevelProgressBar({super.key, required this.stats});

  @override
  Widget build(BuildContext context) {
    final level = stats.level;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.line),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(level.label, style: AppTextStyles.display(size: 18)),
              Text("${stats.points} pts", style: AppTextStyles.label(color: AppColors.moss)),
            ],
          ),
          const SizedBox(height: 10),
          ClipRRect(
            borderRadius: BorderRadius.circular(999),
            child: LinearProgressIndicator(
              value: stats.levelProgress,
              minHeight: 8,
              backgroundColor: AppColors.mossPale,
              color: AppColors.moss,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            level == UserLevel.pro ? "Top level reached!" : "Keep chatting to reach ${level == UserLevel.beginner ? "Explorer" : "Pro"}.",
            style: AppTextStyles.label(size: 11),
          ),
        ],
      ),
    );
  }
}