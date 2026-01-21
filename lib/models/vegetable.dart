class Vegetable {
  int? id;
  final String name;
  final int price;
  int stock;
  String? image;
  final DateTime createdAt;
  DateTime updatedAt;

  Vegetable({
    this.id,
    required this.name,
    required this.price,
    required this.stock,
    this.image,
    DateTime? createdAt,
    DateTime? updatedAt,
  })  : createdAt = createdAt ?? DateTime.now(),
        updatedAt = updatedAt ?? DateTime.now();

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'price': price,
      'stock': stock,
      'image': image,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }

  factory Vegetable.fromMap(Map<String, dynamic> map) {
    return Vegetable(
      id: map['id'],
      name: map['name'],
      price: map['price'],
      stock: map['stock'],
      image: map['image'],
      createdAt: DateTime.parse(map['created_at']),
      updatedAt: DateTime.parse(map['updated_at']),
    );
  }

  Vegetable copyWith({
    int? id,
    String? name,
    int? price,
    int? stock,
    String? image,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Vegetable(
      id: id ?? this.id,
      name: name ?? this.name,
      price: price ?? this.price,
      stock: stock ?? this.stock,
      image: image ?? this.image,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}