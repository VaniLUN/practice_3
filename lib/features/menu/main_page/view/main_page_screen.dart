import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:mobile_app3/features/menu/main_menu/view/main_menu_screen.dart';
import 'package:mobile_app3/features/menu/makets_menu/makets_menu.dart';
import 'package:mobile_app3/features/menu/profile_menu/profile_menu.dart';

class MainPageScreen extends StatefulWidget {
  const MainPageScreen({super.key});

  @override
  State<MainPageScreen> createState() => _MainPageScreenState();
}

class _MainPageScreenState extends State<MainPageScreen> {
  int _selectedIndex = 0;

  List<Widget> pages = [
    MainMenuScreen(),
    Center(child: Text('Cart Page')),
    MaketsMenuScreen(),
    ProfileMenuScreen()
  ];

  void _onItemTapped(int index) {
    if (index == 1) {
      Navigator.of(context).pushNamed(
        '/map',
      );
    } else {
      setState(() {
        _selectedIndex = index;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          color: Color.fromRGBO(255, 255, 255, 1),
        ),
        child: pages[_selectedIndex],
      ),
      bottomNavigationBar: Container(
        height: 67.9518051147461,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(15),
            topRight: Radius.circular(15),
          ),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(15),
            topRight: Radius.circular(15),
          ),
          child: BottomNavigationBar(
            currentIndex: _selectedIndex,
            onTap: _onItemTapped,
            items: [
              BottomNavigationBarItem(
                icon: SvgPicture.asset(
                  'lib/assets/icons/house.svg',
                  width: 20,
                  height: 22,
                ),
                label: 'Главная',
              ),
              BottomNavigationBarItem(
                icon: SvgPicture.asset(
                  'lib/assets/icons/map.svg',
                  width: 20,
                  height: 22,
                ),
                label: 'Карта',
              ),
              BottomNavigationBarItem(
                icon: SvgPicture.asset(
                  'lib/assets/icons/maket.svg',
                  width: 20,
                  height: 22,
                ),
                label: 'Макеты',
              ),
              BottomNavigationBarItem(
                icon: SvgPicture.asset(
                  'lib/assets/icons/user.svg',
                  width: 20,
                  height: 22,
                  colorFilter: ColorFilter.mode(
                    const Color.fromARGB(128, 255, 255, 255),
                    BlendMode.srcIn,
                  ),
                ),
                label: 'Профиль',
              ),
            ],
            type: BottomNavigationBarType.fixed,
          ),
        ),
      ),
    );
  }
}
