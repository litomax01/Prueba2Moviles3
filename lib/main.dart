import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';

import 'screens/WelcomeScreen.dart';
import 'screens/LoginScreen.dart';
import 'screens/RegistroScreen.dart';
import 'screens/PuntuacionScreen.dart';
import 'screens/PeliculasScreen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: "/",
      routes: {
        "/": (BuildContext context) => const FirebaseInit(),
        "/welcome": (BuildContext context) => const WelcomeScreen(),
        "/login": (BuildContext context) => const LoginScreen(),
        "/registro": (BuildContext context) => const RegistroScreen(),
        "/puntuacion": (BuildContext context) => const PuntuacionScreen(),
        "/peliculas": (BuildContext context) => const PeliculasScreen(),
      },
    );
  }
}

class FirebaseInit extends StatelessWidget {
  const FirebaseInit({super.key});

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<FirebaseApp>(
      future: Firebase.initializeApp(
        options: DefaultFirebaseOptions.currentPlatform,
      ),
      builder: (BuildContext context, AsyncSnapshot<FirebaseApp> snapshot) {
        if (snapshot.hasData) {
          return const WelcomeScreen();
        }

        if (snapshot.hasError) {
          return const Scaffold(
            body: Text("Error inicializando Firebase"),
          );
        }

        return const Scaffold(
          body: Text("Inicializando Firebase..."),
        );
      },
    );
  }
}
