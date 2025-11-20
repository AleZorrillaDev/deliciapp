import 'package:flutter/material.dart';
import '../../services/auth_service.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _email = TextEditingController();
  final _password = TextEditingController();
  final _confirm = TextEditingController();
  String _role = "client";
  bool _loading = false;

  final _auth = AuthService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Crear cuenta")),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            TextField(
              controller: _email,
              decoration: const InputDecoration(
                labelText: "Correo",
                prefixIcon: Icon(Icons.email),
              ),
            ),

            const SizedBox(height: 20),

            TextField(
              controller: _password,
              obscureText: true,
              decoration: const InputDecoration(
                labelText: "Contraseña",
                prefixIcon: Icon(Icons.lock),
              ),
            ),

            const SizedBox(height: 20),

            TextField(
              controller: _confirm,
              obscureText: true,
              decoration: const InputDecoration(
                labelText: "Confirmar contraseña",
                prefixIcon: Icon(Icons.lock_outline),
              ),
            ),

            const SizedBox(height: 20),

            DropdownButtonFormField(
              decoration: const InputDecoration(
                labelText: "Rol",
                prefixIcon: Icon(Icons.person),
              ),
              value: _role,
              items: const [
                DropdownMenuItem(value: "client", child: Text("Cliente")),
                DropdownMenuItem(value: "admin", child: Text("Administrador")),
              ],
              onChanged: (value) => setState(() => _role = value as String),
            ),

            const SizedBox(height: 30),

            _loading
                ? const CircularProgressIndicator()
                : ElevatedButton(
                    onPressed: _register,
                    style: ElevatedButton.styleFrom(
                      minimumSize: const Size(double.infinity, 50),
                    ),
                    child: const Text("Crear cuenta"),
                  )
          ],
        ),
      ),
    );
  }

  Future<void> _register() async {
    if (_password.text != _confirm.text) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Las contraseñas no coinciden")),
      );
      return;
    }

    setState(() => _loading = true);

    try {
      await _auth.register(_email.text, _password.text, _role);
      Navigator.pop(context);
    } catch (e) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(e.toString())));
    }

    setState(() => _loading = false);
  }
}
