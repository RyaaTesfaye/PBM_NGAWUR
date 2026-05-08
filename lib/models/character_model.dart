/// Statistik karakter RPG yang disinkronisasi dari aktivitas nyata pengguna.
///
/// - [strength] ← Workout & push-up
/// - [focus]    ← Sesi belajar / produktivitas
/// - [endurance]← Streak konsistensi harian
/// - [agility]  ← Lari outdoor (GPS tracking)
class CharacterModel {
  final String userId;
  final String avatarImageUrl;
  final String? borderImageUrl;
  final int strength;
  final int focus;
  final int endurance;
  final int agility;

  const CharacterModel({
    required this.userId,
    this.avatarImageUrl = '',
    this.borderImageUrl,
    this.strength = 1,
    this.focus = 1,
    this.endurance = 1,
    this.agility = 1,
  });

  /// Total power rating (untuk leaderboard & matchmaking)
  int get totalPower => strength + focus + endurance + agility;

  /// Damage dasar di battle (dipengaruhi STR)
  int get baseDamage => (strength * 2.5).round();

  /// Defense di battle (dipengaruhi END)
  int get baseDefense => (endurance * 1.8).round();

  /// Speed / urutan giliran di battle (dipengaruhi AGI)
  int get baseSpeed => (agility * 1.5).round();

  /// Skill power di battle (dipengaruhi FOC)
  int get skillPower => (focus * 3.0).round();

  factory CharacterModel.fromMap(Map<String, dynamic> map, String userId) {
    return CharacterModel(
      userId: userId,
      avatarImageUrl: map['avatarImageUrl'] ?? '',
      borderImageUrl: map['borderImageUrl'],
      strength: map['strength'] ?? 1,
      focus: map['focus'] ?? 1,
      endurance: map['endurance'] ?? 1,
      agility: map['agility'] ?? 1,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'avatarImageUrl': avatarImageUrl,
      'borderImageUrl': borderImageUrl,
      'strength': strength,
      'focus': focus,
      'endurance': endurance,
      'agility': agility,
    };
  }

  CharacterModel copyWith({
    String? avatarImageUrl,
    String? borderImageUrl,
    int? strength,
    int? focus,
    int? endurance,
    int? agility,
  }) {
    return CharacterModel(
      userId: userId,
      avatarImageUrl: avatarImageUrl ?? this.avatarImageUrl,
      borderImageUrl: borderImageUrl ?? this.borderImageUrl,
      strength: strength ?? this.strength,
      focus: focus ?? this.focus,
      endurance: endurance ?? this.endurance,
      agility: agility ?? this.agility,
    );
  }
}
