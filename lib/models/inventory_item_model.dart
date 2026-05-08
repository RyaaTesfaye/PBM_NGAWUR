enum ItemType {
  potion,     // Menyelamatkan streak
  xpBoost,    // Buff XP sementara
  goldBoost,  // Buff gold sementara
  equipment,  // Kustomisasi avatar
}

enum ItemRarity { common, rare, epic, legendary }

class InventoryItemModel {
  final String id;
  final String name;
  final String description;
  final String iconImage;
  final ItemType type;
  final ItemRarity rarity;
  final int quantity;
  final int buyPrice;   // Harga beli (gold)
  final int? duration;  // Durasi buff dalam menit (untuk boost items)

  const InventoryItemModel({
    required this.id,
    required this.name,
    required this.description,
    this.iconImage = '',
    required this.type,
    this.rarity = ItemRarity.common,
    this.quantity = 1,
    this.buyPrice = 100,
    this.duration,
  });

  bool get isConsumable =>
      type == ItemType.potion || type == ItemType.xpBoost || type == ItemType.goldBoost;

  factory InventoryItemModel.fromMap(Map<String, dynamic> map, String id) {
    return InventoryItemModel(
      id: id,
      name: map['name'] ?? '',
      description: map['description'] ?? '',
      iconImage: map['iconImage'] ?? '',
      type: ItemType.values.byName(map['type'] ?? 'potion'),
      rarity: ItemRarity.values.byName(map['rarity'] ?? 'common'),
      quantity: map['quantity'] ?? 1,
      buyPrice: map['buyPrice'] ?? 100,
      duration: map['duration'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'name': name, 'description': description, 'iconImage': iconImage,
      'type': type.name, 'rarity': rarity.name, 'quantity': quantity,
      'buyPrice': buyPrice, 'duration': duration,
    };
  }
}
