part of 'map_menu_bloc.dart';

sealed class MapMenuEvent {
  const MapMenuEvent();
}

class AdvancedSetingsChecked extends MapMenuEvent {}

class SaveFirstSettingsClicked extends MapMenuEvent {}

class SaveSecondSettingsClicked extends MapMenuEvent {}

class HelpClicked extends MapMenuEvent {
  final int number;

  const HelpClicked({required this.number});
}
