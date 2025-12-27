import 'package:flutter/material.dart';

void mensaje(BuildContext context, String titulo, String respuesta) {
  showDialog(
    context: context,
    builder: (BuildContext context) {
      return AlertDialog(
        title: Text(titulo),
        content: Text(respuesta),
        actions: [
          ElevatedButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Aceptar"),
          ),
        ],
      );
    },
  );
}
