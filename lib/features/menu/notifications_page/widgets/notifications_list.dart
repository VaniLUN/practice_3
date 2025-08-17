import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class NotificationsList extends StatelessWidget {
  const NotificationsList({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(color: Colors.white, boxShadow: [
        BoxShadow(
          color: Color.fromRGBO(0, 0, 0, 0.1),
          blurRadius: 10,
          offset: Offset(0, 10),
        ),
      ]),
      child: ListView.separated(
        shrinkWrap: true,
        padding: EdgeInsets.zero,
        itemBuilder: (context, index) {
          return ListTile(
            contentPadding: EdgeInsets.symmetric(vertical: 8, horizontal: 16),
            title: Text(
              'Уведомление 1',
              style: TextStyle(fontSize: 13),
            ),
            leading: SvgPicture.asset(
              'lib/assets/icons/notifications_bell.svg',
              width: 24,
              height: 24,
              colorFilter: ColorFilter.mode(
                Color.fromRGBO(153, 153, 153, 1),
                BlendMode.srcIn,
              ),
            ),
            trailing: SvgPicture.asset(
              'lib/assets/icons/exit.svg',
              width: 24,
              height: 24,
              colorFilter: ColorFilter.mode(
                Color.fromRGBO(153, 153, 153, 1),
                BlendMode.srcIn,
              ),
            ),
          );
        },
        separatorBuilder: (context, index) {
          return const Divider(
            color: Color.fromARGB(255, 203, 203, 203),
            height: 1,
          );
        },
        itemCount: 5,
      ),
    );
  }
}
