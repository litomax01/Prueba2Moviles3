import 'package:flutter/material.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Welcome")),
      body: Column(
        children: [
          const Text("Sistema de puntuación de películas"),
          const Text("Desarrollador: Milton Torres"),
          const Text("GitHub: miltontorres"),

          FilledButton(
            onPressed: () => Navigator.pushNamed(context, "/login"),
            child: const Text("Ir a Login"),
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
