import 'package:flutter/foundation.dart';
import 'package:myapp/models/cart_item.dart';
import 'package:myapp/models/product.dart';

class CartProvider with ChangeNotifier {
  final List<CartItem> _items = [];
  List<CartItem> get items => _items;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  double get total => _items.fold(
      0.0, (total, current) => total + current.product.price * current.quantity);

  Future<void> addToCart(Product product) async {
    _isLoading = true;
    notifyListeners();
    // Simulate a network call
    await Future.delayed(const Duration(milliseconds: 500));
    final existingItemIndex = _items.indexWhere((item) => item.product.id == product.id);

    if (existingItemIndex != -1) {
      _items[existingItemIndex].quantity++;
    } else {
      _items.add(CartItem(product: product, quantity: 1));
    }
    _isLoading = false;
    notifyListeners();
  }

  Future<void> removeFromCart(String productId) async {
    _isLoading = true;
    notifyListeners();
    // Simulate a network call
    await Future.delayed(const Duration(milliseconds: 500));
    _items.removeWhere((item) => item.product.id == productId);
    _isLoading = false;
    notifyListeners();
  }

  Future<void> clearCart() async {
    _isLoading = true;
    notifyListeners();
    // Simulate a network call
    await Future.delayed(const Duration(milliseconds: 500));
    _items.clear();
    _isLoading = false;
    notifyListeners();
  }
}
