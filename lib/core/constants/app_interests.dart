class AppInterest {
  final String id;
  final String label;
  final String emoji;
  const AppInterest(this.id, this.label, this.emoji);
}

const List<AppInterest> kAvailableInterests = [
  AppInterest("tech", "Tech", "\u{1F4BB}"),
  AppInterest("fitness", "Fitness", "\u{1F3CB}"),
  AppInterest("travel", "Travel", "\u2708\uFE0F"),
  AppInterest("food", "Food", "\u{1F35D}"),
  AppInterest("finance", "Finance", "\u{1F4B0}"),
  AppInterest("wellness", "Wellness", "\u{1F9D8}"),
  AppInterest("career", "Career", "\u{1F4BC}"),
  AppInterest("creativity", "Creativity", "\u{1F3A8}"),
];