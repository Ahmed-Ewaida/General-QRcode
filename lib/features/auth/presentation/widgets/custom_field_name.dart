import 'package:final_project/core/utils/validators.dart';
import 'package:flutter/material.dart';

class CustomFieldName extends StatelessWidget {
  final TextEditingController nameController;
  const CustomFieldName({
    super.key,
    required this.nameController,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: nameController,
      keyboardType: TextInputType.name,
      textCapitalization: TextCapitalization.words,
      decoration: const InputDecoration(
        labelText: 'Name',
        prefixIcon: Icon(Icons.person_outlined),
      ),
      validator: Validators.validateName,
    );
  }
}
