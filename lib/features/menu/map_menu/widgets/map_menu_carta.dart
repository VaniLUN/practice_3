import 'package:flutter/material.dart';

class MapMenuCarta extends StatelessWidget {
  const MapMenuCarta({super.key});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: InteractiveViewer(
        maxScale: 5.0,
        minScale: 1,
        child: Image.asset(
          'lib/assets/images/map.png',
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}
