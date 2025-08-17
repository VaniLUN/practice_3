import 'package:flutter/material.dart';
import 'package:mobile_app3/features/common/widgets/custom_textfield.dart';

class ChangeTextfields extends StatelessWidget {
  const ChangeTextfields(
      {super.key, required this.controllers, required this.errors});

  final Map<String, TextEditingController> controllers;
  final Map<String, bool> errors;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CustomTextfield(
          controller: controllers['lastPassword']!,
          hintText: 'Предыдущий пароль',
          obscureText: true,
          hasError: errors['lastPassword']!,
        ),
        const SizedBox(height: 16),
        CustomTextfield(
          controller: controllers['newPassword']!,
          hintText: 'Новый пароль',
          obscureText: true,
          hasError: errors['newPassword']!,
        ),
        const SizedBox(height: 16),
        CustomTextfield(
          controller: controllers['repeatPassword']!,
          hintText: 'Повторите новый пароль',
          obscureText: true,
          hasError: errors['repeatPassword']!,
        ),
      ],
    );
  }
}
