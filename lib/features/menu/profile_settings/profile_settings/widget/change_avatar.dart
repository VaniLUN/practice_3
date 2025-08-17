import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class ChangeAvatar extends StatelessWidget {
  const ChangeAvatar({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Container(
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: Color.fromRGBO(50, 50, 71, 0.06),
                offset: Offset(0, 4),
                blurRadius: 8,
              ),
              BoxShadow(
                color: Color.fromRGBO(50, 50, 71, 0.08),
                offset: Offset(0, 4),
                blurRadius: 4,
              ),
            ],
          ),
          child: Stack(
            alignment: Alignment.center,
            children: [
              CircleAvatar(
                radius: 57,
                backgroundColor: Color.fromRGBO(157, 157, 157, 0.6),
              ),
              CircleAvatar(
                radius: 55,
                backgroundImage:
                    AssetImage('lib/assets/images/profile_photo_user.jpg'),
              ),
              CircleAvatar(
                radius: 55,
                backgroundColor: Color.fromRGBO(0, 0, 0, 0.152),
                child: SvgPicture.asset(
                  'lib/assets/icons/camera.svg',
                  width: 39.44642639160156,
                  height: 30.21428680419922,
                ),
              ),
            ],
          ),
        ),
        SizedBox(
          width: 20,
        ),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'изменение фотографии',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(
                height: 8,
              ),
              Text(
                'Добавьте фотографию загрузив ее с устройства или сделайте фото сейчас',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w400,
                  color: Color.fromRGBO(139, 137, 137, 1),
                ),
              ),
            ],
          ),
        )
      ],
    );
  }
}
