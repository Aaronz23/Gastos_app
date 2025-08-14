import 'package:flutter/material.dart';
import 'package:gastos_app/Components/Screens/Sign_In/Components/Body.dart';





class Sign_In extends StatelessWidget {
  static const String routeName = '/Sign_In';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Sign in"),
      ),
      body: Body(),
    );
  }
}