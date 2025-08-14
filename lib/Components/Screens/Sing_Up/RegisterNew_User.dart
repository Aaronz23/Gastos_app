import 'package:flutter/material.dart';
import './Components/Body.dart';

class RegisterNew_User extends StatelessWidget {
  static const routeName = '/RegisterNew_User';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Sing Up"),
      ),
      body: Body(),
    );
  }
}