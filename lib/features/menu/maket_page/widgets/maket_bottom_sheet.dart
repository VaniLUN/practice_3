import 'package:flutter/material.dart';
import 'package:mobile_app3/features/common/widgets/custom_nocolor_button.dart';

class MaketBottomSheet extends StatelessWidget {
  const MaketBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      //height: 500,
      padding: EdgeInsets.all(10),
      color: Colors.white,
      child: Column(
        children: [
          Container(
            width: double.infinity,
            padding: EdgeInsets.all(10),
            decoration: BoxDecoration(
                color: Color.fromRGBO(105, 121, 248, 1),
                borderRadius: BorderRadius.circular(15)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Дата создания макета: 18.08.2023',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w300,
                    color: Color.fromRGBO(255, 255, 255, 1),
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  'Проблемы: Невозможно разместить участок в данном месте исходя от 11.1 статьи Кадастрового кодекса РФ',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w300,
                    color: Color.fromRGBO(255, 255, 255, 1),
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  'Место: Россия, Чувашская Республика, г.Чебоксары Приволжский больвар.',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w300,
                    color: Color.fromRGBO(255, 255, 255, 1),
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  'Кадастровый номер: 3249994у59',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w300,
                    color: Color.fromRGBO(255, 255, 255, 1),
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  'Параметры участка: общая площадь 391 квадратный метр',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w300,
                    color: Color.fromRGBO(255, 255, 255, 1),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          CustomNocolorButton(onTap: () {}, text: 'продолжить редактирование'),
        ],
      ),
    );
  }
}
