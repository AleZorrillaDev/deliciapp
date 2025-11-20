import 'package:flutter/material.dart';
import '../../services/product_service.dart';
import '../../models/product.dart';

class AdminProductsScreen extends StatelessWidget {
  const AdminProductsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Productos")),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.pushNamed(context, "/admin_edit_product"),
        child: const Icon(Icons.add),
      ),
      body: StreamBuilder<List<Product>>(
        stream: ProductService().getProducts(),
        builder: (_, snap) {
          if (!snap.hasData) return const Center(child: CircularProgressIndicator());

          final products = snap.data!;

          if (products.isEmpty) {
            return const Center(child: Text("No hay productos registrados"));
          }

          return ListView.builder(
            itemCount: products.length,
            itemBuilder: (_, i) {
              final p = products[i];

              return Card(
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundImage: NetworkImage(p.imageUrl),
                  ),
                  title: Text(p.name),
                  subtitle: Text("S/. ${p.price}"),
                  trailing: IconButton(
                    icon: const Icon(Icons.edit),
                    onPressed: () => Navigator.pushNamed(
                      context,
                      "/admin_edit_product",
                      arguments: p,
                    ),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
