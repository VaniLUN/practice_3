import 'package:flutter/material.dart';
import 'package:mobile_app3/features/common/widgets/menu_user_bar.dart';
import 'package:mobile_app3/features/menu/main_menu/widgets/custom_icon_textfield.dart';
import 'package:mobile_app3/features/menu/main_menu/widgets/grid_images.dart';
import 'package:mobile_app3/features/menu/main_menu/widgets/menu_list.dart';
import 'package:mobile_app3/features/menu/repositories/main_menu_rep.dart';
import 'package:mobile_app3/features/menu/repositories/models/main_menu_list_model.dart';

class MainMenuScreen extends StatefulWidget {
  const MainMenuScreen({super.key});

  @override
  State<MainMenuScreen> createState() => _MainMenuScreenState();
}

class _MainMenuScreenState extends State<MainMenuScreen> {
  late final List<MainMenuListModel> mainMenuList;

  @override
  void initState() {
    mainMenuList = MainMenuRep().getMainMenuList();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          MenuUserBar(),
          Padding(
            padding: const EdgeInsets.all(15),
            child: Column(
              children: [
                SizedBox(height: 10),
                CustomIconTextfield(),
                GridImages(),
                MenuList(mainMenuList: mainMenuList),
              ],
            ),
          )
        ],
      ),
    );
  }
}
