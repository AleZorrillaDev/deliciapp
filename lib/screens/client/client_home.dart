import 'package:flutter/material.dart';

class ClientHomeScreen extends StatelessWidget {
  const ClientHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Delicia - Pasteles")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () => Navigator.pushNamed(context, "/client_products"),
              child: const Text("Ver Productos"),
            ),
            ElevatedButton(
              onPressed: () => Navigator.pushNamed(context, "/cart"),
              child: const Text("Carrito"),
            ),
          ],
        ),
      ),
    );
  }
}
