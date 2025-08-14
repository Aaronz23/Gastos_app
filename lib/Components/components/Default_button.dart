import 'package:flutter/material.dart';
import '../Configuration/Constants.dart';
import '../Configuration/Size_config.dart';

class DefaultButton extends StatelessWidget {
  final String text;
  final VoidCallback press;
  final Key? key;
  
  const DefaultButton({
    this.key,
    required this.text,
    required this.press,
  }) : super(key: key);
  

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: press,
      child: Text(
        text,
        style: TextStyle(
          fontSize: getProportionateScreenWidth(18),
        ),
      ),
      style: ButtonStyle(
        backgroundColor: MaterialStateProperty.all(kPrimaryColor),
        shape: MaterialStateProperty.all(
          RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
        ),
        minimumSize: MaterialStateProperty.all(
          Size(
            getProportionateScreenWidth(double.infinity),
            getProportionateScreenHeight(56),
          ),
        ),
      ),
    );
  }
}