import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mobile_app3/features/common/widgets/custom_noicon_button.dart';
import 'package:mobile_app3/features/login_signup/signup_page/bloc/signup_page_bloc.dart';

class SignupButton extends StatelessWidget {
  const SignupButton(
      {super.key, required this.sugnupPageBloc, required this.controllers});

  final SignupPageBloc sugnupPageBloc;
  final Map<String, TextEditingController> controllers;

  @override
  Widget build(BuildContext context) {
    return BlocListener<SignupPageBloc, SignupPageState>(
      bloc: sugnupPageBloc,
      listener: (context, state) {
        if (state.isSuccess) {
          Navigator.of(context).pushReplacementNamed('/verification');
        }
      },
      child: BlocBuilder<SignupPageBloc, SignupPageState>(
        bloc: sugnupPageBloc,
        builder: (context, state) {
          if (state.isChecked) {
            return CustomNoiconButton(
              text: 'Зарегистрироваться',
              onTap: () {
                sugnupPageBloc.add(IsFilledEvent(controllers: controllers));
                //Navigator.of(context).pushNamed('/verification');
              },
              backgroundColor: Color.fromRGBO(105, 121, 248, 1),
            );
          } else {
            return CustomNoiconButton(
              text: 'Зарегистрироваться',
              onTap: () {},
              backgroundColor: Color.fromRGBO(105, 121, 248, 1),
            );
          }
        },
      ),
    );
  }
}
