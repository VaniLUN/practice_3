import 'package:flutter/material.dart';

final theme = ThemeData(
  colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
  fontFamily: 'Inter',
  bottomNavigationBarTheme: BottomNavigationBarThemeData(
    backgroundColor: Color.fromRGBO(0, 0, 0, 0.92),
    selectedItemColor: Color.fromRGBO(105, 121, 248, 1),
    unselectedItemColor: Color.fromARGB(128, 255, 255, 255),
    selectedLabelStyle:
        TextStyle(fontSize: 11, color: Color.fromRGBO(105, 121, 248, 1)),
    unselectedLabelStyle: TextStyle(fontSize: 11),
  ),
  useMaterial3: true,
);
