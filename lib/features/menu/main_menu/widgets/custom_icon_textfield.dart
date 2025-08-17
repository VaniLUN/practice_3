import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class CustomIconTextfield extends StatelessWidget {
  const CustomIconTextfield({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 30,
      child: TextField(
        decoration: InputDecoration(
          hintText: 'Поиск участка',
          hintStyle: TextStyle(
            fontSize: 13,
            color: Color.fromRGBO(115, 105, 105, 1),
          ),
          prefixIcon: Padding(
            padding: EdgeInsets.only(left: 25, right: 25),
            child: SvgPicture.asset(
              'lib/assets/icons/search.svg',
              width: 18,
              height: 18,
              colorFilter: ColorFilter.mode(
                Colors.black,
                BlendMode.srcIn,
              ),
            ),
          ),
          prefixIconConstraints: BoxConstraints(
            minWidth: 0,
            minHeight: 0,
          ),
          contentPadding: EdgeInsets.symmetric(vertical: 10, horizontal: 0),
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(
            borderSide: BorderSide(color: Colors.grey.shade300),
            borderRadius: BorderRadius.circular(5),
          ),
          enabledBorder: OutlineInputBorder(
            borderSide: BorderSide(color: Colors.grey.shade300),
            borderRadius: BorderRadius.circular(5),
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(color: Colors.grey.shade500),
            borderRadius: BorderRadius.circular(5),
          ),
        ),
      ),
    );
  }
}
