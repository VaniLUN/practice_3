import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mobile_app3/features/common/widgets/back_arrow_bar.dart';
import 'package:mobile_app3/features/common/widgets/custom_loading_indicator.dart';
import 'package:mobile_app3/features/common/widgets/custom_noicon_button.dart';
import 'package:mobile_app3/features/common/widgets/notification_container.dart';
import 'package:mobile_app3/features/menu/profile_settings/profile_settings/bloc/profile_settings_bloc.dart';
import 'package:mobile_app3/features/menu/profile_settings/profile_settings/widget/change_avatar.dart';
import 'package:mobile_app3/features/menu/profile_settings/profile_settings/widget/change_bar.dart';
import 'package:mobile_app3/features/menu/profile_settings/profile_settings/widget/change_information.dart';
import 'package:mobile_app3/features/repositories/profile_page_rep.dart';

class ProfileSettingsScreen extends StatefulWidget {
  const ProfileSettingsScreen({super.key});

  @override
  State<ProfileSettingsScreen> createState() => _ProfileSettingsScreenState();
}

class _ProfileSettingsScreenState extends State<ProfileSettingsScreen> {
  final Map<String, TextEditingController> controllers = {
    'firstName': TextEditingController(),
    'lastName': TextEditingController(),
    'birthDate': TextEditingController(),
    'about': TextEditingController(),
  };
  final _profileSettingsBloc = ProfileSettingsBloc(ProfilePageRep());

  @override
  void initState() {
    _profileSettingsBloc.add(LoadProfileSettings());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<ProfileSettingsBloc, ProfileSettingsState>(
      bloc: _profileSettingsBloc,
      listener: (context, state) {
        if (state is ProfileSettingsLoaded) {
          controllers['firstName']!.text = state.firstName;
          controllers['lastName']!.text = state.secondName;
          controllers['birthDate']!.text = state.birthDate;
          controllers['about']!.text = state.about;
        }
      },
      child: Scaffold(
        resizeToAvoidBottomInset: false,
        body: BlocBuilder<ProfileSettingsBloc, ProfileSettingsState>(
          bloc: _profileSettingsBloc,
          builder: (context, state) {
            if (state is ProfileSettingsLoaded) {
              return Stack(
                children: [
                  Container(
                    height: double.infinity,
                    color: Colors.white,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          children: [
                            BackArrowBar(text: 'Редактирование профиля'),
                            Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 8.0),
                              child: ChangeAvatar(),
                            ),
                            Padding(
                              padding: const EdgeInsets.fromLTRB(26, 8, 26, 26),
                              child: Column(
                                children: [
                                  Divider(
                                    height: 1,
                                    color: Color.fromRGBO(228, 228, 228, 1),
                                  ),
                                  SizedBox(height: 18),
                                  ChangeBar(),
                                  SizedBox(
                                    height: 26,
                                  ),
                                  ChangeInformation(
                                    controllers: controllers,
                                    errors: state.whichNotFilled,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        Padding(
                          padding: const EdgeInsets.all(26),
                          child: CustomNoiconButton(
                            text: 'сохранить',
                            onTap: () {
                              _profileSettingsBloc
                                  .add(ClickButton(controllers: controllers));
                            },
                            backgroundColor: Color.fromRGBO(155, 166, 250, 1),
                          ),
                        )
                      ],
                    ),
                  ),
                  if (state.isLoading) CustomLoadingIndicator(),
                  Positioned(
                    top: 60,
                    left: 26,
                    right: 26,
                    child: state.isNotificationShowed
                        ? NotificationContainer(
                            text:
                                'Поля ‘имя” и “фамилия” не могут быть пустыми',
                            onTap: () {
                              _profileSettingsBloc.add(CloseNotification());
                            },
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
    );
  }
}
