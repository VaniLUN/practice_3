import 'package:flutter/material.dart';
import 'package:mobile_app3/features/menu/map_menu/bloc/map_menu_bloc.dart';
import 'package:mobile_app3/features/menu/map_settings/widgets/side_textfield.dart';

class SideSettings extends StatelessWidget {
  const SideSettings(
      {super.key,
      required this.sideControllers,
      required this.isNotificationShowed,
      required this.mapMenuBloc});

  final List<TextEditingController> sideControllers;
  final List<bool> isNotificationShowed;
  final MapMenuBloc mapMenuBloc;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SideTextfield(
          label: 'Северная сторона',
          controller: sideControllers[0],
          borderColor: Colors.green,
          isNotificationShowed: isNotificationShowed[0],
          onTap: () {
            mapMenuBloc.add(HelpClicked(number: 0));
          },
        ),
        SideTextfield(
          label: 'Южная сторона',
          controller: sideControllers[1],
          borderColor: Colors.blue,
          isNotificationShowed: isNotificationShowed[1],
          onTap: () {
            mapMenuBloc.add(HelpClicked(number: 1));
          },
        ),
        SideTextfield(
          label: 'Западная сторона',
          controller: sideControllers[2],
          borderColor: Colors.pink,
          isNotificationShowed: isNotificationShowed[2],
          onTap: () {
            mapMenuBloc.add(HelpClicked(number: 2));
          },
        ),
        SideTextfield(
          label: 'Восточная сторона',
          controller: sideControllers[3],
          borderColor: Colors.red,
          isNotificationShowed: isNotificationShowed[3],
          onTap: () {
            mapMenuBloc.add(HelpClicked(number: 3));
          },
        ),
      ],
    );
  }
}
