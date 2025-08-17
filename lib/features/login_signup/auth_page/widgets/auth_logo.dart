import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class AuthLogo extends StatelessWidget {
  const AuthLogo({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        height: 260,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            SvgPicture.asset(
              'lib/assets/logo/gestia_logo.svg',
              width: 95,
              height: 78,
            ),
            Text(
              'ГЕСТИЯ',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.w700,
                letterSpacing: 6.0,
              ),
            ),
            Text(
              'Мобильное приложение с кадастровой картой.\n Для помощи в строительстве ',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w300,
                color: Color.fromRGBO(153, 153, 153, 1),
              ),
            )
          ],
        ),
      ),
    );
  }
}
