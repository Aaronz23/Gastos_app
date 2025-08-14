import 'package:flutter/material.dart';
import 'package:gastos_app/Components/Screens/Forgot_Password/Components/Body.dart';


class Forgot_password extends StatelessWidget {
  static const String routeName = '/forgot-password';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Forgot password"),
      ),
      body: Body(),
    );
  }
}