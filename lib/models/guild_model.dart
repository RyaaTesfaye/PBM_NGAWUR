class GuildModel {
  final String id;
  final String name;
  final String? emblemImageUrl;
  final String leaderId;
  final List<String> memberIds;
  final int totalXp;
  final int maxMembers;
  final DateTime createdAt;

  const GuildModel({
    required this.id,
    required this.name,
    this.emblemImageUrl,
    required this.leaderId,
    this.memberIds = const [],
    this.totalXp = 0,
    this.maxMembers = 20,
    required this.createdAt,
  });

  int get memberCount => memberIds.length;
  bool get isFull => memberCount >= maxMembers;

  factory GuildModel.fromMap(Map<String, dynamic> map, String id) {
    return GuildModel(
      id: id,
      name: map['name'] ?? '',
      emblemImageUrl: map['emblemImageUrl'],
      leaderId: map['leaderId'] ?? '',
      memberIds: List<String>.from(map['memberIds'] ?? []),
      totalXp: map['totalXp'] ?? 0,
      maxMembers: map['maxMembers'] ?? 20,
      createdAt: DateTime.tryParse(map['createdAt'] ?? '') ?? DateTime.now(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'name': name, 'emblemImageUrl': emblemImageUrl,
      'leaderId': leaderId, 'memberIds': memberIds,
      'totalXp': totalXp, 'maxMembers': maxMembers,
      'createdAt': createdAt.toIso8601String(),
    };
  }
}
