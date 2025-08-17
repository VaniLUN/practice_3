import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:mobile_app3/features/menu/profile_menu/widgets/profile_image_row.dart';

class ProfileImages extends StatelessWidget {
  const ProfileImages({super.key});

  @override
  Widget build(BuildContext context) {
    final List<List<String>> imagePaths = [
      [
        'lib/assets/images/photo_house_profile.jpg',
        'lib/assets/images/photo_user_profile_house.jpg',
      ],
      [
        'lib/assets/images/photo_user_profile_house.jpg',
        'lib/assets/images/user_photo_profile.jpg'
      ],
      [
        'lib/assets/images/user_photo_profile.jpg',
        'lib/assets/images/photo_house_profile.jpg',
      ],
      [
        'lib/assets/images/photo_house_profile.jpg',
        'lib/assets/images/photo_user_profile_house.jpg',
      ],
    ];
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Макеты',
              style: TextStyle(
                fontSize: 17,
              ),
            ),
            IconButton(
              onPressed: () {},
              icon: SvgPicture.asset(
                'lib/assets/icons/more_horizontal.svg',
                height: 4,
                width: 24,
              ),
            )
          ],
        ),
        ListView.separated(
          padding: EdgeInsets.zero,
          shrinkWrap: true,
          physics: NeverScrollableScrollPhysics(),
          itemBuilder: (context, index) {
            return ProfileImageRow(
              imagesRow: imagePaths[index],
              invert: index.isOdd,
            );
          },
          itemCount: imagePaths.length,
          separatorBuilder: (context, index) => const SizedBox(
            height: 15,
          ),
        ),
      ],
    );
  }
}
