/// Tipe quest berdasarkan pilar aktivitas
enum QuestType {
  fitness,      // Olahraga (push-up, lari)
  productivity, // Belajar, kerja
  consistency,  // Streak-based
}

/// Frekuensi quest
enum QuestFrequency {
  daily,
  weekly,
  challenge, // Event khusus / one-time
}

/// Status penyelesaian quest
enum QuestStatus {
  available,   // Belum dimulai
  inProgress,  // Sedang dikerjakan
  completed,   // Selesai
  claimed,     // Reward sudah diambil
}

class QuestModel {
  final String id;
  final String title;
  final String description;
  final QuestType type;
  final QuestFrequency frequency;
  final QuestStatus status;
  final int rewardXp;
  final int rewardGold;
  final String? rewardItemId; // Item bonus (opsional)
  final int targetValue;      // Target (misal: 30 push-up, 5 km)
  final int currentValue;     // Progress saat ini
  final String unit;          // Satuan ("rep", "km", "menit")
  final DateTime? deadline;

  const QuestModel({
    required this.id,
    required this.title,
    required this.description,
    required this.type,
    this.frequency = QuestFrequency.daily,
    this.status = QuestStatus.available,
    this.rewardXp = 50,
    this.rewardGold = 10,
    this.rewardItemId,
    required this.targetValue,
    this.currentValue = 0,
    this.unit = 'rep',
    this.deadline,
  });

  /// Progress quest (0.0 - 1.0)
  double get progress =>
      targetValue > 0 ? (currentValue / targetValue).clamp(0.0, 1.0) : 0.0;

  /// Apakah quest sudah selesai
  bool get isCompleted => currentValue >= targetValue;

  /// Stat karakter yang akan naik saat quest selesai
  String get affectedStat {
    switch (type) {
      case QuestType.fitness:
        return 'strength';
      case QuestType.productivity:
        return 'focus';
      case QuestType.consistency:
        return 'endurance';
    }
  }

  factory QuestModel.fromMap(Map<String, dynamic> map, String id) {
    return QuestModel(
      id: id,
      title: map['title'] ?? '',
      description: map['description'] ?? '',
      type: QuestType.values.byName(map['type'] ?? 'fitness'),
      frequency: QuestFrequency.values.byName(map['frequency'] ?? 'daily'),
      status: QuestStatus.values.byName(map['status'] ?? 'available'),
      rewardXp: map['rewardXp'] ?? 50,
      rewardGold: map['rewardGold'] ?? 10,
      rewardItemId: map['rewardItemId'],
      targetValue: map['targetValue'] ?? 1,
      currentValue: map['currentValue'] ?? 0,
      unit: map['unit'] ?? 'rep',
      deadline: map['deadline'] != null
          ? DateTime.tryParse(map['deadline'])
          : null,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'description': description,
      'type': type.name,
      'frequency': frequency.name,
      'status': status.name,
      'rewardXp': rewardXp,
      'rewardGold': rewardGold,
      'rewardItemId': rewardItemId,
      'targetValue': targetValue,
      'currentValue': currentValue,
      'unit': unit,
      'deadline': deadline?.toIso8601String(),
    };
  }

  QuestModel copyWith({
    QuestStatus? status,
    int? currentValue,
  }) {
    return QuestModel(
      id: id,
      title: title,
      description: description,
      type: type,
      frequency: frequency,
      status: status ?? this.status,
      rewardXp: rewardXp,
      rewardGold: rewardGold,
      rewardItemId: rewardItemId,
      targetValue: targetValue,
      currentValue: currentValue ?? this.currentValue,
      unit: unit,
      deadline: deadline,
    );
  }
}
