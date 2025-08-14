import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../Configuration/Size_config.dart';


class CustomSuffixIcon extends StatelessWidget {
  final Key? key;
  
  const CustomSuffixIcon({
    this.key,
    required this.iconPath,
  }) : super(key: key);

  final String iconPath;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(
        0,
        getProportionateScreenWidth(20),
        getProportionateScreenWidth(20),
        getProportionateScreenWidth(20),
      ),
      child: SvgPicture.asset(
        iconPath,
        height: getProportionateScreenHeight(18),
      ),
    );
  }
}