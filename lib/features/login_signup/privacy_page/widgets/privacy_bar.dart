import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class PrivacyBar extends StatelessWidget {
  const PrivacyBar({super.key});

  @override
  Widget build(BuildContext context) {
    return ClipPath(
      clipper: BottomOvalClipper(),
      child: Container(
        padding: const EdgeInsets.only(left: 8, top: 55, right: 10, bottom: 40),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color.fromRGBO(153, 199, 255, 1),
              Color.fromRGBO(141, 162, 246, 1),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Row(
          children: [
            IconButton(
              icon: SvgPicture.asset(
                'lib/assets/icons/chevron_left.svg',
                width: 28,
                height: 28,
                colorFilter: ColorFilter.mode(
                  Color.fromRGBO(255, 255, 255, 1),
                  BlendMode.srcIn,
                ),
              ),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
            SizedBox(width: 20),
            Text(
              'Политика конфиденциальности',
              style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w300,
                  color: Color.fromRGBO(255, 255, 255, 1)),
            ),
          ],
        ),
      ),
    );
  }
}

class BottomOvalClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    Path path = Path();
    path.lineTo(0, size.height - 40);

    path.quadraticBezierTo(
      size.width / 2,
      size.height + 40,
      size.width,
      size.height - 40,
    );

    path.lineTo(size.width, 0);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}
