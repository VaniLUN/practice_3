import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class SideTextfield extends StatelessWidget {
  const SideTextfield({
    super.key,
    this.label,
    required this.controller,
    required this.borderColor,
    this.isNotificationShowed = false,
    required this.onTap,
  });

  final String? label;
  final TextEditingController controller;
  final Color borderColor;
  final bool isNotificationShowed;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 4),
          child: Row(
            children: [
              SizedBox(
                width: 80,
                child: TextField(
                  controller: controller,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    hintText: 'S КВ.М',
                    contentPadding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: borderColor),
                      borderRadius: BorderRadius.circular(5),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: borderColor),
                      borderRadius: BorderRadius.circular(5),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Text(label!),
              GestureDetector(
                onTap: onTap,
                child: SizedBox(
                  width: 25,
                  height: 25,
                  child: Center(
                    child: SvgPicture.asset(
                      'lib/assets/icons/help_circle.svg',
                      width: 14.285713195800781,
                      height: 14.285713195800781,
                    ),
                  ),
                ),
              )
            ],
          ),
        ),
        isNotificationShowed
            ? Positioned(
                top: -40,
                right: 30,
                child: Container(
                  width: 245,
                  height: 50,
                  padding: EdgeInsets.symmetric(horizontal: 30),
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      color: Color.fromRGBO(105, 121, 248, 1)),
                  child: Center(
                    child: Text(
                      'сторона указана с поправкой на изображение выше',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w300,
                        color: Color.fromRGBO(255, 255, 255, 1),
                      ),
                    ),
                  ),
                ),
              )
            : SizedBox.shrink()
      ],
    );
  }
}
