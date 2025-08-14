import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class Usuarios extends StatefulWidget {
  const Usuarios({super.key});


  @override
  State<Usuarios> createState() => _UsuariosState();
}

class _UsuariosState extends State<Usuarios> {
  // Función para crear una categoría
  Future<void> crearCategoria(String nombreCategoria) async {
    CollectionReference categorias = FirebaseFirestore.instance.collection('categorias');
    return categorias
        .add({'nombre': nombreCategoria})
        .then((value) => print("Categoría Añadida"))
        .catchError((error) => print("Fallo al añadir categoría: $error"));
  }

  // Función para actualizar una categoría
  Future<void> actualizarCategoria(String idCategoria, String nuevoNombre) {
    return FirebaseFirestore.instance
        .collection('categorias')
        .doc(idCategoria)
        .update({'nombre': nuevoNombre})
        .then((value) => print("Categoría Actualizada"))
        .catchError((error) => print("Fallo al actualizar categoría: $error"));
  }

  // Función para eliminar una categoría
  Future<void> eliminarCategoria(String idCategoria) {
    return FirebaseFirestore.instance
        .collection('categorias')
        .doc(idCategoria)
        .delete()
        .then((value) => print("Categoría Eliminada"))
        .catchError((error) => print("Fallo al eliminar categoría: $error"));
  }
  
  @override
  Widget build(BuildContext context) {
    return Container();
  }
}