import 'package:flutter/material.dart';
import 'package:mobile_app3/features/common/widgets/menu_user_bar.dart';
import 'package:mobile_app3/features/menu/makets_menu/widgets/makets_list.dart';

class MaketsMenuScreen extends StatelessWidget {
  const MaketsMenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        MenuUserBar(),
        MaketsList(),
      ],
    );
  }
}
