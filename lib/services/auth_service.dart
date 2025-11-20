import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  /// Registrar usuario con rol
  Future<String?> register({
    required String email,
    required String password,
    required String name,
    required String role, // "admin" o "client"
  }) async {
    try {
      UserCredential cred = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      // Guardar datos en Firestore
      await _db.collection("users").doc(cred.user!.uid).set({
        "name": name,
        "email": email,
        "role": role,
        "createdAt": DateTime.now(),
      });

      return null; // sin error
    } on FirebaseAuthException catch (e) {
      return e.message;
    }
  }

  /// Iniciar sesión
  Future<String?> login(String email, String password) async {
    try {
      await _auth.signInWithEmailAndPassword(email: email, password: password);
      return null;
    } on FirebaseAuthException catch (e) {
      return e.message;
    }
  }

  /// Cerrar sesión
  Future<void> logout() async => await _auth.signOut();

  /// Obtener rol del usuario
  Future<String?> getUserRole() async {
    String uid = _auth.currentUser!.uid;

    DocumentSnapshot snap = await _db.collection("users").doc(uid).get();

    if (!snap.exists) return null;

    return snap["role"];
  }

  /// Stream para mantener sesión
  Stream<User?> authStateChanges() => _auth.authStateChanges();
}
