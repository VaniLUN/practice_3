import 'package:flutter/material.dart';
import 'package:mobile_app3/features/common/widgets/custom_icon_button.dart';

class AuthButtons extends StatelessWidget {
  const AuthButtons({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
      width: double.infinity,
      child: Column(
        children: [
          CustomIconButton(
            icon: Image.asset(
              'lib/assets/icons/mail_icon.png',
              width: 20,
              height: 16,
              color: Colors.white,
              colorBlendMode: BlendMode.srcIn,
            ),
            backgroundColor: const Color.fromRGBO(105, 121, 248, 1),
            text: 'Регистрация',
            onTap: () {
              Navigator.of(context).pushNamed('/signup');
            },
          ),
          Align(
            alignment: Alignment(0.07, 0),
            child: Padding(
              padding: const EdgeInsets.all(7.0),
              child: Text(
                'или',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ),
          ),
          CustomIconButton(
            icon: Image.asset(
              'lib/assets/icons/login_icon.png',
              width: 18,
              height: 18,
              color: Colors.white,
              colorBlendMode: BlendMode.srcIn,
            ),
            backgroundColor: const Color.fromRGBO(78, 174, 255, 1),
            text: 'Вход',
            onTap: () {
              Navigator.of(context).pushNamed('/login');
            },
          ),
        ],
      ),
    );
  }
}
