import 'package:flutter/foundation.dart';
import 'package:myapp/models/product.dart';
import 'package:myapp/models/review.dart';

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
    await Future.delayed(const Duration(seconds: 1));
    _products = _mockProducts;
    _isLoading = false;
    notifyListeners();
  }

  Future<void> fetchCategories() async {
    await Future.delayed(const Duration(seconds: 1));
    _categories = _mockCategories;
    notifyListeners();
  }

  Future<void> fetchProductsByCategory(String category) async {
    _isLoading = true;
    notifyListeners();
    await Future.delayed(const Duration(seconds: 1));
    _products = _mockProducts.where((p) => p.category == category).toList();
    _isLoading = false;
    notifyListeners();
  }

  Future<void> searchProducts(String query) async {
    _isLoading = true;
    notifyListeners();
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
      description:
          'A high-performance laptop with a sleek design and powerful features. Perfect for both work and play, this laptop offers a stunning display, a comfortable keyboard, and a long-lasting battery.',
      price: 1200,
      imageUrl: 'https://picsum.photos/id/1/400/300',
      category: 'Electronics',
      rating: 4.5,
      reviews: [
        Review(
          reviewerName: 'John Doe',
          rating: 5,
          comment: 'Excellent laptop! Highly recommended.',
        ),
        Review(
          reviewerName: 'Jane Smith',
          rating: 4,
          comment: 'Great value for the price.',
        ),
      ],
      specifications: {
        'Processor': 'Intel Core i7',
        'RAM': '16GB',
        'Storage': '512GB SSD',
        'Display': '15.6" Full HD',
      },
    ),
    Product(
      id: '2',
      name: 'T-shirt',
      description:
          'A comfortable and stylish t-shirt made from 100% premium cotton. This t-shirt is perfect for everyday wear and is available in a variety of colors.',
      price: 25,
      imageUrl: 'https://airtex.in/cdn/shop/files/Men-stylish-T-Shirt-Navy-blue-White-Turquoise-Blue-with-Red-stripe-Airtex-64887927-_1.jpg?v=1750049598',
      category: 'Clothing',
      rating: 4.2,
      reviews: [
        Review(
          reviewerName: 'Alice',
          rating: 5,
          comment: 'So soft and comfortable!',
        ),
        Review(
          reviewerName: 'Bob',
          rating: 3,
          comment: 'A bit smaller than expected.',
        ),
      ],
      specifications: {
        'Material': '100% Cotton',
        'Fit': 'Regular',
        'Sleeve': 'Short Sleeve',
      },
    ),
    Product(
      id: '3',
      name: 'Jungle Book',
      description:
          'A comprehensive guide to exploring The Jungle Book, Rudyard Kipling’s timeless tale set in the heart of the Indian jungle. This book is perfect for beginners who want to dive into a rich world of adventure, friendship, and survival, following the journey of Mowgli as he learns the laws of the wild among wolves, bears, and panthers.',
      price: 40,
      imageUrl: 'https://c8.alamy.com/comp/T2XCK6/sher-khan-mowgli-baloo-hathi-the-jungle-book-1967-T2XCK6.jpg',
      category: 'Books',
      rating: 4.8,
      reviews: [
        Review(
          reviewerName: 'Charlie',
          rating: 5,
          comment: 'The best book for Kids!',
        ),
        Review(
          reviewerName: 'David',
          rating: 4,
          comment: 'Very helpful and easy to understand.',
        ),
      ],
      specifications: {
        'Author': 'John Smith',
        'Pages': '300',
        'Language': 'English',
      },
    ),
    Product(
      id: '4',
      name: 'Coffee Maker',
      description:
          'A modern and easy-to-use coffee maker that brews delicious coffee every time. This coffee maker features a programmable timer, a large carafe, and a keep-warm function.',
      price: 60,
      imageUrl: 'https://www.thespruceeats.com/thmb/TcQPLvVoHOm3Joqav9mojms7ckg=/1500x0/filters:no_upscale():max_bytes(150000):strip_icc()/SES-Cuisnart_BurrGrind_DGB850WS_5-0157-Russell-Kilgore.jpg-f7801dd35ee542daab7a94539194b0b4.jpg',
      category: 'Home',
      rating: 4.0,
      reviews: [
        Review(
          reviewerName: 'Eve',
          rating: 4,
          comment: 'Makes great coffee, but a bit slow.',
        ),
        Review(
          reviewerName: 'Frank',
          rating: 4,
          comment: 'Good value for the money.',
        ),
      ],
      specifications: {
        'Capacity': '12 cups',
        'Color': 'Black',
        'Power': '900W',
      },
    ),
  ];
}
