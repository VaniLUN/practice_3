import 'package:flutter/material.dart';

class GraphicSquare extends StatelessWidget {
  const GraphicSquare({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 100,
      height: 69,
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(6),
          color: Color.fromRGBO(247, 245, 245, 1)),
      child: Center(
        child: Container(
          width: 58,
          height: 47,
          decoration: BoxDecoration(
            border: Border(
              top: BorderSide(color: Color.fromRGBO(255, 0, 0, 1), width: 1),
              bottom:
                  BorderSide(color: Color.fromRGBO(0, 25, 255, 1), width: 1),
              left: BorderSide(color: Color.fromRGBO(255, 0, 214, 1), width: 1),
              right:
                  BorderSide(color: Color.fromRGBO(116, 255, 104, 1), width: 1),
            ),
          ),
        ),
      ),
    );
  }
}
