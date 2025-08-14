import 'package:flutter/material.dart';
import '../Complete_Profile/Components/Body.dart';

class Complete_Profile extends StatelessWidget {
  static const routeName = '/Complete_Profile';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Sign Up"),
      ),
      body: Body(),
    );
  }
}