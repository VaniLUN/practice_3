import 'package:flutter/material.dart';
import 'package:mobile_app3/features/menu/map_menu/widgets/map_menu_bar.dart';
import 'package:mobile_app3/features/menu/map_menu/widgets/map_menu_carta.dart';

class MapMenuScreen extends StatefulWidget {
  const MapMenuScreen({super.key});

  @override
  State<MapMenuScreen> createState() => _MapMenuScreenState();
}

class _MapMenuScreenState extends State<MapMenuScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          MapMenuBar(),
          MapMenuCarta(),
        ],
      ),
    );
  }
}
