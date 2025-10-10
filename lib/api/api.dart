import 'package:myapp/models/product.dart';
import 'package:myapp/models/review.dart';

class DummyApi {
  static final List<Product> _products = [
    Product(
        id: 'p1',
        name: 'Leather Jacket',
        description: 'A stylish leather jacket for all occasions.',
        price: 199.99,
        imageUrl: 'https://picsum.photos/id/10/400/400',
        category: 'Clothing',
        rating: 4.5,
        reviews: [
          Review(
              reviewerName: 'John Doe',
              rating: 5,
              comment: 'Excellent jacket! Highly recommended.'),
          Review(
              reviewerName: 'Jane Smith',
              rating: 4,
              comment: 'Great value for the price.'),
        ],
        specifications: {
          'Material': '100% Leather',
          'Fit': 'Regular',
          'Sleeve': 'Long Sleeve',
        }),
    Product(
        id: 'p2',
        name: 'Running Shoes',
        description: 'Comfortable and durable running shoes.',
        price: 89.99,
        imageUrl: 'https://picsum.photos/id/20/400/400',
        category: 'Shoes',
        rating: 4.2,
        reviews: [
          Review(
              reviewerName: 'Alice',
              rating: 5,
              comment: 'So comfortable!'),
          Review(
              reviewerName: 'Bob', rating: 3, comment: 'A bit smaller than expected.'),
        ],
        specifications: {
          'Material': 'Synthetic',
          'Fit': 'Regular',
          'Sleeve': 'N/A',
        }),
    Product(
        id: 'p3',
        name: 'Smartwatch',
        description: 'A feature-packed smartwatch with a sleek design.',
        price: 249.99,
        imageUrl: 'https://picsum.photos/id/30/400/400',
        category: 'Electronics',
        rating: 4.8,
        reviews: [
          Review(
              reviewerName: 'Charlie',
              rating: 5,
              comment: 'The best smartwatch!'),
          Review(
              reviewerName: 'David',
              rating: 4,
              comment: 'Very helpful and easy to understand.'),
        ],
        specifications: {
          'Display': 'AMOLED',
          'Compatibility': 'iOS, Android',
          'GPS': 'Yes',
        }),
    Product(
        id: 'p4',
        name: 'Denim Jeans',
        description: 'Classic denim jeans for a timeless look.',
        price: 79.99,
        imageUrl: 'https://picsum.photos/id/40/400/400',
        category: 'Clothing',
        rating: 4.0,
        reviews: [
          Review(
              reviewerName: 'Eve',
              rating: 4,
              comment: 'Makes great jeans, but a bit slow.'),
          Review(
              reviewerName: 'Frank', rating: 4, comment: 'Good value for the money.'),
        ],
        specifications: {
          'Material': '100% Cotton',
          'Fit': 'Regular',
          'Sleeve': 'N/A',
        }),
    Product(
        id: 'p5',
        name: 'Wireless Headphones',
        description: 'High-quality sound with a comfortable fit.',
        price: 129.99,
        imageUrl: 'https://picsum.photos/id/50/400/400',
        category: 'Electronics',
        rating: 4.6,
        reviews: [
          Review(
              reviewerName: 'Grace',
              rating: 5,
              comment: 'Amazing sound quality!'),
          Review(
              reviewerName: 'Heidi',
              rating: 4,
              comment: 'Comfortable to wear for long hours.'),
        ],
        specifications: {
          'Connectivity': 'Bluetooth 5.0',
          'Battery Life': '20 hours',
          'Noise Cancellation': 'Active',
        }),
    Product(
        id: 'p6',
        name: 'Formal Shirt',
        description: 'A crisp formal shirt for a professional look.',
        price: 49.99,
        imageUrl: 'https://picsum.photos/id/60/400/400',
        category: 'Clothing',
        rating: 4.3,
        reviews: [
          Review(
              reviewerName: 'Ivan',
              rating: 5,
              comment: 'Perfect for office wear.'),
          Review(
              reviewerName: 'Judy',
              rating: 3,
              comment: 'Wrinkles easily.'),
        ],
        specifications: {
          'Material': '100% Cotton',
          'Fit': 'Slim Fit',
          'Sleeve': 'Long Sleeve',
        }),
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
