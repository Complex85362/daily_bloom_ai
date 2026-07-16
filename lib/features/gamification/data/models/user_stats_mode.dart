import "package:cloud_firestore/cloud_firestore.dart";
import "../../domain/entities/user_stats_entity.dart";

class UserStatsModel extends UserStatsEntity {
  const UserStatsModel({
    required super.uid,
    super.displayName,
    super.points,
    super.currentStreak,
    super.longestStreak,
    super.totalInteractions,
    super.lastInteractionDate,
    super.earnedBadgeIds,
  });

  factory UserStatsModel.initial(String uid, String displayName) =>
      UserStatsModel(uid: uid, displayName: displayName);

  factory UserStatsModel.fromFirestore(Map<String, dynamic> data, String uid) {
    final ts = data["lastInteractionDate"] as Timestamp?;
    return UserStatsModel(
      uid: uid,
      displayName: data["displayName"] as String? ?? "",
      points: data["points"] as int? ?? 0,
      currentStreak: data["currentStreak"] as int? ?? 0,
      longestStreak: data["longestStreak"] as int? ?? 0,
      totalInteractions: data["totalInteractions"] as int? ?? 0,
      lastInteractionDate: ts?.toDate(),
      earnedBadgeIds: List<String>.from(data["earnedBadgeIds"] as List? ?? const []),
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      "displayName": displayName,
      "points": points,
      "currentStreak": currentStreak,
      "longestStreak": longestStreak,
      "totalInteractions": totalInteractions,
      "lastInteractionDate": lastInteractionDate == null ? null : Timestamp.fromDate(lastInteractionDate!),
      "earnedBadgeIds": earnedBadgeIds,
    };
  }

  factory UserStatsModel.fromEntity(UserStatsEntity e) => UserStatsModel(
    uid: e.uid,
    displayName: e.displayName,
    points: e.points,
    currentStreak: e.currentStreak,
    longestStreak: e.longestStreak,
    totalInteractions: e.totalInteractions,
    lastInteractionDate: e.lastInteractionDate,
    earnedBadgeIds: e.earnedBadgeIds,
  );
}