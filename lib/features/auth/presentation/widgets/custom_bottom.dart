import 'package:final_project/core/constants/app_strings.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class CustomBottom extends StatelessWidget {
  final String title;
  final String navigate;
  const CustomBottom({super.key, required this.title, required this.navigate});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Text(AppStrings.dontHaveAccount),
        TextButton(
          onPressed: () {
            context.go(navigate);
          },
          child: Text(title),
        ),
      ],
    );
  }
}
