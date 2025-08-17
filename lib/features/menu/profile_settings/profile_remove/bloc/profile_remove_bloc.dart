import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mobile_app3/features/repositories/profile_page_rep.dart';

part 'profile_remove_event.dart';
part 'profile_remove_state.dart';

class ProfileRemoveBloc extends Bloc<ProfileRemoveEvent, ProfileRemoveState> {
  ProfileRemoveBloc(this.repository) : super(ProfileRemoveInitial()) {
    on<LoadProfileRemove>((event, emit) {
      if (state is! ProfileRemoveLoading) {
        emit(ProfileRemoveLoading());
      }
      emit(ProfileRemoveLoaded());
    });
    on<ClickCheckbox>(
      (event, emit) {
        if ((state as ProfileRemoveLoaded).isChecked == true) {
          emit((state as ProfileRemoveLoaded).copyWith(isChecked: false));
        } else {
          emit((state as ProfileRemoveLoaded).copyWith(isChecked: true));
        }
      },
    );
    on<ClickButton>(
      (event, emit) async {
        final bool error = event.controller.text.trim().isEmpty;
        final bool isFilled = !error;

        emit((state as ProfileRemoveLoaded).copyWith(
            notFilled: error, isFilled: isFilled, isNotificationShowed: error));

        if (await repository.checkPassword(event.controller.text) &&
            (state as ProfileRemoveLoaded).isFilled) {
          emit((state as ProfileRemoveLoaded).copyWith(isLoading: true));
          await Future.delayed(Duration(seconds: 2));
          await repository.deleteAccount();
          emit((state as ProfileRemoveLoaded)
              .copyWith(isSuccess: true, isLoading: false));
        } else {
          emit((state as ProfileRemoveLoaded)
              .copyWith(notFilled: true, isNotificationShowed: true));
        }
      },
    );
    on<CloseNotification>(
      (event, emit) {
        emit((state as ProfileRemoveLoaded)
            .copyWith(isNotificationShowed: false));
      },
    );
  }
  ProfilePageRep repository;
}
