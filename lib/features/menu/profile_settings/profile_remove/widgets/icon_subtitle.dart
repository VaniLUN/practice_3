import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class IconSubtitle extends StatelessWidget {
  const IconSubtitle({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Center(
          child: SvgPicture.asset(
            'lib/assets/icons/user_minus.svg',
            width: 117.0714340209961,
            height: 92.57142639160156,
          ),
        ),
        SizedBox(
          height: 50,
        ),
        Text(
          'При удалении аккаунта все ваши данные будут потерянны навсегда.',
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w400,
            color: Color.fromRGBO(92, 92, 92, 1),
          ),
        ),
        Text(
          'Удаленные данные восстановить невозможно',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w400,
            color: Color.fromRGBO(92, 92, 92, 1),
          ),
        ),
      ],
    );
  }
}
