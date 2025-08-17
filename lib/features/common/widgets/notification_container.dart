import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class NotificationContainer extends StatelessWidget {
  const NotificationContainer(
      {super.key, required this.text, required this.onTap});

  final String text;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(5),
        border: Border.all(
          color: Color.fromRGBO(255, 100, 124, 1),
          width: 1,
        ),
      ),
      child: Row(
        children: [
          GestureDetector(
            onTap: onTap,
            child: SvgPicture.asset(
              'lib/assets/icons/times.svg',
              width: 12,
              height: 12,
            ),
          ),
          Expanded(
            child: Center(
              child: Text(
                text,
                style: TextStyle(
                  color: Color.fromRGBO(255, 100, 124, 1),
                  fontSize: 13,
                  fontWeight: FontWeight.w300,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
