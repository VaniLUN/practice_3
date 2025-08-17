import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class CustomTextfield extends StatelessWidget {
  const CustomTextfield({
    super.key,
    required this.controller,
    required this.hintText,
    this.iconPath,
    this.onIconTap,
    this.readOnly = false,
    this.maxLines,
    this.height,
    this.hasError = false,
    this.obscureText = false,
  });

  final TextEditingController controller;
  final String hintText;
  final String? iconPath;
  final VoidCallback? onIconTap;
  final bool readOnly;
  final int? maxLines;
  final double? height;
  final bool hasError;
  final bool obscureText;
  @override
  Widget build(BuildContext context) {
    final borderColor = hasError
        ? Color.fromRGBO(255, 100, 124, 1)
        : Color.fromRGBO(228, 228, 228, 1);

    final focusedBorderColor = hasError
        ? Color.fromRGBO(255, 100, 124, 1)
        : Color.fromRGBO(180, 180, 180, 1);

    return SizedBox(
      height: height == null ? 90 : height! + 40,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            '$hintText:',
            style: const TextStyle(
              fontSize: 15,
              color: Color.fromRGBO(0, 0, 0, 1),
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(
            height: height ?? 50,
            child: TextField(
              controller: controller,
              obscureText: obscureText,
              readOnly: readOnly,
              maxLines: maxLines ?? 1,
              decoration: InputDecoration(
                contentPadding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                hintText: hintText,
                filled: true,
                fillColor: const Color.fromRGBO(255, 255, 255, 1),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(5),
                  borderSide: BorderSide(
                    color: borderColor,
                    width: 1,
                  ),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(5),
                  borderSide: BorderSide(
                    color: focusedBorderColor,
                    width: 1,
                  ),
                ),
                suffixIcon: iconPath != null
                    ? GestureDetector(
                        onTap: onIconTap,
                        child: Padding(
                          padding: const EdgeInsets.only(right: 12.0),
                          child: SvgPicture.asset(
                            iconPath!,
                            width: 12,
                            height: 6,
                            colorFilter: const ColorFilter.mode(
                              Color.fromRGBO(21, 21, 34, 1),
                              BlendMode.srcIn,
                            ),
                            fit: BoxFit.scaleDown,
                          ),
                        ),
                      )
                    : null,
              ),
              style: const TextStyle(
                fontSize: 14,
                color: Colors.black,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
