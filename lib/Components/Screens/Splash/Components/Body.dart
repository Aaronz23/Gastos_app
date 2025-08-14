import 'package:flutter/material.dart';
import 'package:gastos_app/Components/Screens/Sign_In/Sign_In.dart';
import '../Components/Build_dot.dart';
import '../Components/Splash_content.dart';
import '../../../Configuration/Size_config.dart';
import '../../../components/Default_button.dart';



class Body extends StatefulWidget {
  @override
  _BodyState createState() => _BodyState();
}

class _BodyState extends State<Body> {
  int _currentPage = 0;
  List<Map<String, String>> splashData = [
    {
      "text": "Bienvenido a Gastos, Comenzemos!!!",
      "image": "assets/images/2P.jpg"
    },
    {
      "text": "We help people connect with store \naround the world",
      "image": "assets/images/google.png"
    },
    {
      "text": "We show the easy way to shop. \nJust stay at home with us",
      "image": "assets/images/google.png"
    },
  ];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SizedBox(
        width: double.infinity,
        child: Column(
          children: [
            Expanded(
              flex: 3,
              child: PageView.builder(
                onPageChanged: (pageNumber) =>
                    setState(() => _currentPage = pageNumber),
                itemCount: splashData.length,
                itemBuilder: (ctx, index) => SplashContent(
                  text: splashData[index]['text']!,
                  image: splashData[index]['image']!,
                ),
              ),
            ),
            SizedBox(height: 15),
            Expanded(
              flex: 2,
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(
                        splashData.length,
                        (index) => BuildDot(
                            pageNumber: index, currentPage: _currentPage)),
                  ),
                  Spacer(flex: 4),
                  Padding(
                    padding: EdgeInsets.all(getProportionateScreenWidth(20)),
                    child: DefaultButton(
                      text: "Continue",
                      press: () {
                        Navigator.pushNamed(context, Sign_In.routeName);
                      },
                    ),
                  ),
                  Spacer(flex: 2),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}