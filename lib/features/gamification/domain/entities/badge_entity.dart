import "package:equatable/equatable.dart";

class BadgeEntity extends Equatable {
  final String id;
  final String title;
  final String description;
  final String emoji;

  const BadgeEntity({required this.id, required this.title, required this.description, required this.emoji});

  @override
  List<Object?> get props => [id, title, description, emoji];
}

class BadgeCatalogue {
  BadgeCatalogue._();

  static const fiveQuestions = BadgeEntity(
    id: "five_questions",
    title: "5 Questions Asked",
    description: "You asked Bloom 5 questions.",
    emoji: "\u{1F4AC}",
  );
  static const twentyFiveQuestions = BadgeEntity(
    id: "twenty_five_questions",
    title: "25 Questions Asked",
    description: "You asked Bloom 25 questions.",
    emoji: "\u{1F9E0}",
  );
  static const sevenDayStreak = BadgeEntity(
    id: "seven_day_streak",
    title: "7-Day Streak",
    description: "You showed up 7 days in a row.",
    emoji: "\u{1F525}",
  );
  static const thirtyDayStreak = BadgeEntity(
    id: "thirty_day_streak",
    title: "30-Day Streak",
    description: "A whole month of daily check-ins.",
    emoji: "\u{1F3C6}",
  );
  static const explorerReached = BadgeEntity(
    id: "explorer_reached",
    title: "Explorer Unlocked",
    description: "You leveled up to Explorer.",
    emoji: "\u{1F9ED}",
  );
  static const proReached = BadgeEntity(
    id: "pro_reached",
    title: "Pro Unlocked",
    description: "You leveled up to Pro.",
    emoji: "\u2B50",
  );

  static const all = [fiveQuestions, twentyFiveQuestions, sevenDayStreak, thirtyDayStreak, explorerReached, proReached];
}