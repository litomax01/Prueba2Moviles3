import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'mensaje.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController correo = TextEditingController();
  final TextEditingController contrasenia = TextEditingController();

  void login() {
    final String email = correo.text.trim();
    final String pass = contrasenia.text.trim();

    FirebaseAuth.instance.signInWithEmailAndPassword(email: email, password: pass).then((UserCredential value) {
      if (!mounted) return;
      Navigator.pushReplacementNamed(context, "/puntuacion");
    }).catchError((Object e) {
      if (!mounted) return;
      mensaje(context, "Error", e.toString());
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Login")),
      body: Column(
        children: [
          TextField(
            controller: correo,
            decoration: const InputDecoration(labelText: "Correo"),
          ),
          TextField(
            controller: contrasenia,
            obscureText: true,
            decoration: const InputDecoration(labelText: "Contraseña"),
          ),
          FilledButton(
            onPressed: login,
            child: const Text("Ingresar"),
          ),
          FilledButton(
            onPressed: () => Navigator.pushNamed(context, "/registro"),
            child: const Text("Ir a Registro"),
          ),
        ],
      ),
    );
  }
}
