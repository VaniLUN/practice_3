import 'package:flutter/material.dart';

class LoginTitle extends StatelessWidget {
  const LoginTitle({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Вход',
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.w300,
          ),
        ),
        SizedBox(height: 20),
        Text(
          'Введите свой почтовый адрес и пароль или воспользуйтесь восстановлением пароля в случае, если вы забыли его',
          style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w300,
              color: Color.fromRGBO(142, 138, 138, 1)),
        )
      ],
    );
  }
}
