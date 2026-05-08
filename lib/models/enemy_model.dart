enum EnemyType { normal, elite, boss }

class EnemyModel {
  final String id;
  final String name;
  final String spriteImage;
  final EnemyType type;
  final int maxHp;
  final int currentHp;
  final int attack;
  final int defense;
  final int speed;
  final int xpReward;
  final int goldReward;
  final String? dropItemId;

  const EnemyModel({
    required this.id,
    required this.name,
    this.spriteImage = '',
    this.type = EnemyType.normal,
    required this.maxHp,
    int? currentHp,
    required this.attack,
    this.defense = 5,
    this.speed = 5,
    this.xpReward = 30,
    this.goldReward = 10,
    this.dropItemId,
  }) : currentHp = currentHp ?? maxHp;

  bool get isAlive => currentHp > 0;
  double get hpPercent => maxHp > 0 ? (currentHp / maxHp).clamp(0.0, 1.0) : 0.0;

  int calculateDamageTaken(int incomingDamage) {
    final reduced = incomingDamage - (defense * 0.5).round();
    return reduced < 1 ? 1 : reduced;
  }

  factory EnemyModel.fromMap(Map<String, dynamic> map, String id) {
    return EnemyModel(
      id: id,
      name: map['name'] ?? 'Unknown',
      spriteImage: map['spriteImage'] ?? '',
      type: EnemyType.values.byName(map['type'] ?? 'normal'),
      maxHp: map['maxHp'] ?? 50,
      currentHp: map['currentHp'],
      attack: map['attack'] ?? 10,
      defense: map['defense'] ?? 5,
      speed: map['speed'] ?? 5,
      xpReward: map['xpReward'] ?? 30,
      goldReward: map['goldReward'] ?? 10,
      dropItemId: map['dropItemId'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'name': name, 'spriteImage': spriteImage, 'type': type.name,
      'maxHp': maxHp, 'currentHp': currentHp, 'attack': attack,
      'defense': defense, 'speed': speed, 'xpReward': xpReward,
      'goldReward': goldReward, 'dropItemId': dropItemId,
    };
  }

  EnemyModel takeDamage(int damage) {
    final actualDamage = calculateDamageTaken(damage);
    return EnemyModel(
      id: id, name: name, spriteImage: spriteImage, type: type,
      maxHp: maxHp, currentHp: (currentHp - actualDamage).clamp(0, maxHp),
      attack: attack, defense: defense, speed: speed,
      xpReward: xpReward, goldReward: goldReward, dropItemId: dropItemId,
    );
  }
}
