import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:mobile_app3/features/login_signup/signup_page/bloc/signup_page_bloc.dart';

class AcceptCheckbox extends StatelessWidget {
  const AcceptCheckbox({super.key, required this.sugnupPageBloc});

  final SignupPageBloc sugnupPageBloc;

  @override
  Widget build(BuildContext context) {
    bool isChecked = false;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        GestureDetector(
          onTap: () {
            isChecked = !isChecked;
            sugnupPageBloc.add(IsCheckedEvent(isChecked: isChecked));
          },
          child: BlocBuilder<SignupPageBloc, SignupPageState>(
            bloc: sugnupPageBloc,
            builder: (context, state) {
              if (state.isChecked) {
                return SvgPicture.asset(
                  'lib/assets/icons/checkbox_on.svg',
                  width: 36,
                  height: 36,
                );
              } else {
                return Container(
                  margin: const EdgeInsets.only(right: 5),
                  padding: const EdgeInsets.only(top: 4, left: 7),
                  child: SvgPicture.asset(
                    'lib/assets/icons/checkbox_off.svg',
                    width: 24,
                    height: 24,
                  ),
                );
              }
            },
          ),
          // ? SvgPicture.asset(
          //     'lib/assets/icons/checkbox_on.svg',
          //     width: 36,
          //     height: 36,
          //   )
          // : Container(
          //     margin: const EdgeInsets.only(right: 5),
          //     padding: const EdgeInsets.only(top: 4, left: 7),
          //     child: SvgPicture.asset(
          //       'lib/assets/icons/checkbox_off.svg',
          //       width: 24,
          //       height: 24,
          //     ),
          //   ),
        ),
        SizedBox(
          width: 10,
        ),
        Expanded(
          child: RichText(
            text: TextSpan(
              style: const TextStyle(color: Color.fromRGBO(142, 138, 138, 1)),
              children: [
                const TextSpan(
                    text:
                        'Я согласен на обработку своих персональных данных и принимаю условия ',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                    )),
                TextSpan(
                  text: 'Политики конфиденциальности',
                  style: const TextStyle(color: Colors.blue),
                  recognizer: TapGestureRecognizer()
                    ..onTap = () {
                      Navigator.of(context).pushNamed('/privacy');
                    },
                ),
                const TextSpan(text: ' и '),
                TextSpan(
                  text: 'Пользовательского соглашения',
                  style: const TextStyle(color: Colors.blue),
                  recognizer: TapGestureRecognizer()
                    ..onTap = () {
                      Navigator.of(context).pushNamed('/privacy');
                    },
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
