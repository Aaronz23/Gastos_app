import 'package:flutter/material.dart';
import 'package:gastos_app/Components/Screens/OTP/Components/Body.dart';


class OTP extends StatelessWidget {
  OTP();
  static const routeName = '/OTP';

  @override
  Widget build(BuildContext context) {
    final phone = ModalRoute.of(context)?.settings.arguments as String? ?? '';
    return Scaffold(
      appBar: AppBar(
        title: Text("OTP Verification"),
      ),
      body: Body(phone: phone),
    );
  }
}