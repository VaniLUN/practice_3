import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class BackArrowBar extends StatelessWidget {
  const BackArrowBar({super.key, required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 8, top: 55, right: 10, bottom: 15),
      child: Row(
        children: [
          IconButton(
            icon: SvgPicture.asset(
              'lib/assets/icons/chevron_left.svg',
              width: 28,
              height: 28,
              colorFilter: ColorFilter.mode(
                Colors.black,
                BlendMode.srcIn,
              ),
            ),
            onPressed: () {
              Navigator.of(context).pop();
            },
          ),
          SizedBox(width: 2),
          Text(
            text,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w400,
            ),
          ),
        ],
      ),
    );
  }
}
