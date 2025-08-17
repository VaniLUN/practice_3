import 'package:flutter/material.dart';

class ProfileTitle extends StatelessWidget {
  const ProfileTitle(
      {super.key,
      required this.title,
      required this.subTitle,
      required this.secondSubTitle});

  final String title;
  final String subTitle;
  final String secondSubTitle;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: TextStyle(
            fontSize: 20,
          ),
        ),
        SizedBox(height: 5),
        Text(
          subTitle,
          style: TextStyle(
            fontSize: 13,
            color: Color.fromRGBO(139, 137, 137, 1),
          ),
        ),
        SizedBox(height: 5),
        Text(
          secondSubTitle,
          style: TextStyle(
            fontSize: 13,
            color: Color.fromRGBO(139, 137, 137, 1),
          ),
        ),
      ],
    );
  }
}
