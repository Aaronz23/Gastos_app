import 'package:flutter/material.dart';
import 'package:gastos_app/Components/Screens/Login_Succes/Components/Body.dart';


class LoginSuccess extends StatelessWidget {
  static const routeName = "/LoginSuccess";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        leading: SizedBox(),
        title: Text("Login Success"),
      ),
      body: Body(),
    );
  }
}