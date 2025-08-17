import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mobile_app3/features/repositories/models/user.dart';
import 'package:mobile_app3/features/repositories/profile_page_rep.dart';

part 'profile_settings_event.dart';
part 'profile_settings_state.dart';

class ProfileSettingsBloc
    extends Bloc<ProfileSettingsEvent, ProfileSettingsState> {
  ProfileSettingsBloc(this.repository) : super(ProfileSettingsInitial()) {
    on<LoadProfileSettings>((event, emit) async {
      if (state is! ProfileSettingsLoading) {
        emit(ProfileSettingsLoading());
      }
      try {
        final User information = await repository.getInformation();
        emit(ProfileSettingsLoaded(
          firstName: information.firstName,
          secondName: information.lastName,
          birthDate: information.birthDate,
          about: information.about,
        ));
      } catch (e) {
        emit(ProfileSettingsException());
      }
    });
    on<ClickButton>(
      (event, emit) async {
        final fieldsToCheck = ['firstName', 'lastName'];

        final Map<String, bool> errors = Map.fromEntries(
          fieldsToCheck.map(
            (key) => MapEntry(key, event.controllers[key]!.text.trim().isEmpty),
          ),
        );

        final isFilled = !errors.containsValue(true);
        emit((state as ProfileSettingsLoaded).copyWith(
            whichNotFilled: errors,
            isSuccess: isFilled,
            isNotificationShowed: !isFilled));
        if (isFilled) {
          emit((state as ProfileSettingsLoaded).copyWith(isLoading: true));
          await repository.setInformation(User(
            firstName: event.controllers['firstName']!.text,
            lastName: event.controllers['lastName']!.text,
            birthDate: event.controllers['birthDate']!.text,
            about: event.controllers['about']!.text,
          ));
          await Future.delayed(Duration(seconds: 2));
          emit((state as ProfileSettingsLoaded).copyWith(isLoading: false));
        }
      },
    );
    on<CloseNotification>(
      (event, emit) {
        emit((state as ProfileSettingsLoaded)
            .copyWith(isNotificationShowed: false));
      },
    );
  }
  ProfilePageRep repository;
}
