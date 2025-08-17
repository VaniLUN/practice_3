import 'package:flutter/material.dart';
import 'package:mobile_app3/features/common/widgets/back_arrow_bar.dart';
import 'package:mobile_app3/features/common/widgets/custom_noicon_button.dart';
import 'package:mobile_app3/features/common/widgets/custom_textfield.dart';
import 'package:mobile_app3/features/login_signup/reset_password_page/widgets/reset_title.dart';

class ResetPasswordPageScreen extends StatefulWidget {
  const ResetPasswordPageScreen({super.key});

  @override
  State<ResetPasswordPageScreen> createState() =>
      _ResetPasswordPageScreenState();
}

class _ResetPasswordPageScreenState extends State<ResetPasswordPageScreen> {
  final TextEditingController controller = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: Container(
        decoration: BoxDecoration(
          color: Color.fromRGBO(255, 255, 255, 1),
        ),
        child: Column(
          children: [
            BackArrowBar(text: 'Восстановление пароля'),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: ResetTitle(),
            ),
            SizedBox(height: 30),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 26),
              child: Column(
                children: [
                  CustomTextfield(
                      controller: controller, hintText: 'Ваша почта'),
                  SizedBox(height: 25),
                  CustomNoiconButton(
                    text: 'отправить письмо',
                    onTap: () {},
                    backgroundColor: Color.fromRGBO(105, 121, 248, 1),
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
