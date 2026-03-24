import 'package:flutter/material.dart';
import '../services/api_service.dart';
import '../models/product_model.dart';

class ProductScreen extends StatelessWidget {
  final int id;

  const ProductScreen({super.key, required this.id});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Product Details")),

      body: FutureBuilder<Product>(
        future: ApiService.getProduct(id),

        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final product = snapshot.data!;

          return Padding(
            padding: const EdgeInsets.all(16),

            child: Column(
              children: [
                Image.network(product.image, height: 200),

                const SizedBox(height: 20),

                Text(
                  product.title,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 10),

                Text(product.description),

                const SizedBox(height: 20),

                Text(
                  "\$${product.price}",
                  style: const TextStyle(fontSize: 18, color: Colors.green),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
