import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../Configuration/Constants.dart';
import '../../../Configuration/Size_config.dart';


class ProfileSectionButton extends StatelessWidget {
  final String text;
  final String icon;
  final GestureTapCallback press;
  
  const ProfileSectionButton({
    Key? key,
    required this.text,
    required this.icon,
    required this.press,
  }) : super(key: key);


  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: getProportionateScreenWidth(20),
      ),
      child: TextButton(
        style: ButtonStyle(
          backgroundColor: MaterialStateProperty.all(Color(0xFFF2F6F5)),
          padding: MaterialStateProperty.all(EdgeInsets.all(20)),
          shape: MaterialStateProperty.all(
            RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
          ),
        ),
        onPressed: press,
        child: Row(
          children: [
            SizedBox(
              height: getProportionateScreenHeight(24),
              child: SvgPicture.asset(
                icon,
                width: 20,
                color: kPrimaryColor,
              ),
            ),
            SizedBox(
              width: getProportionateScreenWidth(20)
            ),
            Text(
              text,
              style: TextStyle(color: Colors.black54),
            ),
            Spacer(),
            Icon(
              Icons.arrow_forward_ios_rounded,
              size: 18,
              color: Colors.black45,
            ),
          ],
        ),
      ),
    );
  }
}