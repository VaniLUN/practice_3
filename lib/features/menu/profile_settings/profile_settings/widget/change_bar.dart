import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class ChangeBar extends StatelessWidget {
  const ChangeBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 70,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              image: DecorationImage(
                image: AssetImage('lib/assets/images/fon_profile_user.jpg'),
                fit: BoxFit.cover,
              ),
            ),
          ),
          Container(
            padding: EdgeInsets.symmetric(vertical: 20),
            width: double.infinity,
            height: double.infinity,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              color: Color.fromRGBO(0, 0, 0, 0.4),
            ),
            child: SvgPicture.asset(
              'lib/assets/icons/camera.svg',
              width: 39.44642639160156,
              height: 30.21428680419922,
            ),
          ),
        ],
      ),
    );
  }
}
