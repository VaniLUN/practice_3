// ignore_for_file: public_member_api_docs, sort_constructors_first
part of 'map_menu_bloc.dart';

class MapMenuState extends Equatable {
  const MapMenuState({
    this.isAdvancedSettingsChecked = false,
    this.isSaveFirstSettingsClicked = false,
    this.isSaveSecondSettingsClicked = false,
    this.isNotificationShowed = const [false, false, false, false],
  });

  final bool isAdvancedSettingsChecked;
  final bool isSaveFirstSettingsClicked;
  final bool isSaveSecondSettingsClicked;
  final List<bool> isNotificationShowed;

  MapMenuState copyWith({
    bool? isAdvancedSettingsChecked,
    bool? isSaveFirstSettingsClicked,
    bool? isSaveSecondSettingsClicked,
    List<bool>? isNotificationShowed,
  }) {
    return MapMenuState(
      isAdvancedSettingsChecked:
          isAdvancedSettingsChecked ?? this.isAdvancedSettingsChecked,
      isSaveFirstSettingsClicked:
          isSaveFirstSettingsClicked ?? this.isSaveFirstSettingsClicked,
      isSaveSecondSettingsClicked:
          isSaveSecondSettingsClicked ?? this.isSaveSecondSettingsClicked,
      isNotificationShowed: isNotificationShowed ?? this.isNotificationShowed,
    );
  }

  @override
  List<Object?> get props => [
        isAdvancedSettingsChecked,
        isNotificationShowed,
        isSaveFirstSettingsClicked,
        isSaveSecondSettingsClicked,
      ];
}
