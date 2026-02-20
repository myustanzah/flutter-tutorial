/// Represents a single product/menu item in the cashier system.
class ProductModel {
  final String id;
  final String name;
  final String category;
  final double price;
  final String emoji;
  final bool isAvailable;

  const ProductModel({
    required this.id,
    required this.name,
    required this.category,
    required this.price,
    required this.emoji,
    this.isAvailable = true,
  });
}

/// Represents a single line item in the cart.
class CartItemModel {
  final ProductModel product;
  int quantity;

  CartItemModel({required this.product, this.quantity = 1});

  double get subtotal => product.price * quantity;
}

/// Represents a completed transaction for the history panel.
class TransactionModel {
  final String id;
  final String time;
  final double total;
  final int itemCount;
  final String status; // 'paid' | 'pending' | 'void'

  const TransactionModel({
    required this.id,
    required this.time,
    required this.total,
    required this.itemCount,
    required this.status,
  });
}