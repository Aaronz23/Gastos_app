import 'package:flutter/material.dart';
//import 'package:gastos_app/Components/Screens/Complete_Profile/Components/Profile_Section.dart';
import 'package:gastos_app/Components/Screens/Main/Menu.dart';
import '../Screens/Login/Login.dart';




Map<String, WidgetBuilder> routes = {
  Login.routeName: (ctx) => Login(),
  Menu.routeName: (ctx) => Menu(),
  
};