import 'package:flutter/material.dart';
import '../../data/models/cashier_model.dart';
import '../../data/models/cashier_seed_data.dart';

/// Manages all cashier dashboard state:
/// - product catalog & filtering
/// - cart operations
/// - checkout flow
class DashboardController extends ChangeNotifier {
  // ── Catalog state ──────────────────────────────────────────────────────────
  String _selectedCategory = 'All';
  String _searchQuery = '';

  String get selectedCategory => _selectedCategory;
  String get searchQuery => _searchQuery;

  List<ProductModel> get filteredProducts {
    return CashierSeedData.products.where((p) {
      final matchCat = _selectedCategory == 'All' || p.category == _selectedCategory;
      final matchSearch = p.name.toLowerCase().contains(_searchQuery.toLowerCase());
      return matchCat && matchSearch;
    }).toList();
  }

  void selectCategory(String cat) {
    _selectedCategory = cat;
    notifyListeners();
  }

  void updateSearch(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  // ── Cart state ─────────────────────────────────────────────────────────────
  final List<CartItemModel> _cartItems = [];
  List<CartItemModel> get cartItems => List.unmodifiable(_cartItems);

  int get cartCount => _cartItems.fold(0, (sum, i) => sum + i.quantity);

  double get subtotal => _cartItems.fold(0, (sum, i) => sum + i.subtotal);
  double get tax => subtotal * 0.1;
  double get total => subtotal + tax;

  bool isInCart(String productId) =>
      _cartItems.any((i) => i.product.id == productId);

  int quantityOf(String productId) {
    final idx = _cartItems.indexWhere((i) => i.product.id == productId);
    return idx == -1 ? 0 : _cartItems[idx].quantity;
  }

  void addToCart(ProductModel product) {
    final idx = _cartItems.indexWhere((i) => i.product.id == product.id);
    if (idx == -1) {
      _cartItems.add(CartItemModel(product: product));
    } else {
      _cartItems[idx].quantity++;
    }
    notifyListeners();
  }

  void removeFromCart(String productId) {
    final idx = _cartItems.indexWhere((i) => i.product.id == productId);
    if (idx == -1) return;
    if (_cartItems[idx].quantity > 1) {
      _cartItems[idx].quantity--;
    } else {
      _cartItems.removeAt(idx);
    }
    notifyListeners();
  }

  void deleteFromCart(String productId) {
    _cartItems.removeWhere((i) => i.product.id == productId);
    notifyListeners();
  }

  void clearCart() {
    _cartItems.clear();
    notifyListeners();
  }

  // ── Checkout state ─────────────────────────────────────────────────────────
  bool _isProcessing = false;
  bool _showSuccess = false;

  bool get isProcessing => _isProcessing;
  bool get showSuccess => _showSuccess;

  String _paymentMethod = 'Cash';
  String get paymentMethod => _paymentMethod;

  void selectPaymentMethod(String method) {
    _paymentMethod = method;
    notifyListeners();
  }

  Future<void> checkout() async {
    if (_cartItems.isEmpty) return;
    _isProcessing = true;
    notifyListeners();

    // TODO: replace with real payment/print service
    await Future.delayed(const Duration(seconds: 2));

    _isProcessing = false;
    _showSuccess = true;
    notifyListeners();

    await Future.delayed(const Duration(seconds: 2));
    _showSuccess = false;
    clearCart();
  }

  // ── Stats ──────────────────────────────────────────────────────────────────
  List<TransactionModel> get recentTransactions => CashierSeedData.recentTransactions;

  double get todayRevenue => recentTransactions
      .where((t) => t.status == 'paid')
      .fold(0, (sum, t) => sum + t.total);

  int get todayTransactions =>
      recentTransactions.where((t) => t.status == 'paid').length;
}