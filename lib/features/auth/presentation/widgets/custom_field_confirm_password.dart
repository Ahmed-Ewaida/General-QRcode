import 'package:final_project/core/constants/app_strings.dart';
import 'package:final_project/core/utils/validators.dart';
import 'package:flutter/material.dart';

class CustomFieldConfirmPassword extends StatefulWidget {
  final TextEditingController confirmPasswordController;
  final TextEditingController passwordController;
  const CustomFieldConfirmPassword({
    super.key,
    required this.confirmPasswordController,
    required this.passwordController,
  });

  @override
  State<CustomFieldConfirmPassword> createState() =>
      _CustomFieldConfirmPasswordState();
}

class _CustomFieldConfirmPasswordState
    extends State<CustomFieldConfirmPassword> {
  bool _obscureConfirmPassword = true;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: widget.confirmPasswordController,
      obscureText: _obscureConfirmPassword,
      decoration: InputDecoration(
        labelText: AppStrings.confirmPassword,
        prefixIcon: const Icon(Icons.lock_outlined),
        suffixIcon: IconButton(
          icon: Icon(
            _obscureConfirmPassword
                ? Icons.visibility_outlined
                : Icons.visibility_off_outlined,
          ),
          onPressed: () {
            setState(() {
              _obscureConfirmPassword = !_obscureConfirmPassword;
            });
          },
        ),
      ),
      validator: (value) => Validators.validateConfirmPassword(
        value,
        widget.passwordController.text,
      ),
    );
  }
}
