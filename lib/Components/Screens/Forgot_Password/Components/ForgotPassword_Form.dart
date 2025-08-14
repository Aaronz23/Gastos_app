import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../../../Configuration/Constants.dart';
import '../../../Configuration/Size_config.dart';
import '../../../components/Default_button.dart';
import '../../../components/no_account_text.dart';
import '../../../components/Custom_Suffix_Icon.dart';
import '../../Login_Succes/Login_Succes.dart';

class ForgotPasswordForm extends StatefulWidget {
  const ForgotPasswordForm({Key? key}) : super(key: key);
  
  @override
  _ForgotPasswordFormState createState() => _ForgotPasswordFormState();
}

class _ForgotPasswordFormState extends State<ForgotPasswordForm> {
  final _formKey = GlobalKey<FormState>();
  final FirebaseAuth _auth = FirebaseAuth.instance;
  List<String> errors = [];
  String email = '';
  bool firstSubmit = false;

  Future<void> _sendPasswordResetEmail() async {
    if (_formKey.currentState?.validate() ?? false) {
      _formKey.currentState?.save();
      setState(() {
        firstSubmit = true;
      });
      try {
        await _auth.sendPasswordResetEmail(email: email.trim());
        Future.delayed(const Duration(seconds: 1), () {
          Navigator.pushNamed(context, LoginSuccess.routeName);
        });
      } on FirebaseAuthException catch (e) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(e.message ?? 'Error al enviar el correo')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        children: [
          TextFormField(
            onSaved: (newEmail) => email = newEmail ?? '',
            onChanged: (value) {
              email = value;
              if (firstSubmit) _formKey.currentState?.validate();
            },
            validator: (value) {
              final email = value ?? '';
              if (email.isEmpty) return kEmailNullError;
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
          ),
          SizedBox(height: SizeConfig.screenHeight * 0.1),
          DefaultButton(
            text: 'Continue',
            press: _sendPasswordResetEmail,
          ),
          SizedBox(height: SizeConfig.screenHeight * 0.1),
          const NoAccountText(),
        ],
      ),
    );
  }
}