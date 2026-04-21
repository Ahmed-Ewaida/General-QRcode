import 'package:final_project/core/constants/app_strings.dart';
import 'package:final_project/core/utils/validators.dart';
import 'package:flutter/material.dart';

class CustomFieldPassword extends StatefulWidget {
  final TextEditingController passwordController;
  const CustomFieldPassword({
    super.key,
    required this.passwordController,
  });

  @override
  State<CustomFieldPassword> createState() => _CustomFieldPasswordState();
}

class _CustomFieldPasswordState extends State<CustomFieldPassword> {
  bool _obscurePassword = true;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: widget.passwordController,
      obscureText: _obscurePassword,
      decoration: InputDecoration(
        labelText: AppStrings.password,
        prefixIcon: const Icon(Icons.lock_outlined),
        suffixIcon: IconButton(
          icon: Icon(
            _obscurePassword
                ? Icons.visibility_outlined
                : Icons.visibility_off_outlined,
          ),
          onPressed: () {
            setState(() {
              _obscurePassword = !_obscurePassword;
            });
          },
        ),
      ),
      validator: Validators.validatePassword,
    );
  }
}
