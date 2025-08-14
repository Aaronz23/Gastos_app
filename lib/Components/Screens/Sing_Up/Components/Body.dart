import 'package:flutter/material.dart';
import '../../../Configuration/Constants.dart';
import '../../../Configuration/Size_config.dart';
import '../Components/RegisterNewUser_Form.dart';
import '../../../components/social_card.dart';

class Body extends StatelessWidget {
  
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SizedBox(
        width: double.infinity,
        child: Padding(
          padding:
              EdgeInsets.symmetric(horizontal: getProportionateScreenWidth(25)),
          child: SingleChildScrollView(
            child: Column(
              children: [
                SizedBox(height: SizeConfig.screenHeight * 0.02),
                Text(
                  "Register Account",
                  style: headingStyle,
                  textAlign: TextAlign.center,
                ),
                Text(
                  "Complete your details or continue\nwith social media",
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: SizeConfig.screenHeight * 0.06),
                RegisterNewUser_Form(),
                SizedBox(height: SizeConfig.screenHeight * 0.06),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SocialCard(
                      icon: "assets/svg/google.svg",
                      press: () {},
                    ),
                    SocialCard(
                      icon: "assets/svg/facebook.svg",
                      press: () {},
                    ),
                    SocialCard(
                      icon: "assets/svg/github.svg",
                      press: () {},
                    ),
                  ],
                ),
                SizedBox(height: getProportionateScreenHeight(20)),
                Text(
                  "By continuing you confirm that you agree\nwith our terms and conditions",
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}