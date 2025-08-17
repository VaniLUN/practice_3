import 'package:flutter/material.dart';
import 'package:mobile_app3/features/menu/makets_menu/widgets/maket_tile.dart';

class MaketsList extends StatelessWidget {
  const MaketsList({super.key});

  @override
  Widget build(BuildContext context) {
    final List<MaketTile> tiles = [
      MaketTile(
        title: 'макет от 18.08.2023',
        subTitle: 'авг. 18, 2023 09:23',
        imagePath: 'lib/assets/images/maket1.png',
      ),
      MaketTile(
        title: 'дача Василия',
        subTitle: 'авг. 12, 2023 10:29',
        imagePath: 'lib/assets/images/maket2.png',
      ),
    ];
    return Container(
        decoration: BoxDecoration(color: Colors.white, boxShadow: [
          BoxShadow(
            color: Color.fromRGBO(0, 0, 0, 0.1),
            blurRadius: 10,
            offset: Offset(0, 10),
          ),
        ]),
        child: ListView.separated(
          shrinkWrap: true,
          padding: EdgeInsets.zero,
          itemBuilder: (context, index) {
            return tiles[index];
          },
          separatorBuilder: (context, index) {
            return Divider(
              height: 1,
              color: const Color.fromARGB(255, 214, 214, 214),
            );
          },
          itemCount: 2,
        ));
  }
}
