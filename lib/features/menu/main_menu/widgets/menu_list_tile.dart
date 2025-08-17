import 'package:flutter/material.dart';

import '../../repositories/models/main_menu_list_model.dart';

class MenuListTile extends StatelessWidget {
  const MenuListTile({super.key, required this.mainMenuTile});

  final MainMenuListModel mainMenuTile;

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 50 / 55,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final width = constraints.maxWidth;
          final height = constraints.maxHeight;
          return Container(
            //height: 400,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10),
              boxShadow: [
                BoxShadow(
                  color: Color.fromRGBO(50, 50, 71, 0.08),
                  spreadRadius: 0,
                  blurRadius: 32,
                  offset: const Offset(0, 24),
                ),
              ],
            ),
            child: Column(
              children: [
                SizedBox(
                  height: height * 0.75,
                  child: Stack(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(10),
                          topRight: Radius.circular(10),
                        ),
                        child: Image.asset(
                          mainMenuTile.imagePath,
                          fit: BoxFit.cover,
                          width: double.infinity,
                          height: height * 0.75,
                        ),
                      ),
                      Container(
                        decoration: BoxDecoration(
                          color: Color.fromRGBO(0, 0, 0, 0.2),
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(10),
                            topRight: Radius.circular(10),
                          ),
                        ),
                      ),
                      Positioned(
                        bottom: 0,
                        left: 10,
                        right: 10,
                        child: Padding(
                          padding: const EdgeInsets.only(right: 50),
                          child: Text(
                            mainMenuTile.title,
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              letterSpacing: 0.5,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(10, 15, 10, 20),
                    child: Text(
                      mainMenuTile.description,
                      style: TextStyle(
                        color: Color.fromRGBO(0, 0, 0, 1),
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 0.5,
                      ),
                      maxLines: 5,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
