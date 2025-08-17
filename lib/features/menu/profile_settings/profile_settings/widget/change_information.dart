import 'package:flutter/material.dart';
import 'package:mobile_app3/features/common/widgets/custom_textfield.dart';

class ChangeInformation extends StatelessWidget {
  const ChangeInformation(
      {super.key, required this.controllers, required this.errors});

  final Map<String, dynamic> errors;
  final Map<String, TextEditingController> controllers;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CustomTextfield(
          controller: controllers['firstName']!,
          hintText: 'Имя',
          hasError: errors['firstName'],
        ),
        CustomTextfield(
          controller: controllers['lastName']!,
          hintText: 'Фамилия',
          hasError: errors['lastName'],
        ),
        CustomTextfield(
          controller: controllers['birthDate']!,
          hintText: 'Дата рождения',
          iconPath: 'lib/assets/icons/chevron_down.svg',
        ),
        CustomTextfield(
          controller: controllers['about']!,
          hintText: 'О себе',
          maxLines: 5,
          height: 200,
        ),
      ],
    );
  }
}
