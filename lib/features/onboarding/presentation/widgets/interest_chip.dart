import "package:flutter/material.dart";
import "../../../../core/constants/app_colors.dart";
import "../../../../core/constants/app_text_styles.dart";
import "../../../../core/constants/app_interests.dart";

class InterestChip extends StatelessWidget {
  final AppInterest interest;
  final bool selected;
  final VoidCallback onTap;

  const InterestChip({super.key, required this.interest, required this.selected, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color: selected ? AppColors.moss : Colors.white,
          borderRadius: BorderRadius.circular(999),
          border: Border.all(color: selected ? AppColors.moss : AppColors.line, width: 1.5),
        ),
        child: Text(
          "${interest.emoji}  ${interest.label}",
          style: AppTextStyles.body(weight: FontWeight.w600, color: selected ? Colors.white : AppColors.inkSoft),
        ),
      ),
    );
  }
}