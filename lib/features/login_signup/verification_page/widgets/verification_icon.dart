import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class VerificationIcon extends StatelessWidget {
  const VerificationIcon({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SvgPicture.asset(
          'lib/assets/icons/check_circle.svg',
          width: 114.28573608398438,
          height: 114.28573608398438,
        ),
        SizedBox(height: 50),
        Text(
          'Письмо для подтверждения отправлено на вашу почту',
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.w400,
          ),
        ),
        SizedBox(height: 20),
        Text(
          'Подтвердите регистрацию в письме, которое было отправлено на вашу почту, а после проверьте верификацию нажав на кнопку ниже',
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w300,
            color: Color.fromRGBO(142, 138, 138, 1),
          ),
        ),
      ],
    );
  }
}
