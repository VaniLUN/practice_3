import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:mobile_app3/features/menu/profile_menu/bloc/profile_menu_bloc.dart';
import 'package:mobile_app3/features/menu/profile_menu/widgets/bottom_tile.dart';

class SettingsBottomSheet extends StatelessWidget {
  const SettingsBottomSheet({super.key, required this.profileBloc});

  final ProfileMenuBloc profileBloc;

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> tiles = [
      {
        'title': 'Настройки',
        'iconPath': 'lib/assets/icons/settings2.svg',
        'iconWidth': 22.0,
        'iconHeight': 18.0,
        'onTap': () {
          Navigator.of(context).pushNamed('/profilesettings');
        },
      },
      {
        'title': 'Изменить пароль',
        'iconPath': 'lib/assets/icons/locked.svg',
        'iconWidth': 18.0,
        'iconHeight': 20.0,
        'onTap': () {
          Navigator.of(context).pushNamed('/changepassword');
        },
      },
      {
        'title': 'Удалить аккаунт',
        'iconPath': 'lib/assets/icons/trash_can.svg',
        'iconWidth': 18.0,
        'iconHeight': 20.0,
        'onTap': () {
          Navigator.of(context).pushNamed('/profileremove');
        },
      },
    ];
    return Container(
      padding: EdgeInsets.symmetric(vertical: 16),
      decoration: BoxDecoration(
        color: Color.fromRGBO(239, 239, 239, 1),
        borderRadius: BorderRadius.circular(34),
      ),
      width: double.infinity,
      child: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              height: 5,
              width: 60,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(3),
                color: Color.fromRGBO(189, 189, 189, 1),
              ),
            ),
            ListView.separated(
              padding: EdgeInsets.zero,
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              itemBuilder: (context, index) {
                return BottomTile(
                  title: tiles[index]['title'],
                  iconPath: tiles[index]['iconPath'],
                  iconWidth: tiles[index]['iconWidth'],
                  iconHeight: tiles[index]['iconHeight'],
                  onTap: tiles[index]['onTap'],
                );
              },
              separatorBuilder: (context, index) => const Divider(
                height: 1,
                color: Color.fromRGBO(105, 121, 248, 1),
              ),
              itemCount: tiles.length,
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(200, 0, 200, 10),
              child: Divider(
                height: 1,
                color: Color.fromRGBO(105, 121, 248, 1),
              ),
            ),
            GestureDetector(
              onTap: () {
                profileBloc.add(ClickExitButton());
              },
              child: SizedBox(
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    SvgPicture.asset(
                      'lib/assets/icons/logout.svg',
                      width: 18,
                      height: 18,
                      colorFilter: ColorFilter.mode(
                          Color.fromRGBO(153, 153, 153, 1), BlendMode.srcIn),
                    ),
                    SizedBox(width: 5),
                    Text(
                      'Выход',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w300,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
