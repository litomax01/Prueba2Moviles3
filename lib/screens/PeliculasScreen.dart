import 'dart:convert';
import 'package:flutter/material.dart';
import '../navigations/Drawer.dart';
import 'mensaje.dart';

class PeliculasScreen extends StatelessWidget {
  const PeliculasScreen({super.key});

  Future<List<Object?>> leerPeliculas(BuildContext context) {
    return DefaultAssetBundle.of(context).loadString("assets/data/peliculas2.json").then((String jsonString) {
      final Object? decoded = json.decode(jsonString);
      final Map<String, Object?> root = decoded as Map<String, Object?>;
      final List<Object?> peliculas = root["peliculas"] as List<Object?>;
      return peliculas;
    });
  }

  void mostrarDetalle(BuildContext context, Map<String, Object?> peli) {
    final String titulo = peli["titulo"] as String;
    final int anio = peli["anio"] as int;
    final String descripcion = peli["descripcion"] as String;

    final Map<String, Object?> enlaces = peli["enlaces"] as Map<String, Object?>;
    final String url = enlaces["url"] as String;
    final String trailer = enlaces["trailer"] as String;

    final Map<String, Object?> detalles = peli["detalles"] as Map<String, Object?>;
    final String duracion = detalles["duracion"] as String;
    final String director = detalles["director"] as String;

    final String info =
        "Título: $titulo\nAño: $anio\nDuración: $duracion\nDirector: $director\n\nDescripción:\n$descripcion\n\nURL:\n$url\n\nTrailer:\n$trailer";

    mensaje(context, "Detalle", info);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Películas")),
      drawer: const MyDrawer(),
      body: FutureBuilder<List<Object?>>(
        future: leerPeliculas(context),
        builder: (BuildContext context, AsyncSnapshot<List<Object?>> snapshot) {
          if (snapshot.hasData) {
            final List<Object?> data = snapshot.data as List<Object?>;

            return ListView.builder(
              itemCount: data.length,
              itemBuilder: (BuildContext context, int index) {
                final Map<String, Object?> peli = data[index] as Map<String, Object?>;
                final String titulo = peli["titulo"] as String;
                final int anio = peli["anio"] as int;

                final Map<String, Object?> enlaces = peli["enlaces"] as Map<String, Object?>;
                final String img = enlaces["image"] as String;

                return ListTile(
                  title: Text(titulo),
                  subtitle: Text("Año: $anio"),
                  trailing: GestureDetector(
                    onTap: () => mostrarDetalle(context, peli),
                    child: Image.network(img),
                  ),
                  onTap: () => mostrarDetalle(context, peli),
                );
              },
            );
          }

          if (snapshot.hasError) {
            return const Text("Error al leer la API/JSON");
          }

          return const Text("Cargando...");
        },
      ),
    );
  }
}
