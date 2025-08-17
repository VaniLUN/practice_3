import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class BottomTile extends StatelessWidget {
  const BottomTile(
      {super.key,
      required this.title,
      required this.iconPath,
      required this.iconWidth,
      required this.iconHeight,
      required this.onTap});

  final String title;
  final String iconPath;
  final double iconWidth;
  final double iconHeight;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: onTap,
      contentPadding: EdgeInsets.symmetric(vertical: 10, horizontal: 25),
      leading: SvgPicture.asset(
        iconPath,
        width: iconWidth,
        height: iconHeight,
        colorFilter:
            ColorFilter.mode(Color.fromRGBO(153, 153, 153, 1), BlendMode.srcIn),
      ),
      title: Text(
        title,
        style: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w400,
        ),
      ),
      trailing: SvgPicture.asset(
        'lib/assets/icons/chevron_right.svg',
        width: 6,
        height: 12,
        colorFilter:
            ColorFilter.mode(Color.fromRGBO(153, 153, 153, 1), BlendMode.srcIn),
      ),
    );
  }
}
