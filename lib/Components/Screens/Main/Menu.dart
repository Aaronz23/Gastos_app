import 'package:flutter/material.dart';

class Menu extends StatefulWidget {
  const Menu({super.key});
  static const String routeName = "/Menu";

  @override
  State<Menu> createState() => _MenuState();
}

class _MenuState extends State<Menu> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Hola es el menu"),
      ),
    );
  }
}