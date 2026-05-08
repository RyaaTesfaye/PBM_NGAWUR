class LeaderboardEntryModel {
  final String userId;
  final String username;
  final String? profileImageUrl;
  final String? activeTitle;
  final int rank;
  final int totalXp;
  final int streak;
  final int level;

  const LeaderboardEntryModel({
    required this.userId,
    required this.username,
    this.profileImageUrl,
    this.activeTitle,
    required this.rank,
    this.totalXp = 0,
    this.streak = 0,
    this.level = 1,
  });

  factory LeaderboardEntryModel.fromMap(Map<String, dynamic> map) {
    return LeaderboardEntryModel(
      userId: map['userId'] ?? '',
      username: map['username'] ?? '',
      profileImageUrl: map['profileImageUrl'],
      activeTitle: map['activeTitle'],
      rank: map['rank'] ?? 0,
      totalXp: map['totalXp'] ?? 0,
      streak: map['streak'] ?? 0,
      level: map['level'] ?? 1,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'userId': userId,
      'username': username,
      'profileImageUrl': profileImageUrl,
      'activeTitle': activeTitle,
      'rank': rank,
      'totalXp': totalXp,
      'streak': streak,
      'level': level,
    };
  }
}
