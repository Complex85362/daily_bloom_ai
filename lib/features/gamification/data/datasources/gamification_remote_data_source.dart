import "package:cloud_firestore/cloud_firestore.dart";
import "../../../../core/error/exceptions.dart";
import "../../domain/entities/badge_entity.dart";
import "../../domain/entities/user_stats_entity.dart";
import "../models/user_stats_mode.dart";


abstract class GamificationRemoteDataSource {
  Future<(UserStatsModel, List<String>)> recordInteraction({
    required String uid,
    required String displayName,
    required int pointsPerInteraction,
  });
  Stream<UserStatsModel> watchUserStats(String uid);
  Future<List<UserStatsModel>> getLeaderboard({int limit});
}

class GamificationRemoteDataSourceImpl implements GamificationRemoteDataSource {
  final FirebaseFirestore firestore;
  GamificationRemoteDataSourceImpl(this.firestore);

  CollectionReference<Map<String, dynamic>> get _stats => firestore.collection("userStats");

  bool _isSameDay(DateTime a, DateTime b) => a.year == b.year && a.month == b.month && a.day == b.day;

  @override
  Future<(UserStatsModel, List<String>)> recordInteraction({
    required String uid,
    required String displayName,
    required int pointsPerInteraction,
  }) async {
    try {
      return await firestore.runTransaction<(UserStatsModel, List<String>)>((txn) async {
        final docRef = _stats.doc(uid);
        final snapshot = await txn.get(docRef);

        UserStatsModel current = snapshot.exists
            ? UserStatsModel.fromFirestore(snapshot.data()!, uid)
            : UserStatsModel.initial(uid, displayName);

        final now = DateTime.now();
        int newStreak = current.currentStreak;

        if (current.lastInteractionDate == null) {
          newStreak = 1;
        } else if (_isSameDay(current.lastInteractionDate!, now)) {
          newStreak = current.currentStreak == 0 ? 1 : current.currentStreak;
        } else if (_isSameDay(current.lastInteractionDate!.add(const Duration(days: 1)), now)) {
          newStreak = current.currentStreak + 1;
        } else {
          newStreak = 1; // streak broken
        }

        final updated = current.copyWith(
          points: current.points + pointsPerInteraction,
          currentStreak: newStreak,
          longestStreak: newStreak > current.longestStreak ? newStreak : current.longestStreak,
          totalInteractions: current.totalInteractions + 1,
          lastInteractionDate: now,
        );

        final newlyEarned = _evaluateNewBadges(previous: current, updated: updated);
        final withBadges = UserStatsModel.fromEntity(
          updated.copyWith(earnedBadgeIds: [...updated.earnedBadgeIds, ...newlyEarned]),
        );

        txn.set(docRef, withBadges.toFirestore(), SetOptions(merge: true));
        return (withBadges, newlyEarned);
      });
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  /// Pure function: compares before/after stats and returns badge ids that
  /// just became true and were not already earned. Keeping this logic here
  /// (rather than scattered across Cloud Functions) keeps it easy to unit
  /// test and easy to extend with new badges.
  List<String> _evaluateNewBadges({required UserStatsEntity previous, required UserStatsEntity updated}) {
    final earned = <String>[];
    void maybeAward(BadgeEntity badge, bool condition) {
      if (condition && !previous.earnedBadgeIds.contains(badge.id)) earned.add(badge.id);
    }

    maybeAward(BadgeCatalogue.fiveQuestions, updated.totalInteractions >= 5);
    maybeAward(BadgeCatalogue.twentyFiveQuestions, updated.totalInteractions >= 25);
    maybeAward(BadgeCatalogue.sevenDayStreak, updated.currentStreak >= 7);
    maybeAward(BadgeCatalogue.thirtyDayStreak, updated.currentStreak >= 30);
    maybeAward(BadgeCatalogue.explorerReached, updated.level == UserLevel.explorer);
    maybeAward(BadgeCatalogue.proReached, updated.level == UserLevel.pro);

    return earned;
  }

  @override
  Stream<UserStatsModel> watchUserStats(String uid) {
    return _stats.doc(uid).snapshots().map((snap) {
      if (!snap.exists) return UserStatsModel.initial(uid, "");
      return UserStatsModel.fromFirestore(snap.data()!, uid);
    });
  }

  @override
  Future<List<UserStatsModel>> getLeaderboard({int limit = 20}) async {
    try {
      final query = await _stats.orderBy("points", descending: true).limit(limit).get();
      return query.docs.map((d) => UserStatsModel.fromFirestore(d.data(), d.id)).toList();
    } catch (e) {
      throw ServerException(e.toString());
    }
  }
}