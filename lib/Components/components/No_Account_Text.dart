import 'package:flutter/material.dart';
import '../Screens/Sing_Up/RegisterNew_User.dart';
import '../Configuration/Constants.dart';

class NoAccountText extends StatelessWidget {
  final Key? key;

  const NoAccountText({
    this.key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text("Don't have an account? "),
        TextButton(
          child: Text("Sign Up",
            style: TextStyle(color: kPrimaryColor),
          ),
          onPressed: () => Navigator.pushNamed(
            context,
            RegisterNew_User.routeName,
          ),
        ),
      ],
    );
  }
}