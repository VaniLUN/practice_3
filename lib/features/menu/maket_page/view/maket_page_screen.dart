import 'package:flutter/material.dart';
import 'package:mobile_app3/features/common/widgets/back_arrow_bar.dart';
import 'package:mobile_app3/features/menu/maket_page/widgets/maket_bottom_sheet.dart';

class MaketPageScreen extends StatelessWidget {
  const MaketPageScreen({super.key, required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Column(
      children: [
        BackArrowBar(text: text),
        Expanded(
          child: Stack(
            children: [
              Image.asset(
                'lib/assets/images/maket_image.png',
                fit: BoxFit.cover,
              ),
              Positioned(
                bottom: 0,
                right: 0,
                left: 0,
                child: MaketBottomSheet(),
              ),
            ],
          ),
        ),
      ],
    ));
  }
}
