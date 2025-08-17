import 'package:mobile_app3/features/menu/repositories/data/news_list.dart';
import 'package:mobile_app3/features/menu/repositories/models/main_menu_list_model.dart';

class MainMenuRep {
  List<MainMenuListModel> getMainMenuList() {
    final data = newsList;
    return data.map((item) {
      return MainMenuListModel(
        id: item['id'] as String,
        title: item['title'] as String,
        imagePath: item['imagePath'] as String,
        description: item['description'] as String,
      );
    }).toList();
  }
}
