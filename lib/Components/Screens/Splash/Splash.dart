import 'package:flutter/material.dart';

import './Components/Body.dart';
import '../../Configuration/Size_config.dart';


class Splash extends StatelessWidget {
  static const String routeName = "/splash-screen";

  @override
  Widget build(BuildContext context) {
    SizeConfig().init(context);
    return Scaffold(
      body: Body(),
    );
  }
}