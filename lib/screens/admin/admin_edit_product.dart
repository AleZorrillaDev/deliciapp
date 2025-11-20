import 'package:flutter/material.dart';
import '../../models/product.dart';
import '../../services/product_service.dart';

class AdminEditProductScreen extends StatefulWidget {
  const AdminEditProductScreen({super.key});

  @override
  State<AdminEditProductScreen> createState() => _AdminEditProductScreenState();
}

class _AdminEditProductScreenState extends State<AdminEditProductScreen> {
  final _name = TextEditingController();
  final _desc = TextEditingController();
  final _price = TextEditingController();
  final _image = TextEditingController();

  final _service = ProductService();
  bool _loading = false;

  Product? _editing;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _editing = ModalRoute.of(context)!.settings.arguments as Product?;

    if (_editing != null) {
      _name.text = _editing!.name;
      _desc.text = _editing!.description;
      _price.text = _editing!.price.toString();
      _image.text = _editing!.imageUrl;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_editing == null ? "Agregar Producto" : "Editar Producto"),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            TextField(
              controller: _name,
              decoration: const InputDecoration(labelText: "Nombre"),
            ),
            const SizedBox(height: 20),

            TextField(
              controller: _desc,
              decoration: const InputDecoration(labelText: "Descripción"),
            ),
            const SizedBox(height: 20),

            TextField(
              controller: _price,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: "Precio"),
            ),
            const SizedBox(height: 20),

            TextField(
              controller: _image,
              decoration: const InputDecoration(labelText: "URL Imagen"),
            ),
            const SizedBox(height: 30),

            _loading
                ? const CircularProgressIndicator()
                : ElevatedButton(
                    onPressed: _save,
                    style: ElevatedButton.styleFrom(
                      minimumSize: const Size(double.infinity, 50),
                    ),
                    child: const Text("Guardar"),
                  )
          ],
        ),
      ),
    );
  }

  Future<void> _save() async {
    setState(() => _loading = true);

    try {
      if (_editing == null) {
        await _service.addProduct(
          Product(
            id: "",
            name: _name.text,
            description: _desc.text,
            price: double.parse(_price.text),
            imageUrl: _image.text,
            available: true,
          ),
        );
      } else {
        await _service.updateProduct(
          Product(
            id: _editing!.id,
            name: _name.text,
            description: _desc.text,
            price: double.parse(_price.text),
            imageUrl: _image.text,
            available: true,
          ),
        );
      }

      Navigator.pop(context);
    } catch (e) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(e.toString())));
    }

    setState(() => _loading = false);
  }
}
