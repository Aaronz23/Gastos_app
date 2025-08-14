import 'package:flutter/material.dart';
import '../../../Configuration/Constants.dart';


class BuildDot extends StatelessWidget {
  final int pageNumber; 
  final int currentPage;
  final Key? key; 

  const BuildDot({
    this.key,
    required this.pageNumber,
    required this.currentPage,
  }) : super(key: key);

  

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: kAnimationDuration,
      margin: EdgeInsets.only(right: 6),
      width: pageNumber == currentPage ? 20 : 6,
      height: 6,
      decoration: BoxDecoration(
        color: pageNumber == currentPage ? kPrimaryColor : Color(0xFFD8D8D8),
        borderRadius: BorderRadius.circular(3),
      ),
    );
  }
}