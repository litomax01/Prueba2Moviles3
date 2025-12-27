import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'mensaje.dart';

class RegistroScreen extends StatefulWidget {
  const RegistroScreen({super.key});

  @override
  State<RegistroScreen> createState() => _RegistroScreenState();
}

class _RegistroScreenState extends State<RegistroScreen> {
  final TextEditingController correo = TextEditingController();
  final TextEditingController contrasenia = TextEditingController();

  void registrar() {
    final String email = correo.text.trim();
    final String pass = contrasenia.text.trim();

    FirebaseAuth.instance.createUserWithEmailAndPassword(email: email, password: pass).then((UserCredential value) {
      if (!mounted) return;
      mensaje(context, "OK", "Usuario registrado");
      Navigator.pushReplacementNamed(context, "/login");
    }).catchError((Object e) {
      if (!mounted) return;
      mensaje(context, "Error", e.toString());
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Registro")),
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
            onPressed: registrar,
            child: const Text("Registrar"),
          ),
          FilledButton(
            onPressed: () => Navigator.pushReplacementNamed(context, "/login"),
            child: const Text("Volver a Login"),
          ),
        ],
      ),
    );
  }
}
