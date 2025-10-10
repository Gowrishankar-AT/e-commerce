import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:myapp/models/product.dart';
import 'package:myapp/providers/cart_provider.dart';
import 'package:myapp/providers/product_provider.dart';
import 'package:myapp/providers/wishlist_provider.dart';

class ProductDetailScreen extends StatelessWidget {
  final String productId;

  const ProductDetailScreen({super.key, required this.productId});

  @override
  Widget build(BuildContext context) {
    final product = Provider.of<ProductProvider>(context)
        .products
        .firstWhere((p) => p.id == productId);

    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: Text(product.name),
          bottom: const TabBar(
            tabs: [
              Tab(text: 'Details'),
              Tab(text: 'Specifications'),
              Tab(text: 'Reviews'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            _buildDetailsTab(context, product),
            _buildSpecificationsTab(product),
            _buildReviewsTab(product),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailsTab(BuildContext context, Product product) {
    final wishlistProvider = Provider.of<WishlistProvider>(context);
    final isWishlisted = wishlistProvider.isWishlisted(product);

    return SingleChildScrollView(
      child: Column(
        children: [
          Stack(
            alignment: Alignment.topRight,
            children: [
              Image.network(product.imageUrl),
              IconButton(
                icon: Icon(
                  isWishlisted ? Icons.favorite : Icons.favorite_border,
                  color: Colors.red,
                ),
                onPressed: () {
                  wishlistProvider.toggleWishlist(product);
                },
              ),
            ],
          ),
          const SizedBox(height: 16.0),
          Text(
            product.name,
            style: const TextStyle(fontSize: 24.0, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8.0),
          Text(
            '\${product.price}',
            style: const TextStyle(fontSize: 20.0, color: Colors.grey),
          ),
          const SizedBox(height: 16.0),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Text(
              product.description,
              textAlign: TextAlign.center,
            ),
          ),
          const SizedBox(height: 32.0),
          ElevatedButton(
            onPressed: () {
              Provider.of<CartProvider>(context, listen: false).addToCart(product);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Added to cart'),
                ),
              );
            },
            child: const Text('Add to Cart'),
          ),
          const SizedBox(height: 16.0),
          ElevatedButton(
            onPressed: () {
              context.go('/checkout');
            },
            child: const Text('Place Order'),
          ),
        ],
      ),
    );
  }

  Widget _buildSpecificationsTab(Product product) {
    return ListView(children: [
      for (var entry in product.specifications.entries)
        ListTile(
          title: Text(entry.key),
          subtitle: Text(entry.value),
        ),
    ]);
  }

  Widget _buildReviewsTab(Product product) {
    return ListView.builder(
      itemCount: product.reviews.length,
      itemBuilder: (context, index) {
        final review = product.reviews[index];
        return ListTile(
          leading: CircleAvatar(
            child: Text(review.rating.toString()),
          ),
          title: Text(review.reviewerName),
          subtitle: Text(review.comment),
        );
      },
    );
  }
}
