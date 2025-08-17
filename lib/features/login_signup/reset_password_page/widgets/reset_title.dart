import 'package:flutter/material.dart';

class ResetTitle extends StatelessWidget {
  const ResetTitle({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          'Понадобится ваша почта, которую вы указывали при регистрации',
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.w300,
          ),
        ),
        SizedBox(height: 40),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Text(
            'На вашу почту будет отправленно письмо для смены пароля',
            textAlign: TextAlign.center,
            style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w300,
                color: Color.fromRGBO(142, 138, 138, 1)),
          ),
        )
      ],
    );
  }
}
