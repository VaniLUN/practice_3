import 'package:flutter/material.dart';
import 'package:mobile_app3/features/login_signup/auth_page/widgets/auth_buttons.dart';
import 'package:mobile_app3/features/login_signup/auth_page/widgets/auth_logo.dart';

class AuthPageScreen extends StatefulWidget {
  const AuthPageScreen({super.key});

  @override
  State<AuthPageScreen> createState() => _AuthPageScreenState();
}

class _AuthPageScreenState extends State<AuthPageScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          color: Color.fromRGBO(255, 255, 255, 1),
        ),
        child: Stack(
          children: [
            AuthLogo(),
            Positioned(
              bottom: 0,
              right: 0,
              left: 0,
              child: AuthButtons(),
            ),
          ],
        ),
      ),
      //     body: Center(
      //   child: CustomIconButton(
      //     icon: Image.asset(
      //       'lib/assets/icons/mail_icon.png',
      //       width: 20,
      //       height: 16,
      //       color: Colors.white,
      //       colorBlendMode: BlendMode.srcIn,
      //     ),
      //     backgroundColor: const Color.fromRGBO(105, 121, 248, 1),
      //     text: 'Регистрация',
      //     onTap: () {},
      //   ),
      // )
    );
  }
}
