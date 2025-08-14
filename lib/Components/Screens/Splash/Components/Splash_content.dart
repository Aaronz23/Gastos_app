import 'package:flutter/material.dart';
import '../../../Configuration/Constants.dart';
import '../../../Configuration/Size_config.dart';

class SplashContent extends StatelessWidget {
   final String text; 
   final String image;
   final Key? key;
  
  
  const SplashContent({
    this.key,
    required this.text,
    required this.image,
  }) : super(key: key);
 

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Spacer(flex: 2),
        Text("Gastos",
          style: TextStyle(
            fontSize: getProportionateScreenWidth(36),
            color: kPrimaryColor,
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          text, textAlign: TextAlign.center,
        ),
        Spacer(flex: 2),
        Image.asset(
          image,
          width: getProportionateScreenWidth(240),
          height: getProportionateScreenHeight(270),
        ),
      ],
    );
  }
}