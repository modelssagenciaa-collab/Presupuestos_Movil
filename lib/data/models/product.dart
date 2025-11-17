class Product {
  final String id;
  final String manualId;
  final String name;
  final double unitPrice;
  final String unitType;
  Product({required this.id, required this.manualId, required this.name, required this.unitPrice, required this.unitType});
  Map<String,dynamic> toMap() => {'id': id, 'manual_id': manualId, 'name': name, 'unit_price': unitPrice, 'unit_type': unitType};
  factory Product.fromMap(Map<String,dynamic> m) => Product(
    id: m['id'], manualId: m['manual_id'], name: m['name'], unitPrice: (m['unit_price'] as num).toDouble(), unitType: m['unit_type']);
}
