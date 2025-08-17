import 'package:flutter/material.dart';
import 'package:mobile_app3/features/common/widgets/custom_textfield.dart';

class LoginTextFields extends StatelessWidget {
  const LoginTextFields({super.key, required this.controllers, this.hasError});

  final Map<String, TextEditingController> controllers;
  final Map<String, bool>? hasError;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CustomTextfield(
          controller: controllers['email']!,
          hintText: 'Ваша почта',
          hasError: hasError?['email'] ?? false,
        ),
        const SizedBox(height: 16),
        CustomTextfield(
          controller: controllers['password']!,
          hintText: 'Пароль',
          hasError: hasError?['password'] ?? false,
          obscureText: true,
        ),
      ],
    );
  }
}
