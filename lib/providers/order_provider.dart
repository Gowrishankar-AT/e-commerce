import 'package:flutter/foundation.dart';
import 'package:myapp/models/cart_item.dart';
import 'package:myapp/models/order.dart';
import 'dart:math';

class OrderProvider with ChangeNotifier {
  List<Order> _orders = [];
  List<Order> get orders => _orders;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  Future<void> loadOrders() async {
    _isLoading = true;
    notifyListeners();
    // Simulate a network call
    await Future.delayed(const Duration(seconds: 1));
    _orders = []; // Initially no orders
    _isLoading = false;
    notifyListeners();
  }

  Future<void> placeOrder(List<CartItem> cartItems, double total) async {
    _isLoading = true;
    notifyListeners();
    // Simulate a network call
    await Future.delayed(const Duration(milliseconds: 500));
    final newOrder = Order(
      id: Random().nextInt(10000).toString(), // Simple unique ID
      items: cartItems,
      total: total,
      date: DateTime.now(),
      status: 'Pending',
    );
    _orders.insert(0, newOrder);
    _isLoading = false;
    notifyListeners();
  }

  Future<void> updateOrderStatus(String orderId, String status) async {
    _isLoading = true;
    notifyListeners();
    // Simulate a network call
    await Future.delayed(const Duration(milliseconds: 500));
    final orderIndex = _orders.indexWhere((order) => order.id == orderId);
    if (orderIndex != -1) {
      _orders[orderIndex] = _orders[orderIndex].copyWith(status: status);
    }
    _isLoading = false;
    notifyListeners();
  }
}
