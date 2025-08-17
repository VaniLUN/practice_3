import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mobile_app3/features/common/widgets/back_arrow_bar.dart';
import 'package:mobile_app3/features/common/widgets/notification_container.dart';
import 'package:mobile_app3/features/login_signup/login_page/bloc/login_page_bloc.dart';
import 'package:mobile_app3/features/login_signup/login_page/widgets/login_buttons.dart';
import 'package:mobile_app3/features/login_signup/login_page/widgets/login_text_fields.dart';
import 'package:mobile_app3/features/login_signup/login_page/widgets/login_title.dart';
import 'package:mobile_app3/features/repositories/login_page_rep.dart';

class LoginPageScreen extends StatefulWidget {
  const LoginPageScreen({super.key});

  @override
  State<LoginPageScreen> createState() => _LoginPageScreenState();
}

class _LoginPageScreenState extends State<LoginPageScreen> {
  Map<String, TextEditingController> controllers = {
    'email': TextEditingController(),
    'password': TextEditingController(),
  };

  final _loginBloc = LoginPageBloc(LoginPageRep());

  @override
  Widget build(BuildContext context) {
    return BlocListener<LoginPageBloc, LoginPageState>(
      bloc: _loginBloc,
      listener: (context, state) {
        if (state.isSuccess) {
          Navigator.of(context).pushReplacementNamed('/menu');
        }
      },
      child: Scaffold(
        resizeToAvoidBottomInset: false,
        body: Container(
          decoration: BoxDecoration(
            color: Color.fromRGBO(255, 255, 255, 1),
          ),
          child: Stack(
            children: [
              Column(
                children: [
                  BackArrowBar(text: 'Авторизация'),
                  Padding(
                    padding: const EdgeInsets.all(26),
                    child: Column(
                      children: [
                        LoginTitle(),
                        SizedBox(height: 30),
                        BlocBuilder<LoginPageBloc, LoginPageState>(
                          bloc: _loginBloc,
                          builder: (context, state) {
                            return LoginTextFields(
                              controllers: controllers,
                              hasError: state.whichNotFilled,
                            );
                          },
                        ),
                        SizedBox(height: 45),
                        LoginButtons(
                          loginBloc: _loginBloc,
                          controllers: controllers,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              Positioned(
                top: 60,
                left: 26,
                right: 26,
                child: Column(
                  children: [
                    BlocBuilder<LoginPageBloc, LoginPageState>(
                      bloc: _loginBloc,
                      builder: (context, state) {
                        if (state.isNotificationShowed == true) {
                          return NotificationContainer(
                            text: 'Все поля должны быть заполнены',
                            onTap: () {
                              _loginBloc.add(CloseNotification());
                            },
                          );
                        }
                        return SizedBox.shrink();
                      },
                    ),
                    BlocBuilder<LoginPageBloc, LoginPageState>(
                      bloc: _loginBloc,
                      builder: (context, state) {
                        if (state.isCorrectNotificationShowed == true) {
                          return Column(
                            children: [
                              SizedBox(height: 10),
                              NotificationContainer(
                                text: 'Не верный логин или пароль',
                                onTap: () {
                                  _loginBloc.add(CloseCorrectNotification());
                                },
                              ),
                            ],
                          );
                        }
                        return SizedBox.shrink();
                      },
                    ),
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
