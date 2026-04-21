import 'package:final_project/core/constants/app_strings.dart';
import 'package:final_project/core/utils/validators.dart';
import 'package:flutter/material.dart';

class CustomFieldEmail extends StatelessWidget {
  final TextEditingController emailController;
  const CustomFieldEmail({super.key, required this.emailController});

  @override
  Widget build(BuildContext context) {
    return TextFormField( 
      controller: emailController,
      keyboardType: TextInputType.emailAddress,
      decoration: const InputDecoration(
        labelText: AppStrings.email,
        prefixIcon: Icon(Icons.email_outlined),
      ),
      validator: Validators.validateEmail,
    );
  }
}