import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

class MyDrawer extends StatelessWidget {
  const MyDrawer({super.key});

  void cerrarSesion(BuildContext context) {
    FirebaseAuth.instance.signOut().then((_) {
      Navigator.pushNamedAndRemoveUntil(context, "/welcome", (Route<dynamic> route) => false);
    }).catchError((Object e) {
      Navigator.pushNamedAndRemoveUntil(context, "/welcome", (Route<dynamic> route) => false);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Column(
        children: [
          const DrawerHeader(child: Text("Menú")),
          ListTile(
            title: const Text("Puntuación"),
            onTap: () => Navigator.pushReplacementNamed(context, "/puntuacion"),
          ),
          ListTile(
            title: const Text("Películas"),
            onTap: () => Navigator.pushReplacementNamed(context, "/peliculas"),
          ),
          ListTile(
            title: const Text("Cerrar sesión"),
            onTap: () => cerrarSesion(context),
          ),
        ],
      ),
    );
  }
}
