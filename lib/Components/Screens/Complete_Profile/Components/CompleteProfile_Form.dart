import 'package:flutter/material.dart';
import '../../OTP/Otp.dart';
import '../../../Configuration/Constants.dart';
import '../../../Configuration/Size_config.dart';
import '../../../components/default_button.dart';
import '../../../components/custom_suffix_icon.dart';

class CompleteProfile_Form extends StatefulWidget {
  
  @override
  _CompleteProfile_FormState createState() => _CompleteProfile_FormState();
}

class _CompleteProfile_FormState extends State<CompleteProfile_Form> {
  final _formKey = GlobalKey<FormState>();
  String firstName = '';
  String lastName =''; 
  String phone = '';
  String address ='';
  final List<String> errors = [];
  bool remember = false;
  bool firstSubmit = false;


  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        children: [
          buildFirstNameFormField(),
          SizedBox(height: getProportionateScreenHeight(30)),
          buildLastNameFormField(),
          SizedBox(height: getProportionateScreenHeight(30)),
          buildPhoneFormField(),
          SizedBox(height: getProportionateScreenHeight(30)),
          buildAddressFormField(),
          SizedBox(height: getProportionateScreenHeight(30)),
          
          DefaultButton(text: "Continue", press: () {
              if (_formKey.currentState?.validate() ?? false) {
                _formKey.currentState?.save();
                print(this.phone);
                Navigator.pushNamed(
                  context,
                  OTP.routeName,
                  arguments: this.phone,
                );
              }
              firstSubmit = true;
            },
          ),
        ],
      ),
    );
  }

  TextFormField buildFirstNameFormField() {
    return TextFormField(
      onSaved: (newName) => this.firstName = newName ?? '',
      onChanged: (name) {
        if (firstSubmit) _formKey.currentState?.validate();
      },
      validator: (name) {
        if (name?.isEmpty ?? true) {
          return kFirstNamelNullError;
        }

        return null;
      },
      decoration: InputDecoration(
        labelText: "First Name",
        hintText: "Enter your first name",
        suffixIcon: CustomSuffixIcon(iconPath: "assets/svg/User Icon.svg"),
      ),
      keyboardType: TextInputType.name,
    );
  }

  TextFormField buildLastNameFormField() {
    return TextFormField(
      onSaved: (newName) => this.lastName = newName ?? '',
      onChanged: (name) {
        if (firstSubmit) _formKey.currentState?.validate();
      },
      validator: (name) {
        if (name?.isEmpty ?? true) {
          return kLastNamelNullError;
        }

        return null;
      },
      decoration: InputDecoration(
        labelText: "Last Name",
        hintText: "Enter your last name",
        suffixIcon: CustomSuffixIcon(iconPath: "assets/svg/User Icon.svg"),
      ),
      keyboardType: TextInputType.name,
    );
  }

  TextFormField buildPhoneFormField() {
    return TextFormField(
      onSaved: (newPhone) => this.phone = newPhone ?? '',
      onChanged: (phone) {
        if (firstSubmit) _formKey.currentState?.validate();
      },
      validator: (phone) {
        if (phone?.isEmpty ?? true) {
          return kPhoneNumberNullError;
        }
        return null;
      },
      decoration: InputDecoration(
        labelText: "Phone Number",
        hintText: "Enter your phone number",
        suffixIcon: CustomSuffixIcon(iconPath: "assets/svg/Phone.svg"),
      ),
      keyboardType: TextInputType.phone,
    );
  }

  TextFormField buildAddressFormField() {
    return TextFormField(
      onSaved: (newAddress) => this.address = newAddress ?? '',
      onChanged: (address) {
        if (firstSubmit) _formKey.currentState?.validate();
      },
      validator: (address) {
        if (address?.isEmpty ?? true) {
          return kAddressNullError;
        }

        return null;
      },
      decoration: InputDecoration(
        labelText: "Address",
        hintText: "Enter your address",
        suffixIcon:
            CustomSuffixIcon(iconPath: "assets/svg/Location point.svg"),
      ),
      keyboardType: TextInputType.streetAddress,
    );
  }
}