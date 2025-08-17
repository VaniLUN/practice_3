import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mobile_app3/features/common/widgets/back_arrow_bar.dart';
import 'package:mobile_app3/features/common/widgets/custom_loading_indicator.dart';
import 'package:mobile_app3/features/common/widgets/custom_noicon_button.dart';
import 'package:mobile_app3/features/common/widgets/notification_container.dart';
import 'package:mobile_app3/features/menu/profile_settings/profile_change_password/bloc/profile_change_bloc.dart';
import 'package:mobile_app3/features/menu/profile_settings/profile_change_password/widgets/change_textfields.dart';
import 'package:mobile_app3/features/repositories/profile_page_rep.dart';

class ProfileChangePasswordScreen extends StatefulWidget {
  const ProfileChangePasswordScreen({super.key});

  @override
  State<ProfileChangePasswordScreen> createState() =>
      _ProfileChangePasswordScreenState();
}

class _ProfileChangePasswordScreenState
    extends State<ProfileChangePasswordScreen> {
  final Map<String, TextEditingController> controllers = {
    'lastPassword': TextEditingController(),
    'newPassword': TextEditingController(),
    'repeatPassword': TextEditingController(),
  };

  final _profileChangeBloc = ProfileChangeBloc(ProfilePageRep());

  @override
  void initState() {
    _profileChangeBloc.add(LoadProfileChange());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<ProfileChangeBloc, ProfileChangeState>(
      bloc: _profileChangeBloc,
      listener: (context, state) {},
      child: Scaffold(
        resizeToAvoidBottomInset: false,
        body: Container(
          height: double.infinity,
          width: double.infinity,
          color: Colors.white,
          child: BlocBuilder<ProfileChangeBloc, ProfileChangeState>(
            bloc: _profileChangeBloc,
            builder: (context, state) {
              if (state is ProfileChangeLoaded) {
                return Stack(
                  children: [
                    Column(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          children: [
                            BackArrowBar(text: 'Изменение пароля'),
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 26, vertical: 10),
                              child: ChangeTextfields(
                                controllers: controllers,
                                errors: state.whichNotFilled,
                              ),
                            ),
                          ],
                        ),
                        Padding(
                          padding: const EdgeInsets.all(26),
                          child: CustomNoiconButton(
                            text: 'Изменить Пароль',
                            onTap: () {
                              _profileChangeBloc
                                  .add(ClickButton(controllers: controllers));
                            },
                            backgroundColor: Color.fromRGBO(105, 121, 248, 1),
                          ),
                        ),
                      ],
                    ),
                    if (state.isLoading) CustomLoadingIndicator(),
                    Positioned(
                      top: 60,
                      left: 26,
                      right: 26,
                      child: Column(
                        children: [
                          state.isFilledNotificationShowed
                              ? Padding(
                                  padding: const EdgeInsets.only(bottom: 10),
                                  child: NotificationContainer(
                                    text: 'Все поля должны быть заполнены',
                                    onTap: () {
                                      _profileChangeBloc
                                          .add(CloseFilledNotification());
                                    },
                                  ),
                                )
                              : SizedBox.shrink(),
                          state.doPasswordEqualNotificationShowed
                              ? Padding(
                                  padding: const EdgeInsets.only(bottom: 10),
                                  child: NotificationContainer(
                                    text: 'Пароли не совпадают',
                                    onTap: () {
                                      _profileChangeBloc
                                          .add(CloseEqualNotification());
                                    },
                                  ),
                                )
                              : SizedBox.shrink(),
                          state.isPasswordWrongNotificationShowed
                              ? Padding(
                                  padding: const EdgeInsets.only(bottom: 10),
                                  child: NotificationContainer(
                                    text: 'Пароль не верный',
                                    onTap: () {
                                      _profileChangeBloc
                                          .add(CloseWrongNotification());
                                    },
                                  ),
                                )
                              : SizedBox.shrink(),
                        ],
                      ),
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
