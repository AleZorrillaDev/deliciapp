import 'package:flutter/material.dart';

class AdminHomeScreen extends StatelessWidget {
  const AdminHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Panel Administrador"),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _menuItem(context, "Productos", Icons.cake, "/admin_products"),
          _menuItem(context, "Agregar Producto", Icons.add, "/admin_edit_product"),
          _menuItem(context, "Pedidos", Icons.receipt_long, "/admin_orders"),
        ],
      ),
    );
  }

  Widget _menuItem(BuildContext context, String title, IconData icon, String route) {
    return Card(
      child: ListTile(
        leading: Icon(icon, color: Color(0xFF8A2BE2)),
        title: Text(title),
        onTap: () => Navigator.pushNamed(context, route),
      ),
    );
  }
}
