import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:mobile_app3/features/menu/profile_menu/bloc/profile_menu_bloc.dart';
import 'package:mobile_app3/features/menu/profile_menu/widgets/profile_avatar.dart';
import 'package:mobile_app3/features/menu/profile_menu/widgets/profile_images.dart';
import 'package:mobile_app3/features/menu/profile_menu/widgets/profile_title.dart';
import 'package:mobile_app3/features/menu/profile_menu/widgets/settings_bottom_sheet.dart';
import 'package:mobile_app3/features/menu/profile_menu/widgets/subscribe_panel.dart';
import 'package:mobile_app3/features/repositories/profile_page_rep.dart';

class ProfileMenuScreen extends StatefulWidget {
  const ProfileMenuScreen({super.key});

  @override
  State<ProfileMenuScreen> createState() => _ProfileMenuScreenState();
}

class _ProfileMenuScreenState extends State<ProfileMenuScreen> {
  final _profileBloc = ProfileMenuBloc(ProfilePageRep());
  @override
  void initState() {
    _profileBloc.add(LoadProfile());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<ProfileMenuBloc, ProfileMenuState>(
      bloc: _profileBloc,
      listener: (context, state) {
        if (state.isExitButtonClicked) {
          Navigator.of(context)
              .pushNamedAndRemoveUntil('/auth', (route) => false);
        }
      },
      child: BlocBuilder<ProfileMenuBloc, ProfileMenuState>(
        bloc: _profileBloc,
        builder: (context, state) {
          return Scaffold(
              body: SingleChildScrollView(
                  child: Stack(
            children: [
              Column(
                children: [
                  Image.asset(
                    'lib/assets/images/fon_profile_user.jpg',
                    fit: BoxFit.cover,
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 4),
                    child: Align(
                      alignment: Alignment(0.2, 0),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          ProfileTitle(
                            title: '${state.firstName} ${state.secondName}',
                            subTitle: state.birthDate,
                            secondSubTitle: state.about,
                          ),
                          Padding(
                            padding: const EdgeInsets.all(26),
                            child: Column(
                              children: [
                                SubscribePanel(
                                  onTap: () {
                                    _profileBloc.add(ClickSubscribeButton());
                                  },
                                  state: state,
                                ),
                                SizedBox(height: 5),
                                ProfileImages(),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              Positioned(
                top: 300,
                left: 26.67,
                child: ProfileAvatar(),
              ),
              Positioned(
                top: 55,
                right: 15,
                child: IconButton(
                  onPressed: () {
                    showModalBottomSheet(
                      context: context,
                      shape: RoundedRectangleBorder(
                        borderRadius:
                            BorderRadius.vertical(top: Radius.circular(34)),
                      ),
                      builder: (context) {
                        return SettingsBottomSheet(
                          profileBloc: _profileBloc,
                        );
                      },
                    );
                  },
                  icon: SvgPicture.asset(
                    'lib/assets/icons/settings.svg',
                    height: 22,
                    width: 22,
                  ),
                ),
              ),
            ],
          )));
        },
      ),
    );
  }
}
