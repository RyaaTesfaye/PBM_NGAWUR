class UserModel {
  final String uid;
  final String username;
  final String email;
  final String? profileImageUrl;
  final int level;
  final int currentXp;
  final int maxXp;
  final int gold;
  final int streak;
  final int longestStreak;
  final String? activeTitle;
  final String? guildId;
  final DateTime createdAt;
  final DateTime lastLoginAt;

  const UserModel({
    required this.uid,
    required this.username,
    required this.email,
    this.profileImageUrl,
    this.level = 1,
    this.currentXp = 0,
    this.maxXp = 100,
    this.gold = 0,
    this.streak = 0,
    this.longestStreak = 0,
    this.activeTitle,
    this.guildId,
    required this.createdAt,
    required this.lastLoginAt,
  });

  /// XP yang dibutuhkan per level (scaling formula)
  static int xpForLevel(int level) => (100 * level * 1.2).round();

  /// Cek apakah bisa level up
  bool get canLevelUp => currentXp >= maxXp;

  /// Persentase XP progress (0.0 - 1.0)
  double get xpProgress => maxXp > 0 ? (currentXp / maxXp).clamp(0.0, 1.0) : 0.0;

  /// Convert dari Firestore document
  factory UserModel.fromMap(Map<String, dynamic> map, String uid) {
    return UserModel(
      uid: uid,
      username: map['username'] ?? '',
      email: map['email'] ?? '',
      profileImageUrl: map['profileImageUrl'],
      level: map['level'] ?? 1,
      currentXp: map['currentXp'] ?? 0,
      maxXp: map['maxXp'] ?? 100,
      gold: map['gold'] ?? 0,
      streak: map['streak'] ?? 0,
      longestStreak: map['longestStreak'] ?? 0,
      activeTitle: map['activeTitle'],
      guildId: map['guildId'],
      createdAt: DateTime.tryParse(map['createdAt'] ?? '') ?? DateTime.now(),
      lastLoginAt: DateTime.tryParse(map['lastLoginAt'] ?? '') ?? DateTime.now(),
    );
  }

  /// Convert ke Firestore document
  Map<String, dynamic> toMap() {
    return {
      'username': username,
      'email': email,
      'profileImageUrl': profileImageUrl,
      'level': level,
      'currentXp': currentXp,
      'maxXp': maxXp,
      'gold': gold,
      'streak': streak,
      'longestStreak': longestStreak,
      'activeTitle': activeTitle,
      'guildId': guildId,
      'createdAt': createdAt.toIso8601String(),
      'lastLoginAt': lastLoginAt.toIso8601String(),
    };
  }

  /// Copy dengan perubahan tertentu
  UserModel copyWith({
    String? username,
    String? email,
    String? profileImageUrl,
    int? level,
    int? currentXp,
    int? maxXp,
    int? gold,
    int? streak,
    int? longestStreak,
    String? activeTitle,
    String? guildId,
    DateTime? lastLoginAt,
  }) {
    return UserModel(
      uid: uid,
      username: username ?? this.username,
      email: email ?? this.email,
      profileImageUrl: profileImageUrl ?? this.profileImageUrl,
      level: level ?? this.level,
      currentXp: currentXp ?? this.currentXp,
      maxXp: maxXp ?? this.maxXp,
      gold: gold ?? this.gold,
      streak: streak ?? this.streak,
      longestStreak: longestStreak ?? this.longestStreak,
      activeTitle: activeTitle ?? this.activeTitle,
      guildId: guildId ?? this.guildId,
      createdAt: createdAt,
      lastLoginAt: lastLoginAt ?? this.lastLoginAt,
    );
  }
}
