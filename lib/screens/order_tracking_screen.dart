import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:myapp/providers/order_provider.dart';

class OrderTrackingScreen extends StatelessWidget {
  final String orderId;

  const OrderTrackingScreen({super.key, required this.orderId});

  @override
  Widget build(BuildContext context) {
    final orders = Provider.of<OrderProvider>(context).orders;
    final index = orders.indexWhere((o) => o.id == orderId);

    if (index == -1) {
      // No matching order — show a simple fallback UI instead of crashing
      return Scaffold(
        appBar: AppBar(title: const Text('Order not found')),
        body: const Center(child: Text('Order not found.')),
      );
    }

    final order = orders[index];

    return Scaffold(
      appBar: AppBar(
        title: Text('Order #${order.id.substring(0, 8)}'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Order Status: ${order.status}',
              style: const TextStyle(fontSize: 20.0, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16.0),
            Text('Total: \${order.total.toStringAsFixed(2)}'),
            const SizedBox(height: 16.0),
            const Text(
              'Items:',
              style: TextStyle(fontSize: 18.0, fontWeight: FontWeight.bold),
            ),
            Expanded(
              child: ListView.builder(
                itemCount: order.items.length,
                itemBuilder: (context, index) {
                  final item = order.items[index];
                  return ListTile(
                    leading: Image.network(item.product.imageUrl),
                    title: Text(item.product.name),
                    subtitle: Text('Qty: ${item.quantity}'),
                    trailing: Text('\${item.product.price}'),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
