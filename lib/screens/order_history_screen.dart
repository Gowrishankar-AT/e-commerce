
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:myapp/models/order.dart';

class OrderHistoryScreen extends StatelessWidget {
  const OrderHistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Order> orders = [
      Order(
        id: '1',
        items: [],
        total: 50.0,
        status: 'Delivered',
        orderDate: DateTime(2023, 10, 26),
      ),
      Order(
        id: '2',
        items: [],
        total: 75.0,
        status: 'On the way',
        orderDate: DateTime(2023, 10, 28),
      ),
      Order(
        id: '3',
        items: [],
        total: 120.0,
        status: 'Ordered',
        orderDate: DateTime(2023, 10, 30),
      ),
    ];

    return Scaffold(
      body: ListView.builder(
        itemCount: orders.length,
        itemBuilder: (context, index) {
          final order = orders[index];
          return Card(
            margin: const EdgeInsets.all(8.0),
            child: ListTile(
              title: Text('Order #${order.id}'),
              subtitle: Text('Status: ${order.status}\nDate: ${order.orderDate}'),
              trailing: Text('\$${order.total.toStringAsFixed(2)}'),
              onTap: () {
                context.go('/order/${order.id}');
              },
            ),
          );
        },
      ),
    );
  }
}
