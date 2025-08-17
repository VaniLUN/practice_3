import 'package:flutter/material.dart';

import 'package:mobile_app3/features/common/widgets/custom_textfield.dart';

class SignupTextFields extends StatelessWidget {
  const SignupTextFields({super.key, required this.controllers, this.hasError});

  final Map<String, TextEditingController> controllers;
  final Map<String, bool>? hasError;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CustomTextfield(
          controller: controllers['firstName']!,
          hintText: 'Имя',
          hasError: hasError?['firstName'] ?? false,
        ),
        const SizedBox(height: 16),
        CustomTextfield(
          controller: controllers['lastName']!,
          hintText: 'Фамилия',
          hasError: hasError?['lastName'] ?? false,
        ),
        const SizedBox(height: 16),
        CustomTextfield(
          controller: controllers['email']!,
          hintText: 'Почта',
          hasError: hasError?['email'] ?? false,
        ),
        const SizedBox(height: 16),
        CustomTextfield(
          controller: controllers['password']!,
          hintText: 'Пароль',
          hasError: hasError?['password'] ?? false,
          obscureText: true,
        ),
        const SizedBox(height: 16),
        CustomTextfield(
          controller: controllers['confirmPassword']!,
          hintText: 'Повторите пароль',
          hasError: hasError?['confirmPassword'] ?? false,
          obscureText: true,
        ),
      ],
    );
  }
}
