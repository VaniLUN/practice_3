import 'package:flutter/material.dart';
import 'package:mobile_app3/features/common/widgets/back_arrow_bar.dart';
import 'package:mobile_app3/features/menu/notifications_page/widgets/notifications_list.dart';

class NotificationsPageScreen extends StatelessWidget {
  const NotificationsPageScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        color: Colors.white,
        child: Center(
            child: Column(
          children: [
            BackArrowBar(text: 'Уведомления'),
            const Divider(
              color: Color.fromRGBO(228, 228, 228, 1),
              height: 1,
            ),
            NotificationsList(),
          ],
        )),
      ),
    );
  }
}
