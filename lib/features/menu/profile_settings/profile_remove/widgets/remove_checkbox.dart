import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class RemoveCheckbox extends StatefulWidget {
  const RemoveCheckbox(
      {super.key, required this.isChecked, required this.onTap});

  final bool isChecked;
  final VoidCallback onTap;

  @override
  State<RemoveCheckbox> createState() => _RemoveCheckboxState();
}

class _RemoveCheckboxState extends State<RemoveCheckbox> {
  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        GestureDetector(
          onTap: widget.onTap,
          child: widget.isChecked
              ? SvgPicture.asset(
                  'lib/assets/icons/checkbox_on.svg',
                  width: 36,
                  height: 36,
                )
              : Container(
                  margin: const EdgeInsets.only(right: 5),
                  padding: const EdgeInsets.only(top: 4, left: 7),
                  child: SvgPicture.asset(
                    'lib/assets/icons/checkbox_off.svg',
                    width: 24,
                    height: 24,
                  ),
                ),
        ),
        SizedBox(
          width: 10,
        ),
        Expanded(
          child: Text(
            'Я подтверждаю удаление аккаунта ',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w300,
              color: Color.fromRGBO(142, 138, 138, 1),
            ),
          ),
        ),
      ],
    );
  }
}
