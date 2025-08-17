import 'package:flutter/material.dart';
import 'package:mobile_app3/features/menu/main_menu/widgets/menu_list_tile.dart';

import '../../repositories/models/main_menu_list_model.dart';

class MenuList extends StatelessWidget {
  const MenuList({super.key, required this.mainMenuList});

  final List<MainMenuListModel> mainMenuList;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(5),
      child: ListView.separated(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemBuilder: (context, index) {
          return MenuListTile(
            mainMenuTile: mainMenuList[index],
          );
        },
        itemCount: mainMenuList.length,
        separatorBuilder: (context, index) {
          return const SizedBox(height: 50);
        },
      ),
    );
  }
}
