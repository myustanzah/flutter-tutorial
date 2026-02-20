import 'cashier_model.dart';

/// Static seed data for the cashier dashboard demo.
abstract class CashierSeedData {
  static const List<String> categories = [
    'All',
    'Food',
    'Beverage',
    'Snack',
    'Dessert',
  ];

  static const List<ProductModel> products = [
    // Food
    ProductModel(id: 'f01', name: 'Nasi Goreng',  category: 'Food',     price: 25000, emoji: '🍳'),
    ProductModel(id: 'f02', name: 'Mie Ayam',     category: 'Food',     price: 20000, emoji: '🍜'),
    ProductModel(id: 'f03', name: 'Ayam Bakar',   category: 'Food',     price: 32000, emoji: '🍗'),
    ProductModel(id: 'f04', name: 'Soto Ayam',    category: 'Food',     price: 22000, emoji: '🥣'),
    // Beverage
    ProductModel(id: 'b01', name: 'Es Teh',       category: 'Beverage', price: 8000,  emoji: '🍵'),
    ProductModel(id: 'b02', name: 'Kopi Hitam',   category: 'Beverage', price: 12000, emoji: '☕'),
    ProductModel(id: 'b03', name: 'Jus Jeruk',    category: 'Beverage', price: 15000, emoji: '🍊'),
    ProductModel(id: 'b04', name: 'Mineral',      category: 'Beverage', price: 5000,  emoji: '💧'),
    // Snack
    ProductModel(id: 's01', name: 'Kentang Goreng', category: 'Snack', price: 15000, emoji: '🍟'),
    ProductModel(id: 's02', name: 'Tempe Goreng',   category: 'Snack', price: 8000,  emoji: '🟫'),
    ProductModel(id: 's03', name: 'Kerupuk',        category: 'Snack', price: 5000,  emoji: '🪙'),
    // Dessert
    ProductModel(id: 'd01', name: 'Es Krim',      category: 'Dessert', price: 18000, emoji: '🍦'),
    ProductModel(id: 'd02', name: 'Puding',       category: 'Dessert', price: 12000, emoji: '🍮'),
    ProductModel(id: 'd03', name: 'Pisang Goreng',category: 'Dessert', price: 10000, emoji: '🍌'),
  ];

  static final List<TransactionModel> recentTransactions = [
    TransactionModel(id: 'TRX-0041', time: '13:45', total: 78000,  itemCount: 4, status: 'paid'),
    TransactionModel(id: 'TRX-0040', time: '13:22', total: 45000,  itemCount: 2, status: 'paid'),
    TransactionModel(id: 'TRX-0039', time: '12:58', total: 112000, itemCount: 6, status: 'paid'),
    TransactionModel(id: 'TRX-0038', time: '12:31', total: 33000,  itemCount: 3, status: 'void'),
    TransactionModel(id: 'TRX-0037', time: '12:10', total: 55000,  itemCount: 3, status: 'paid'),
  ];
}