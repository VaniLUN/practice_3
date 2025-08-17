import 'package:flutter/material.dart';
import 'package:mobile_app3/features/login_signup/privacy_page/widgets/privacy_bar.dart';
import 'package:mobile_app3/features/login_signup/privacy_page/widgets/privacy_text.dart';

class PrivacyPageScreen extends StatelessWidget {
  const PrivacyPageScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        height: double.infinity,
        decoration: BoxDecoration(
          color: Colors.white,
        ),
        child: SingleChildScrollView(
          child: Column(
            children: [
              PrivacyBar(),
              Padding(
                padding: const EdgeInsets.all(20),
                child: PrivacyText(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
