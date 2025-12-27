import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:firebase_database/firebase_database.dart';

import '../navigations/Drawer.dart';
import 'mensaje.dart';

class PuntuacionScreen extends StatefulWidget {
  const PuntuacionScreen({super.key});

  @override
  State<PuntuacionScreen> createState() => _PuntuacionScreenState();
}

class _PuntuacionScreenState extends State<PuntuacionScreen> {
  final TextEditingController idCtrl = TextEditingController();
  final TextEditingController nombreCtrl = TextEditingController();
  final TextEditingController puntuacionCtrl = TextEditingController();

  // Lee peliculas2.json 
  Future<List<Object?>> leerPeliculas(BuildContext context) {
    return DefaultAssetBundle.of(context)
        .loadString("assets/data/peliculas2.json")
        .then((String jsonString) {
      final Object? decoded = json.decode(jsonString);
      final Map<String, Object?> root = decoded as Map<String, Object?>;
      final List<Object?> peliculas = root["peliculas"] as List<Object?>;
      return peliculas;
    });
  }

  // Al seleccionar la pelicula se llena el id y nomre de forma automatica jeje
  void seleccionarPelicula(int index, Map<String, Object?> peli) {
    final String titulo = peli["titulo"] as String;

    // USAMOS EL INDEZ CMO ID
    idCtrl.text = (index + 1).toString();
    nombreCtrl.text = titulo;
  }

  void guardar() {
    final String id = idCtrl.text.trim();
    final String nombre = nombreCtrl.text.trim();
    final String puntuacion = puntuacionCtrl.text.trim();

    if (id.isEmpty || nombre.isEmpty || puntuacion.isEmpty) {
      mensaje(context, "Error", "Seleccione una película y complete la puntuación.");
      return;
    }

    final DatabaseReference ref =
        FirebaseDatabase.instance.ref().child("puntuaciones").child(id);

    final Map<String, Object?> data = <String, Object?>{
      "id": id,
      "nombre": nombre,
      "puntuacion": puntuacion,
    };

    ref.set(data).then((_) {
      mensaje(context, "OK", "Puntuación guardada");
      puntuacionCtrl.clear();
    }).catchError((Object e) {
      mensaje(context, "Error", e.toString());
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Puntuación")),
      drawer: const MyDrawer(),
      body: Column(
        children: [
          const Text("Película seleccionada:"),
          TextField(
            controller: idCtrl,
            decoration: const InputDecoration(labelText: "ID"),
            readOnly: true,
          ),
          TextField(
            controller: nombreCtrl,
            decoration: const InputDecoration(labelText: "Nombre"),
            readOnly: true,
          ),

          const Text("Ingrese puntuación:"),
          TextField(
            controller: puntuacionCtrl,
            decoration: const InputDecoration(labelText: "Puntuación"),
          ),

          FilledButton(
            onPressed: guardar,
            child: const Text("Guardar"),
          ),

          const Text("Lista de películas:"),

          // CARGA DE LAS PELICLAS
          Expanded(
            child: FutureBuilder<List<Object?>>(
              future: leerPeliculas(context),
              builder: (BuildContext context, AsyncSnapshot<List<Object?>> snapshot) {
                if (snapshot.hasData) {
                  final List<Object?> data = snapshot.data as List<Object?>;

                  return ListView.builder(
                    itemCount: data.length,
                    itemBuilder: (BuildContext context, int index) {
                      final Map<String, Object?> peli =
                          data[index] as Map<String, Object?>;

                      final String titulo = peli["titulo"] as String;
                      final int anio = peli["anio"] as int;

                      return ListTile(
                        title: Text(titulo),
                        subtitle: Text("Año: $anio"),
                        onTap: () => seleccionarPelicula(index, peli),
                      );
                    },
                  );
                }

                return const Text("Cargando...");
              },
            ),
          ),
        ],
      ),
    );
  }
}
