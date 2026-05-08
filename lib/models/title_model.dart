/// Kategori title berdasarkan pilar pencapaian
enum TitleCategory {
  strength,    // Dari workout (Iron Fist, Legend: Strength)
  consistency, // Dari streak (The Beginning, Iron Will, Eternal Flame)
  exploration, // Dari dungeon (Dungeon Crawler, Conqueror)
  social,      // Dari guild (Guild Founder, Pillar of the Guild)
  hidden,      // Title rahasia (Arise, Monarch, First Dominator)
}

/// Rarity title
enum TitleRarity {
  common,
  rare,
  epic,
  legendary,
  unique, // Hanya 1 orang secara global (First Dominator)
}

class TitleModel {
  final String id;
  final String name;          // Contoh: "Iron Will"
  final String displayName;   // Contoh: "[Iron Will]"
  final String description;
  final TitleCategory category;
  final TitleRarity rarity;
  final String requirement;   // Deskripsi syarat
  final bool isUnlocked;
  final bool isActive;        // Hanya 1 title aktif pada satu waktu
  final DateTime? unlockedAt;

  const TitleModel({
    required this.id,
    required this.name,
    String? displayName,
    required this.description,
    required this.category,
    this.rarity = TitleRarity.common,
    required this.requirement,
    this.isUnlocked = false,
    this.isActive = false,
    this.unlockedAt,
  }) : displayName = displayName ?? '[$name]';

  factory TitleModel.fromMap(Map<String, dynamic> map, String id) {
    return TitleModel(
      id: id,
      name: map['name'] ?? '',
      displayName: map['displayName'],
      description: map['description'] ?? '',
      category: TitleCategory.values.byName(map['category'] ?? 'strength'),
      rarity: TitleRarity.values.byName(map['rarity'] ?? 'common'),
      requirement: map['requirement'] ?? '',
      isUnlocked: map['isUnlocked'] ?? false,
      isActive: map['isActive'] ?? false,
      unlockedAt: map['unlockedAt'] != null
          ? DateTime.tryParse(map['unlockedAt'])
          : null,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'name': name, 'displayName': displayName,
      'description': description, 'category': category.name,
      'rarity': rarity.name, 'requirement': requirement,
      'isUnlocked': isUnlocked, 'isActive': isActive,
      'unlockedAt': unlockedAt?.toIso8601String(),
    };
  }
}
