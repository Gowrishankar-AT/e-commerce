
import 'package:myapp/models/product.dart';

class DummyApi {
  static final List<Product> _products = [
    Product(
      id: 'p1',
      name: 'Leather Jacket',
      description: 'A stylish leather jacket for all occasions.',
      price: 199.99,
      imageUrl: 'https://picsum.photos/id/10/400/400',
      category: 'Clothing',
    ),
    Product(
      id: 'p2',
      name: 'Running Shoes',
      description: 'Comfortable and durable running shoes.',
      price: 89.99,
      imageUrl: 'https://picsum.photos/id/20/400/400',
      category: 'Shoes',
    ),
    Product(
      id: 'p3',
      name: 'Smartwatch',
      description: 'A feature-packed smartwatch with a sleek design.',
      price: 249.99,
      imageUrl: 'https://picsum.photos/id/30/400/400',
      category: 'Electronics',
    ),
    Product(
      id: 'p4',
      name: 'Denim Jeans',
      description: 'Classic denim jeans for a timeless look.',
      price: 79.99,
      imageUrl: 'https://picsum.photos/id/40/400/400',
      category: 'Clothing',
    ),
    Product(
      id: 'p5',
      name: 'Wireless Headphones',
      description: 'High-quality sound with a comfortable fit.',
      price: 129.99,
      imageUrl: 'https://picsum.photos/id/50/400/400',
      category: 'Electronics',
    ),
    Product(
      id: 'p6',
      name: 'Formal Shirt',
      description: 'A crisp formal shirt for a professional look.',
      price: 49.99,
      imageUrl: 'https://picsum.photos/id/60/400/400',
      category: 'Clothing',
    ),
  ];

  Future<List<Product>> fetchProducts() async {
    await Future.delayed(const Duration(seconds: 1));
    return _products;
  }

  Future<Product> fetchProductById(String id) async {
    await Future.delayed(const Duration(seconds: 1));
    return _products.firstWhere((product) => product.id == id);
  }

  Future<List<String>> fetchCategories() async {
    await Future.delayed(const Duration(seconds: 1));
    return _products.map((product) => product.category).toSet().toList();
  }

  Future<List<Product>> fetchProductsByCategory(String category) async {
    await Future.delayed(const Duration(seconds: 1));
    return _products.where((product) => product.category == category).toList();
  }

  Future<List<Product>> searchProducts(String query) async {
    await Future.delayed(const Duration(seconds: 1));
    return _products
        .where((product) =>
            product.name.toLowerCase().contains(query.toLowerCase()))
        .toList();
  }
}
