import 'package:flutter/material.dart';
import 'package:gastos_app/Components/Screens/Forgot_Password/Forgot_password.dart';
import '../../../Configuration/Constants.dart';
import '../../../Configuration/Size_config.dart';
import '../../../components/default_button.dart';
import '../../../components/custom_suffix_icon.dart';
import '../../Login_Succes/Login_Succes.dart';

class SignForm extends StatefulWidget {
  const SignForm({Key? key}) : super(key: key);

  @override
  _SignFormState createState() => _SignFormState();
}

class _SignFormState extends State<SignForm> {
  final _formKey = GlobalKey<FormState>();
  final List<String> errors = [];
  String email = '';
  String password = '';
  bool firstSubmit = false;
  bool remember = false;

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        children: [
          buildEmailFormField(),
          SizedBox(height: getProportionateScreenHeight(30)),
          buildPasswordFormField(),
          SizedBox(height: getProportionateScreenHeight(30)),
          Row(
            children: [
              Checkbox(
                value: remember,
                activeColor: kPrimaryColor,
                onChanged: (value) => setState(() => remember = value ?? false),
              ),
              const Text("Remember me"),
              const Spacer(),
              TextButton(
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>  Forgot_password(),
                  ),
                ),
                child: const Text("Forgot password"),
              ),
            ],
          ),
          SizedBox(height: getProportionateScreenHeight(30)),
          DefaultButton(
            text: "Continue",
            press: () {
              if (_formKey.currentState?.validate() ?? false) {
                _formKey.currentState?.save();
                Navigator.pushNamed(context, LoginSuccess.routeName);
              }
              setState(() {
                firstSubmit = true;
              });
            },
          ),
        ],
      ),
    );
  }

  TextFormField buildPasswordFormField() {
    return TextFormField(
      onSaved: (newPassword) => password = newPassword ?? '',
      onChanged: (value) {
        password = value;
        if (firstSubmit) _formKey.currentState?.validate();
      },
      validator: (value) {
        final password = value ?? '';
        if (password.isEmpty) {
          return kPassNullError;
        }
        if (password.length <= 7) {
          return kShortPassError;
        }
        return null;
      },
      decoration: InputDecoration(
        labelText: "Password",
        hintText: "Enter your password",
        suffixIcon: CustomSuffixIcon(iconPath: "assets/svg/lock.svg"),
      ),
      obscureText: true,
    );
  }

  TextFormField buildEmailFormField() {
    return TextFormField(
      onSaved: (newEmail) => email = newEmail ?? '',
      onChanged: (value) {
        email = value;
        if (firstSubmit) _formKey.currentState?.validate();
      },
      validator: (value) {
        final email = value ?? '';
        if (email.isEmpty) {
          return kEmailNullError;
        }
        if (!emailValidatorRegExp.hasMatch(email)) {
          return kInvalidEmailError;
        }
        return null;
      },
      decoration: InputDecoration(
        labelText: "Email",
        hintText: "Enter your email",
        suffixIcon: CustomSuffixIcon(iconPath: "assets/svg/mail.svg"),
      ),
      keyboardType: TextInputType.emailAddress,
    );
  }
}