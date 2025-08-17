import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mobile_app3/features/common/widgets/back_arrow_bar.dart';
import 'package:mobile_app3/features/common/widgets/notification_container.dart';
import 'package:mobile_app3/features/repositories/signup_page_rep.dart';
import 'package:mobile_app3/features/login_signup/signup_page/widgets/accept_checkbox.dart';
import 'package:mobile_app3/features/login_signup/signup_page/widgets/signup_button.dart';
import 'package:mobile_app3/features/login_signup/signup_page/widgets/signup_text_fields.dart';

import '../bloc/signup_page_bloc.dart';

class SignupPageScreen extends StatefulWidget {
  const SignupPageScreen({super.key});

  @override
  State<SignupPageScreen> createState() => _SignupPageScreenState();
}

class _SignupPageScreenState extends State<SignupPageScreen> {
  Map<String, TextEditingController> controllers = {
    'firstName': TextEditingController(),
    'lastName': TextEditingController(),
    'email': TextEditingController(),
    'password': TextEditingController(),
    'confirmPassword': TextEditingController(),
  };

  @override
  void dispose() {
    for (final controller in controllers.values) {
      controller.dispose();
    }
    super.dispose();
  }

  final _sugnupPageBloc = SignupPageBloc(SignupPageRep());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: Container(
        decoration: BoxDecoration(
          color: Color.fromRGBO(255, 255, 255, 1),
        ),
        child: Stack(
          children: [
            Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                SizedBox(
                  child: Column(
                    children: [
                      BackArrowBar(text: 'Регистрация'),
                      Padding(
                        padding: const EdgeInsets.fromLTRB(26, 20, 26, 5),
                        child: BlocBuilder<SignupPageBloc, SignupPageState>(
                          bloc: _sugnupPageBloc,
                          builder: (context, state) {
                            if (!state.isFilled ||
                                state.isEmailNotificationShowed) {
                              return SignupTextFields(
                                controllers: controllers,
                                hasError: state.whichNotFilled,
                              );
                            } else {
                              return SignupTextFields(
                                controllers: controllers,
                                hasError: state.whichNotFilled,
                              );
                            }
                          },
                        ),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(26),
                  child: Column(
                    children: [
                      AcceptCheckbox(
                        sugnupPageBloc: _sugnupPageBloc,
                      ),
                      SizedBox(height: 40),
                      SignupButton(
                        sugnupPageBloc: _sugnupPageBloc,
                        controllers: controllers,
                      ),
                    ],
                  ),
                )
              ],
            ),
            Positioned(
              top: 60,
              left: 26,
              right: 26,
              child: Column(
                children: [
                  BlocBuilder<SignupPageBloc, SignupPageState>(
                    bloc: _sugnupPageBloc,
                    builder: (context, state) {
                      if (state.isNotificationShowed == true) {
                        return NotificationContainer(
                          text: 'Все поля должны быть заполнены',
                          onTap: () {
                            _sugnupPageBloc.add(CloseNotification());
                          },
                        );
                      }
                      return SizedBox.shrink();
                    },
                  ),
                  BlocBuilder<SignupPageBloc, SignupPageState>(
                    bloc: _sugnupPageBloc,
                    builder: (context, state) {
                      if (state.isPassportNotificationShowed == true) {
                        return Column(
                          children: [
                            SizedBox(height: 10),
                            NotificationContainer(
                              text: 'Пароли не совпадают',
                              onTap: () {
                                _sugnupPageBloc
                                    .add(ClosePasswordNotification());
                              },
                            ),
                          ],
                        );
                      }
                      return SizedBox.shrink();
                    },
                  ),
                  BlocBuilder<SignupPageBloc, SignupPageState>(
                    bloc: _sugnupPageBloc,
                    builder: (context, state) {
                      if (state.isEmailNotificationShowed == true) {
                        return Column(
                          children: [
                            SizedBox(height: 10),
                            NotificationContainer(
                              text: 'Данная почта уже зарегестрирована',
                              onTap: () {
                                _sugnupPageBloc.add(CloseEmailNotification());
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
    );
  }
}
