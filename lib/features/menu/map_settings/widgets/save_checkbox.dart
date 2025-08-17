import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class SaveCheckbox extends StatelessWidget {
  const SaveCheckbox({
    super.key,
    required this.onTap,
    required this.isCenter,
    required this.isClicked,
  });

  final bool isClicked;
  final VoidCallback onTap;
  final bool isCenter;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Row(
        children: [
          SizedBox(
            child: isClicked
                ? SvgPicture.asset(
                    'lib/assets/icons/bookmark_filled.svg',
                    width: 14,
                    height: 18,
                  )
                : SvgPicture.asset(
                    'lib/assets/icons/bookmark_not_filled.svg',
                    width: 14,
                    height: 18,
                  ),
          ),
          SizedBox(width: 10),
          isCenter ? Text('Сохранить\nнастройки') : Text('Сохранить настройки')
        ],
      ),
    );
  }
}
