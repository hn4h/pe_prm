class Product {
  final int? id;
  final String name;
  final String image;
  final double unitPrice;
  final int quantity;
  final double discountPercent;

  Product({
    this.id,
    required this.name,
    required this.image,
    required this.unitPrice,
    required this.quantity,
    this.discountPercent = 0,
  });

  double get subtotal => unitPrice * quantity;

  double get discount => subtotal * discountPercent / 100;

  double get total => subtotal - discount;

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'image': image,
      'unitPrice': unitPrice,
      'quantity': quantity,
      'discountPercent': discountPercent,
    };
  }

  factory Product.fromMap(Map<String, dynamic> map) {
    return Product(
      id: map['id'] as int?,
      name: map['name'] as String,
      image: map['image'] as String,
      unitPrice: (map['unitPrice'] as num).toDouble(),
      quantity: map['quantity'] as int,
      discountPercent: (map['discountPercent'] as num).toDouble(),
    );
  }

  Product copyWith({
    int? id,
    String? name,
    String? image,
    double? unitPrice,
    int? quantity,
    double? discountPercent,
  }) {
    return Product(
      id: id ?? this.id,
      name: name ?? this.name,
      image: image ?? this.image,
      unitPrice: unitPrice ?? this.unitPrice,
      quantity: quantity ?? this.quantity,
      discountPercent: discountPercent ?? this.discountPercent,
    );
  }
}
