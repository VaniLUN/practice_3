import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mobile_app3/features/repositories/profile_page_rep.dart';

part 'profile_change_event.dart';
part 'profile_change_state.dart';

class ProfileChangeBloc extends Bloc<ProfileChangeEvent, ProfileChangeState> {
  ProfileChangeBloc(this.repository) : super(ProfileChangeInitial()) {
    on<LoadProfileChange>((event, emit) {
      if (state is! ProfileChangeLoading) {
        emit(ProfileChangeLoading());
      }
      emit(ProfileChangeLoaded());
    });
    on<ClickButton>(
      (event, emit) async {
        final Map<String, bool> errors = event.controllers.map(
          (key, controller) => MapEntry(key, controller.text.trim().isEmpty),
        );
        final isFilled = !errors.containsValue(true);
        emit((state as ProfileChangeLoaded).copyWith(
          isFilled: isFilled,
          isFilledNotificationShowed: !isFilled,
          whichNotFilled: errors,
        ));
        if (isFilled) {
          final isPasswordWrong = !(await repository
              .checkPassword(event.controllers['lastPassword']!.text));
          if (!isPasswordWrong) {
            if (event.controllers['newPassword']!.text ==
                event.controllers['repeatPassword']!.text) {
              emit((state as ProfileChangeLoaded).copyWith(
                isFilled: true,
                isLoading: true,
                isFilledNotificationShowed: false,
                doPasswordEqualNotificationShowed: false,
                isPasswordWrongNotificationShowed: false,
                isPasswordWrong: false,
                doPasswordEqual: true,
              ));
              await repository
                  .updatePassword(event.controllers['newPassword']!.text);
              await Future.delayed(Duration(seconds: 2));
              emit((state as ProfileChangeLoaded).copyWith(isLoading: false));
            } else {
              errors['newPassword'] = true;
              errors['repeatPassword'] = true;
              emit((state as ProfileChangeLoaded).copyWith(
                  doPasswordEqual: false,
                  doPasswordEqualNotificationShowed: true,
                  whichNotFilled: errors));
            }
          } else {
            errors['lastPassword'] = true;
            emit((state as ProfileChangeLoaded).copyWith(
              isPasswordWrong: isPasswordWrong,
              isPasswordWrongNotificationShowed: isPasswordWrong,
              whichNotFilled: errors,
            ));
          }
        }
      },
    );
    on<CloseFilledNotification>(
      (event, emit) {
        emit((state as ProfileChangeLoaded)
            .copyWith(isFilledNotificationShowed: false));
      },
    );
    on<CloseEqualNotification>(
      (event, emit) {
        emit((state as ProfileChangeLoaded)
            .copyWith(doPasswordEqualNotificationShowed: false));
      },
    );
    on<CloseWrongNotification>(
      (event, emit) {
        emit((state as ProfileChangeLoaded)
            .copyWith(isPasswordWrongNotificationShowed: false));
      },
    );
  }
  final ProfilePageRep repository;
}
