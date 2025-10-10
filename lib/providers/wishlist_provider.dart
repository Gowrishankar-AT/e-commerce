import 'package:flutter/foundation.dart';
import 'package:myapp/models/product.dart';

class WishlistProvider with ChangeNotifier {
  final List<Product> _items = [];
  List<Product> get items => _items;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  Future<void> addToWishlist(Product product) async {
    _isLoading = true;
    notifyListeners();
    // Simulate a network call
    await Future.delayed(const Duration(milliseconds: 500));
    if (!_items.any((item) => item.id == product.id)) {
      _items.add(product);
    }
    _isLoading = false;
    notifyListeners();
  }

  Future<void> removeFromWishlist(String productId) async {
    _isLoading = true;
    notifyListeners();
    // Simulate a network call
    await Future.delayed(const Duration(milliseconds: 500));
    _items.removeWhere((item) => item.id == productId);
    _isLoading = false;
    notifyListeners();
  }
}
