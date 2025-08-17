import 'package:flutter/material.dart';

class ProfileAvatar extends StatelessWidget {
  const ProfileAvatar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Color.fromRGBO(50, 50, 71, 0.06),
            offset: Offset(0, 4),
            blurRadius: 8,
          ),
          BoxShadow(
            color: Color.fromRGBO(50, 50, 71, 0.08),
            offset: Offset(0, 4),
            blurRadius: 4,
          ),
        ],
      ),
      child: CircleAvatar(
        radius: 42,
        backgroundColor: Colors.white,
        child: CircleAvatar(
          radius: 40,
          backgroundImage:
              AssetImage('lib/assets/images/profile_photo_user.jpg'),
        ),
      ),
    );
  }
}
