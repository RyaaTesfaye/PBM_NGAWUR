/// Tingkat kesulitan dungeon
enum DungeonDifficulty {
  tutorial,  // Level 1-5
  normal,    // Level 6-15
  hard,      // Level 16-30
  raid,      // Level 31+
}

class DungeonModel {
  final String id;
  final String name;
  final String description;
  final String backgroundImage;
  final DungeonDifficulty difficulty;
  final int requiredLevel;        // Level minimum untuk masuk
  final int? requiredStrength;    // Stat STR minimum (opsional)
  final int? requiredFocus;       // Stat FOC minimum (opsional)
  final int totalFloors;          // Jumlah lantai/stage
  final int currentFloor;         // Progress user
  final List<String> enemyIds;    // ID musuh per floor
  final int rewardXp;
  final int rewardGold;
  final String? rewardItemId;
  final bool isUnlocked;
  final bool isCompleted;

  const DungeonModel({
    required this.id,
    required this.name,
    required this.description,
    this.backgroundImage = '',
    required this.difficulty,
    required this.requiredLevel,
    this.requiredStrength,
    this.requiredFocus,
    this.totalFloors = 5,
    this.currentFloor = 0,
    this.enemyIds = const [],
    this.rewardXp = 200,
    this.rewardGold = 50,
    this.rewardItemId,
    this.isUnlocked = false,
    this.isCompleted = false,
  });

  /// Cek apakah user memenuhi syarat masuk
  bool canEnter({required int userLevel, int? userStrength, int? userFocus}) {
    if (userLevel < requiredLevel) return false;
    if (requiredStrength != null && (userStrength ?? 0) < requiredStrength!) {
      return false;
    }
    if (requiredFocus != null && (userFocus ?? 0) < requiredFocus!) {
      return false;
    }
    return true;
  }

  /// Progress dungeon (0.0 - 1.0)
  double get progress =>
      totalFloors > 0 ? (currentFloor / totalFloors).clamp(0.0, 1.0) : 0.0;

  /// Label kesulitan untuk UI
  String get difficultyLabel {
    switch (difficulty) {
      case DungeonDifficulty.tutorial:
        return 'Tutorial';
      case DungeonDifficulty.normal:
        return 'Normal';
      case DungeonDifficulty.hard:
        return 'Hard';
      case DungeonDifficulty.raid:
        return 'Raid Boss';
    }
  }

  factory DungeonModel.fromMap(Map<String, dynamic> map, String id) {
    return DungeonModel(
      id: id,
      name: map['name'] ?? '',
      description: map['description'] ?? '',
      backgroundImage: map['backgroundImage'] ?? '',
      difficulty: DungeonDifficulty.values.byName(
        map['difficulty'] ?? 'tutorial',
      ),
      requiredLevel: map['requiredLevel'] ?? 1,
      requiredStrength: map['requiredStrength'],
      requiredFocus: map['requiredFocus'],
      totalFloors: map['totalFloors'] ?? 5,
      currentFloor: map['currentFloor'] ?? 0,
      enemyIds: List<String>.from(map['enemyIds'] ?? []),
      rewardXp: map['rewardXp'] ?? 200,
      rewardGold: map['rewardGold'] ?? 50,
      rewardItemId: map['rewardItemId'],
      isUnlocked: map['isUnlocked'] ?? false,
      isCompleted: map['isCompleted'] ?? false,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'description': description,
      'backgroundImage': backgroundImage,
      'difficulty': difficulty.name,
      'requiredLevel': requiredLevel,
      'requiredStrength': requiredStrength,
      'requiredFocus': requiredFocus,
      'totalFloors': totalFloors,
      'currentFloor': currentFloor,
      'enemyIds': enemyIds,
      'rewardXp': rewardXp,
      'rewardGold': rewardGold,
      'rewardItemId': rewardItemId,
      'isUnlocked': isUnlocked,
      'isCompleted': isCompleted,
    };
  }
}
