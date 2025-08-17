import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:mobile_app3/features/common/widgets/custom_nocolor_button.dart';
import 'package:mobile_app3/features/menu/map_menu/bloc/map_menu_bloc.dart';
import 'package:mobile_app3/features/menu/map_settings/widgets/graphic_square.dart';
import 'package:mobile_app3/features/menu/map_settings/widgets/save_checkbox.dart';
import 'package:mobile_app3/features/menu/map_settings/widgets/side_settings.dart';

class MapSettingsScreen extends StatefulWidget {
  const MapSettingsScreen({super.key});

  @override
  State<MapSettingsScreen> createState() => _MapSettingsScreenState();
}

class _MapSettingsScreenState extends State<MapSettingsScreen> {
  final _mapMenuBloc = MapMenuBloc();
  final TextEditingController areaController = TextEditingController();
  final List<TextEditingController> sideControllers =
      List.generate(4, (_) => TextEditingController());

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MapMenuBloc, MapMenuState>(
      bloc: _mapMenuBloc,
      builder: (context, state) {
        return Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                height: 5,
                width: 60,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(3),
                  color: Color.fromRGBO(189, 189, 189, 1),
                ),
              ),
              SizedBox(height: 10),
              Text(
                'Введите площадь дома, если дом более 1 этажа, в таком случае введите площадь исключительно 1 этажа',
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.w300),
              ),
              const SizedBox(height: 12),
              Opacity(
                opacity: state.isAdvancedSettingsChecked ? 0.5 : 1.0,
                child: AbsorbPointer(
                  absorbing: state.isAdvancedSettingsChecked,
                  child: Row(
                    children: [
                      SizedBox(
                        width: 80,
                        child: TextField(
                          controller: areaController,
                          decoration: InputDecoration(
                            hintText: 'S КВ.М',
                            border: OutlineInputBorder(),
                            focusedBorder: OutlineInputBorder(),
                            contentPadding: const EdgeInsets.symmetric(
                                horizontal: 8, vertical: 4),
                          ),
                          keyboardType: TextInputType.number,
                        ),
                      ),
                      const SizedBox(width: 20),
                      SaveCheckbox(
                        isClicked: state.isSaveFirstSettingsClicked,
                        onTap: () {
                          _mapMenuBloc.add(SaveFirstSettingsClicked());
                        },
                        isCenter: false,
                      ),
                    ],
                  ),
                ),
              ),
              Container(
                height: 60,
                padding: EdgeInsets.all(10),
                child: Row(
                  children: [
                    GestureDetector(
                        onTap: () {
                          _mapMenuBloc.add(AdvancedSetingsChecked());
                        },
                        child: state.isAdvancedSettingsChecked
                            ? SvgPicture.asset(
                                'lib/assets/icons/checkbox_on.svg',
                                width: 36,
                                height: 36,
                              )
                            : Container(
                                margin: const EdgeInsets.only(right: 5),
                                padding: const EdgeInsets.only(top: 4, left: 7),
                                child: SvgPicture.asset(
                                  'lib/assets/icons/checkbox_off.svg',
                                  width: 24,
                                  height: 24,
                                ),
                              )),
                    Text('Расширенные настройки площади'),
                  ],
                ),
              ),
              Opacity(
                opacity: !state.isAdvancedSettingsChecked ? 0.5 : 1.0,
                child: AbsorbPointer(
                  absorbing: !state.isAdvancedSettingsChecked,
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          GraphicSquare(),
                          SizedBox(width: 20),
                          SaveCheckbox(
                              isClicked: state.isSaveSecondSettingsClicked,
                              onTap: () {
                                _mapMenuBloc.add(SaveSecondSettingsClicked());
                              },
                              isCenter: true)
                        ],
                      ),
                      const SizedBox(height: 12),
                      SideSettings(
                        sideControllers: sideControllers,
                        isNotificationShowed: state.isNotificationShowed,
                        mapMenuBloc: _mapMenuBloc,
                      ),
                      const SizedBox(height: 12),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 10),
              CustomNocolorButton(
                onTap: () {
                  Navigator.of(context).pop;
                },
                text: 'применить',
              ),
            ],
          ),
        );
      },
    );
  }
}
