import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class MaketTile extends StatelessWidget {
  const MaketTile(
      {super.key,
      required this.title,
      required this.subTitle,
      required this.imagePath});

  final String title;
  final String subTitle;
  final String imagePath;
  //final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      title: Text(
        title,
        style: TextStyle(fontSize: 17),
      ),
      subtitle: Text(
        subTitle,
        style: TextStyle(
          fontSize: 11,
          color: Color.fromRGBO(136, 136, 136, 1),
        ),
      ),
      leading: Container(
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: Color.fromRGBO(0, 0, 0, 0.25),
              blurRadius: 4,
              spreadRadius: 0,
              offset: Offset(0, 4),
            ),
          ],
        ),
        child: ClipOval(
          child: Image.asset(
            imagePath,
            width: 60,
            height: 60,
            fit: BoxFit.cover,
          ),
        ),
      ),
      trailing: SvgPicture.asset(
        'lib/assets/icons/chevron_right.svg',
        width: 6,
        height: 12,
        colorFilter: ColorFilter.mode(
          Color.fromRGBO(153, 153, 153, 1),
          BlendMode.srcIn,
        ),
      ),
      onTap: () {
        Navigator.of(context).pushNamed('/maket', arguments: title);
      },
    );
  }
}
