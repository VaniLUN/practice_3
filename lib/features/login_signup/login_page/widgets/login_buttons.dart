import 'package:flutter/material.dart';
import 'package:mobile_app3/features/common/widgets/custom_nocolor_button.dart';
import 'package:mobile_app3/features/common/widgets/custom_noicon_button.dart';
import 'package:mobile_app3/features/login_signup/login_page/bloc/login_page_bloc.dart';

class LoginButtons extends StatelessWidget {
  const LoginButtons(
      {super.key, required this.loginBloc, required this.controllers});

  final LoginPageBloc loginBloc;
  final Map<String, TextEditingController> controllers;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CustomNoiconButton(
          text: 'Войти',
          onTap: () {
            //Navigator.of(context).pushNamed('/menu');
            loginBloc.add(ClickButton(controllers: controllers));
          },
          backgroundColor: Color.fromRGBO(105, 121, 248, 1),
        ),
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Text(
            'или',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w400,
            ),
          ),
        ),
        CustomNocolorButton(
          onTap: () {
            Navigator.of(context).pushNamed('/resetpassword');
          },
          text: 'Продолжить редактирование',
        ),
      ],
    );
  }
}
