import 'package:flutter/material.dart';
import 'package:mobile_app3/features/menu/main_menu/widgets/grid_card.dart';

class GridImages extends StatelessWidget {
  const GridImages({super.key});

  @override
  Widget build(BuildContext context) {
    return GridView.count(
      crossAxisCount: 3,
      crossAxisSpacing: 12,
      mainAxisSpacing: 12,
      childAspectRatio: 1,
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      padding: EdgeInsets.all(16),
      children: [
        GridCard(imagePath: 'lib/assets/images/story_news_header.jpg'),
        GridCard(imagePath: 'lib/assets/images/news_tad_headr.jpg'),
        GridCard(imagePath: 'lib/assets/images/header_news_tab.jpg'),
      ],
    );
  }
}
