import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:gastos_app/Components/Screens/Complete_Profile/Complete_Profile.dart';
import '../../../Configuration/Constants.dart';
import '../../../Configuration/Size_config.dart';
import '../../../components/Default_button.dart';
import '../../../components/Custom_Suffix_Button.dart';

class RegisterNewUser_Form extends StatefulWidget {
  const RegisterNewUser_Form({super.key});
  
  @override
  _RegisterNewUser_FormState createState() => _RegisterNewUser_FormState();
}

class _RegisterNewUser_FormState extends State<RegisterNewUser_Form> {
  final _formKey = GlobalKey<FormState>();
  final FirebaseAuth _auth = FirebaseAuth.instance;
  bool _isLoading = false;
  String email = ''; 
  String password = ''; 
  String confirmPassword = '';
  final List<String> errors = [];
  bool firstSubmit = false;

  Future<void> _registerUser() async {
    if (_formKey.currentState?.validate() ?? false) {
      _formKey.currentState?.save(); // Guarda los datos del formulario
      setState(() => _isLoading = true);

      try {
        // 1. Registrar usuario en Firebase
        final UserCredential userCredential = 
            await _auth.createUserWithEmailAndPassword(
          email: email.trim(),
          password: password.trim(),
        );

        // 2. Navegar a Complete_Profile si el registro es exitoso
        if (userCredential.user != null) {
          Navigator.pushReplacementNamed(
            context,
            Complete_Profile.routeName,
            arguments: {
              'email': email,
              'uid': userCredential.user!.uid,
            },
          );
        }
      } on FirebaseAuthException catch (e) {
        // 3. Manejar errores de Firebase
        String errorMessage = 'Error durante el registro';
        if (e.code == 'weak-password') {
          errorMessage = 'La contraseña es demasiado débil';
        } else if (e.code == 'email-already-in-use') {
          errorMessage = 'El correo ya está registrado';
        }
        _showErrorDialog(errorMessage);
      } catch (e) {
        // 4. Manejar otros errores
        _showErrorDialog('Ocurrió un error inesperado');
      } finally {
        if (mounted) {
          setState(() => _isLoading = false);
        }
      }
    }
  }

  void _showErrorDialog(String? message) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Error'),
        content: Text(message ?? 'Error durante el registro'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return _isLoading
        ? const Center(child: CircularProgressIndicator())
        : Form(
            key: _formKey,
            child: Column(
              children: [
                buildEmailFormField(),
                SizedBox(height: getProportionateScreenHeight(30)),
                buildPasswordFormField(),
                SizedBox(height: getProportionateScreenHeight(30)),
                buildConfirmPasswordFormField(),
                SizedBox(height: getProportionateScreenHeight(40)),
                DefaultButton(
                  text: "Continue",
                  press: _registerUser, // Usa la función mejorada
                ),
              ],
            ),
          );
  }

  // Métodos para los campos del formulario (se mantienen igual)
  TextFormField buildEmailFormField() {
    return TextFormField(
      keyboardType: TextInputType.emailAddress,
      onSaved: (newEmail) => email = newEmail ?? '',
      onChanged: (value) => email = value,
      validator: (value) {
        if (value?.isEmpty ?? true) return kEmailNullError;
        if (!emailValidatorRegExp.hasMatch(value!)) return kInvalidEmailError;
        return null;
      },
      decoration: InputDecoration(
        labelText: "Email",
        hintText: "Enter your email",
        suffixIcon: CustomSuffixIcon(iconPath: "assets/svg/mail.svg"),
      ),
    );
  }

  TextFormField buildPasswordFormField() {
    return TextFormField(
      obscureText: true,
      onSaved: (newPassword) => password = newPassword ?? '',
      onChanged: (value) => password = value,
      validator: (value) {
        if (value?.isEmpty ?? true) return kPassNullError;
        if (value!.length <= 7) return kShortPassError;
        return null;
      },
      decoration: InputDecoration(
        labelText: "Password",
        hintText: "Enter your password",
        suffixIcon: CustomSuffixIcon(iconPath: "assets/svg/lock.svg"),
      ),
    );
  }

  TextFormField buildConfirmPasswordFormField() {
    return TextFormField(
      obscureText: true,
      onSaved: (newPassword) => confirmPassword = newPassword ?? '',
      validator: (value) {
        if (value != password) return kMatchPassError;
        return null;
      },
      decoration: InputDecoration(
        labelText: "Confirm Password",
        hintText: "Repeat your password",
        suffixIcon: CustomSuffixIcon(iconPath: "assets/svg/lock.svg"),
      ),
    );
  }
}