import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mobile_app3/features/common/widgets/back_arrow_bar.dart';
import 'package:mobile_app3/features/common/widgets/custom_loading_indicator.dart';
import 'package:mobile_app3/features/common/widgets/custom_noicon_button.dart';
import 'package:mobile_app3/features/common/widgets/custom_textfield.dart';
import 'package:mobile_app3/features/common/widgets/notification_container.dart';
import 'package:mobile_app3/features/menu/profile_settings/profile_remove/bloc/profile_remove_bloc.dart';
import 'package:mobile_app3/features/menu/profile_settings/profile_remove/widgets/icon_subtitle.dart';
import 'package:mobile_app3/features/menu/profile_settings/profile_remove/widgets/remove_checkbox.dart';
import 'package:mobile_app3/features/repositories/profile_page_rep.dart';

class ProfileRemoveScreen extends StatefulWidget {
  const ProfileRemoveScreen({super.key});

  @override
  State<ProfileRemoveScreen> createState() => _ProfileRemoveScreenState();
}

class _ProfileRemoveScreenState extends State<ProfileRemoveScreen> {
  final Map<String, TextEditingController> controllers = {
    'password': TextEditingController(),
  };
  final _profileRemoveBloc = ProfileRemoveBloc(ProfilePageRep());

  @override
  void initState() {
    _profileRemoveBloc.add(LoadProfileRemove());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<ProfileRemoveBloc, ProfileRemoveState>(
      bloc: _profileRemoveBloc,
      listener: (context, state) {
        if (state is ProfileRemoveLoaded) {
          if (state.isSuccess) {
            Navigator.of(context)
                .pushNamedAndRemoveUntil('/auth', (route) => false);
          }
        }
      },
      child: Scaffold(
        resizeToAvoidBottomInset: false,
        body: Container(
          height: double.infinity,
          color: Colors.white,
          child: BlocBuilder<ProfileRemoveBloc, ProfileRemoveState>(
            bloc: _profileRemoveBloc,
            builder: (context, state) {
              if (state is ProfileRemoveLoaded) {
                return Stack(
                  children: [
                    Column(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          children: [
                            BackArrowBar(text: 'Удаление аккаунта'),
                            SizedBox(height: 70),
                            Padding(
                              padding: const EdgeInsets.all(26),
                              child: Column(
                                children: [
                                  IconSubtitle(),
                                  const SizedBox(height: 16),
                                  CustomTextfield(
                                    controller: controllers['password']!,
                                    hintText: 'Пароль',
                                    obscureText: true,
                                    hasError: state.notFilled,
                                  ),
                                  const SizedBox(height: 16),
                                  RemoveCheckbox(
                                    isChecked: state.isChecked,
                                    onTap: () {
                                      _profileRemoveBloc.add(ClickCheckbox());
                                    },
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        Padding(
                          padding: const EdgeInsets.all(26),
                          child: state.isChecked
                              ? CustomNoiconButton(
                                  text: 'удалить',
                                  onTap: () {
                                    _profileRemoveBloc.add(ClickButton(
                                        controller: controllers['password']!));
                                  },
                                  backgroundColor:
                                      Color.fromRGBO(105, 121, 248, 1),
                                )
                              : CustomNoiconButton(
                                  text: 'удалить',
                                  onTap: () {},
                                  backgroundColor:
                                      Color.fromRGBO(247, 245, 245, 1),
                                ),
                        )
                      ],
                    ),
                    if (state.isLoading) CustomLoadingIndicator(),
                    Positioned(
                      top: 60,
                      left: 26,
                      right: 26,
                      child: state.isNotificationShowed
                          ? Padding(
                              padding: const EdgeInsets.only(bottom: 10),
                              child: NotificationContainer(
                                text: 'Пароль не верный',
                                onTap: () {
                                  _profileRemoveBloc.add(CloseNotification());
                                },
                              ),
                            )
                          : SizedBox.shrink(),
                    ),
                  ],
                );
              }
              return SizedBox.shrink();
            },
          ),
        ),
      ),
    );
  }
}
