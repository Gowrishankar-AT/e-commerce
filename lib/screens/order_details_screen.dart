import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:myapp/providers/order_provider.dart';
import 'package:myapp/models/order.dart';

class OrderDetailsScreen extends StatelessWidget {
  final String orderId;
  const OrderDetailsScreen({super.key, required this.orderId});

  @override
  Widget build(BuildContext context) {
    final orderProvider = Provider.of<OrderProvider>(context);
    Order? order;
    try {
      order = orderProvider.orders.firstWhere((o) => o.id == orderId);
    } catch (e) {
      order = null;
    }

    return Scaffold(
      appBar: AppBar(title: Text('Order Details')),
      body: order == null
          ? const Center(child: CircularProgressIndicator())
          : Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Order ID: ${order.id}',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Date: ${order.date}',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Total: \$${order.total.toStringAsFixed(2)}',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Status: ${order.status}',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 16),
                  Text('Items:', style: Theme.of(context).textTheme.titleLarge),
                  Expanded(
                    child: ListView.builder(
                      itemCount: order.items.length,
                      itemBuilder: (context, index) {
                        final item = order!.items[index];
                        return ListTile(
                          leading: Image.network(item.product.imageUrl),
                          title: Text(item.product.name),
                          subtitle: Text('Quantity: ${item.quantity}'),
                          trailing: Text(
                            '\$${item.product.price.toStringAsFixed(2)}',
                          ),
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
