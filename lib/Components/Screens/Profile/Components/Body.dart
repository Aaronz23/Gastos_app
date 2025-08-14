import 'package:flutter/material.dart';
import 'package:gastos_app/Components/Screens/Profile/Components/Profile_picture.dart';
import '../../../Configuration/Size_config.dart';
import '../../Profile/Components/Profile_Section_Bar.dart';


class Body extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: Column(
        children: [
          SizedBox(height: getProportionateScreenHeight(40)),
          ProfilePicture(),
          SizedBox(height: getProportionateScreenHeight(60)),
          ProfileSectionButton(
            text: "My Account",
            icon: "assets/icons/User Icon.svg",
            press: () {},
          ),
          SizedBox(height: getProportionateScreenHeight(20)),
          ProfileSectionButton(
            text: "Notifications",
            icon: "assets/icons/Bell.svg",
            press: () {},
          ),
          SizedBox(height: getProportionateScreenHeight(20)),
          ProfileSectionButton(
            text: "Settings",
            icon: "assets/icons/Settings.svg",
            press: () {},
          ),
          SizedBox(height: getProportionateScreenHeight(20)),
          ProfileSectionButton(
            text: "Help Center",
            icon: "assets/icons/Question mark.svg",
            press: () {},
          ),
          SizedBox(height: getProportionateScreenHeight(20)),
          ProfileSectionButton(
            text: "Log Out",
            icon: "assets/icons/Log out.svg",
            press: () {},
          ),
        ],
      ),
    );
  }
}