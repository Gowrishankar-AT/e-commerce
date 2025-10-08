import 'package:flutter/foundation.dart';
import 'package:myapp/models/product.dart';

class ProductProvider with ChangeNotifier {
  List<Product> _products = [];
  List<Product> get products => _products;

  List<String> _categories = [];
  List<String> get categories => _categories;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  ProductProvider() {
    fetchProducts();
    fetchCategories();
  }

  Future<void> fetchProducts() async {
    _isLoading = true;
    notifyListeners();
    // Simulate a network call
    await Future.delayed(const Duration(seconds: 1));
    _products = _mockProducts;
    _isLoading = false;
    notifyListeners();
  }

  Future<void> fetchCategories() async {
    // Simulate a network call
    await Future.delayed(const Duration(seconds: 1));
    _categories = _mockCategories;
    notifyListeners();
  }

  Future<void> fetchProductsByCategory(String category) async {
    _isLoading = true;
    notifyListeners();
    // Simulate a network call
    await Future.delayed(const Duration(seconds: 1));
    _products = _mockProducts.where((p) => p.category == category).toList();
    _isLoading = false;
    notifyListeners();
  }

  Future<void> searchProducts(String query) async {
    _isLoading = true;
    notifyListeners();
    // Simulate a network call
    await Future.delayed(const Duration(seconds: 1));
    _products = _mockProducts
        .where((p) => p.name.toLowerCase().contains(query.toLowerCase()))
        .toList();
    _isLoading = false;
    notifyListeners();
  }

  final List<String> _mockCategories = [
    'Electronics',
    'Clothing',
    'Books',
    'Home',
  ];

  final List<Product> _mockProducts = [
    Product(
      id: '1',
      name: 'Laptop',
      description: 'A high-performance laptop.',
      price: 1200,
      imageUrl: 'https://picsum.photos/id/1/200/300',
      category: 'Electronics',
    ),
    Product(
      id: '2',
      name: 'T-shirt',
      description: 'A comfortable cotton t-shirt.',
      price: 25,
      imageUrl: 'https://picsum.photos/id/2/200/300',
      category: 'Clothing',
    ),
    Product(
      id: '3',
      name: 'Flutter for Beginners',
      description: 'A book about Flutter.',
      price: 40,
      imageUrl: 'https://picsum.photos/id/3/200/300',
      category: 'Books',
    ),
    Product(
      id: '4',
      name: 'Coffee Maker',
      description: 'A drip coffee maker.',
      price: 60,
      imageUrl: 'https://picsum.photos/id/4/200/300',
      category: 'Home',
    ),
  ];
}
