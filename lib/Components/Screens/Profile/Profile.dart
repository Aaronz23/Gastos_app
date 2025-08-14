import 'package:flutter/material.dart';
import '../../Configuration/Size_config.dart';
import 'Components/Body.dart';
import '../../components/Custom_Button_Navigator.dart';

class Profile extends StatelessWidget {
  static const routeName = "/Profile";

  @override
  Widget build(BuildContext context) {
    SizeConfig().init(context);

    return Scaffold(
      appBar: AppBar(
        title: Text("Profile"),
      ),
      body: Body(),
      bottomNavigationBar:
          CustomBottomNavigationBar(selectedMenu: Menu.profile),
    );
  }
}