class BudgetItem {
  final String id;
  final String budgetId;
  final String productId;
  final double quantity;
  final double totalPrice;
  BudgetItem({required this.id, required this.budgetId, required this.productId, required this.quantity, required this.totalPrice});
  Map<String,dynamic> toMap() => {'id': id, 'budget_id': budgetId, 'product_id': productId, 'quantity': quantity, 'total_price': totalPrice};
  factory BudgetItem.fromMap(Map<String,dynamic> m) => BudgetItem(id: m['id'], budgetId: m['budget_id'], productId: m['product_id'], quantity: (m['quantity'] as num).toDouble(), totalPrice: (m['total_price'] as num).toDouble());
}
