import 'package:flutter/material.dart';
import 'package:gastos_app/Components/Screens/Main/Menu.dart';
import '../../../components/Default_button.dart';
import '../../../Configuration/Constants.dart';
import '../../../Configuration/Size_config.dart';

class Body extends StatelessWidget {

  @override
  Widget build(BuildContext context) {
   
      return LayoutBuilder(  // Usa LayoutBuilder para obtener constraints seguras
        builder: (context, constraints) {
          return SingleChildScrollView(
            child: ConstrainedBox(
              constraints: BoxConstraints(
                minHeight: constraints.maxHeight,
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(height: SizeConfig.screenHeight * 0.04),
                  Image.asset(
                    'assets/images/success.png',
                    height: SizeConfig.screenHeight * 0.4,
                    fit: BoxFit.contain,
                  ),
                  SizedBox(height: SizeConfig.screenHeight * 0.08),
                  Text(
                    "Login Success",
                    style: headingStyle,
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: SizeConfig.screenHeight * 0.08),
                  SizedBox(
                    width: SizeConfig.screenWidth * .6,
                    child: DefaultButton(text: "Back to home",
                      press: () => Navigator.pushReplacementNamed(context, Menu.routeName), // 👈 Reemplaza la pantalla actual
                      ),
                  ),
                  SizedBox(height: SizeConfig.screenHeight * 0.08),
                ],
              ),
            ),
          );
        },
      );
  }
}