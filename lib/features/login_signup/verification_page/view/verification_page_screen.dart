import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mobile_app3/features/common/widgets/back_arrow_bar.dart';
import 'package:mobile_app3/features/common/widgets/custom_noicon_button.dart';
import 'package:mobile_app3/features/common/widgets/notification_container.dart';
import 'package:mobile_app3/features/login_signup/verification_page/bloc/verification_page_bloc.dart';
import 'package:mobile_app3/features/login_signup/verification_page/widgets/verification_icon.dart';

class VerificationPageScreen extends StatelessWidget {
  const VerificationPageScreen({super.key});

  @override
  Widget build(BuildContext context) {
    bool isSecondClick = true;
    final verificationBloc = VerificationPageBloc();
    return BlocListener<VerificationPageBloc, VerificationPageState>(
      bloc: verificationBloc,
      listener: (context, state) {
        if (state.isSuccess) {
          Navigator.of(context).pushNamed('/succesfulsignup');
        }
      },
      child: Scaffold(
        body: Container(
          height: double.infinity,
          color: Colors.white,
          child: Stack(
            children: [
              Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    children: [
                      BackArrowBar(text: 'Регистрация'),
                      Padding(
                        padding: const EdgeInsets.fromLTRB(26, 90, 26, 0),
                        child: VerificationIcon(),
                      ),
                    ],
                  ),
                  Padding(
                    padding: const EdgeInsets.all(26),
                    child: CustomNoiconButton(
                      text: 'проверить верификацию',
                      onTap: () {
                        isSecondClick = !isSecondClick;
                        verificationBloc.add(
                            ClickButtonEvent(isSecondClick: isSecondClick));
                      },
                      backgroundColor: Color.fromRGBO(0, 196, 140, 1),
                    ),
                  ),
                ],
              ),
              Positioned(
                top: 60,
                left: 26,
                right: 26,
                child: BlocBuilder<VerificationPageBloc, VerificationPageState>(
                  bloc: verificationBloc,
                  builder: (context, state) {
                    if (!state.isNotificationClosed) {
                      return NotificationContainer(
                        text: 'Аккаунт не подтвержден. Попробуйте еще раз',
                        onTap: () {
                          verificationBloc.add(CloseNotificationEvent());
                        },
                      );
                    } else {
                      return SizedBox.shrink();
                    }
                  },
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
