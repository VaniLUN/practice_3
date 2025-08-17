import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:mobile_app3/features/login_signup/success_page/bloc/success_page_bloc.dart';

class SuccessPageScreen extends StatefulWidget {
  const SuccessPageScreen({super.key});

  @override
  State<SuccessPageScreen> createState() => _SuccessPageScreenState();
}

class _SuccessPageScreenState extends State<SuccessPageScreen> {
  final _successBloc = SuccessPageBloc();

  @override
  void initState() {
    _successBloc.add(ShowSuccessPage());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<SuccessPageBloc, SuccessPageState>(
      bloc: _successBloc,
      listener: (context, state) {
        if (state.isPageShowed == false) {
          Navigator.of(context)
              .pushNamedAndRemoveUntil('/menu', (route) => false);
        }
      },
      child: Scaffold(
        body: Container(
          height: double.infinity,
          color: Color.fromRGBO(105, 121, 248, 1),
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SvgPicture.asset(
                  'lib/assets/icons/check_circle.svg',
                  width: 114.28573608398438,
                  height: 114.28573608398438,
                  colorFilter: ColorFilter.mode(
                      Color.fromRGBO(255, 255, 255, 1), BlendMode.srcIn),
                ),
                SizedBox(height: 20),
                Text(
                  'Верификация пройдена!',
                  style: TextStyle(
                    color: Color.fromRGBO(255, 255, 255, 1),
                    fontSize: 26,
                    fontWeight: FontWeight.w300,
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
