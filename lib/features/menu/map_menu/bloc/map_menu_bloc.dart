import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'map_menu_event.dart';
part 'map_menu_state.dart';

class MapMenuBloc extends Bloc<MapMenuEvent, MapMenuState> {
  MapMenuBloc() : super(MapMenuState()) {
    on<AdvancedSetingsChecked>(
      (event, emit) async {
        if (state.isAdvancedSettingsChecked == false) {
          emit(state.copyWith(isAdvancedSettingsChecked: true));
          // await Future.delayed(Duration(seconds: 5));
          // emit(state.copyWith(isNotificationShowed: false));
        } else {
          emit(state.copyWith(isAdvancedSettingsChecked: false));
        }
      },
    );
    on<SaveFirstSettingsClicked>(
      (event, emit) {
        if (state.isSaveFirstSettingsClicked == false) {
          emit(state.copyWith(isSaveFirstSettingsClicked: true));
        } else {
          emit(state.copyWith(isSaveFirstSettingsClicked: false));
        }
      },
    );
    on<SaveSecondSettingsClicked>(
      (event, emit) {
        if (state.isSaveSecondSettingsClicked == false) {
          emit(state.copyWith(isSaveSecondSettingsClicked: true));
        } else {
          emit(state.copyWith(isSaveSecondSettingsClicked: false));
        }
      },
    );
    on<HelpClicked>(
      (event, emit) async {
        List<bool> isNotificationShowed = [false, false, false, false];
        if (state.isNotificationShowed[event.number] == false) {
          isNotificationShowed[event.number] = true;
          emit(state.copyWith(isNotificationShowed: isNotificationShowed));
          await Future.delayed(Duration(seconds: 5));
          isNotificationShowed[event.number] = false;
          emit(state.copyWith(isNotificationShowed: isNotificationShowed));
        } else {
          isNotificationShowed[event.number] = false;
          emit(state.copyWith(isNotificationShowed: isNotificationShowed));
        }
      },
    );
  }
}
