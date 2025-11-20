import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class LoadingScreen extends StatefulWidget {
  const LoadingScreen({super.key});

  @override
  State<LoadingScreen> createState() => _LoadingScreenState();
}

class _LoadingScreenState extends State<LoadingScreen> {
  @override
  void initState() {
    super.initState();
    checkUser();
  }

  Future<void> checkUser() async {
    FirebaseAuth auth = FirebaseAuth.instance;
    FirebaseFirestore db = FirebaseFirestore.instance;

    auth.authStateChanges().listen((user) async {
      if (user == null) {
        Navigator.pushReplacementNamed(context, "/login");
      } else {
        DocumentSnapshot snap =
            await db.collection("users").doc(user.uid).get();

        String role = snap["role"];

        if (role == "admin") {
          Navigator.pushReplacementNamed(context, "/admin_home");
        } else {
          Navigator.pushReplacementNamed(context, "/client_home");
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(child: CircularProgressIndicator()),
    );
  }
}
