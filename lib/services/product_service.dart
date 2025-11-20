import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/product.dart';

class ProductService {
  final _db = FirebaseFirestore.instance.collection("products");

  Stream<List<Product>> getProducts() {
    return _db.snapshots().map((snap) {
      return snap.docs
          .map((d) => Product.fromMap(d.id, d.data()))
          .toList();
    });
  }

  Future<void> addProduct(Product product) async {
    await _db.add(product.toMap());
  }

  Future<void> updateProduct(Product product) async {
    await _db.doc(product.id).update(product.toMap());
  }

  Future<void> deleteProduct(String id) async {
    await _db.doc(id).delete();
  }
}
