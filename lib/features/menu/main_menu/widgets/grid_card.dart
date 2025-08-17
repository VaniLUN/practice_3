import 'package:flutter/material.dart';

class GridCard extends StatelessWidget {
  const GridCard({super.key, required this.imagePath});

  final String imagePath;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(10),
      child: Image.asset(
        imagePath,
        fit: BoxFit.cover,
        width: 120,
        height: 120,
      ),
    );
  }
}
