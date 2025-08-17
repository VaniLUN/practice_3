import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mobile_app3/features/repositories/models/user.dart';
import 'package:mobile_app3/features/repositories/signup_page_rep.dart';

part 'signup_page_event.dart';
part 'signup_page_state.dart';

class SignupPageBloc extends Bloc<SignupPageEvent, SignupPageState> {
  SignupPageBloc(this.repository) : super(const SignupPageState()) {
    on<IsCheckedEvent>((event, emit) {
      emit(state.copyWith(isChecked: event.isChecked));
    });

    on<IsFilledEvent>((event, emit) async {
      final Map<String, bool> errors = event.controllers.map(
        (key, controller) => MapEntry(key, controller.text.trim().isEmpty),
      );

      final isFilled = !errors.containsValue(true);
      final isNotificationShoved = !isFilled;
      bool arePasswordsEqu = true;
      final bool doesEmailExist =
          await repository.emailExists(event.controllers['email']!.text);
      if (event.controllers['password']!.text !=
          event.controllers['confirmPassword']!.text) {
        arePasswordsEqu = false;

        errors['password'] = true;
        errors['confirmPassword'] = true;
      }
      if (doesEmailExist) {
        errors['email'] = true;
      }
      final isPasswordNotificationShoved = !arePasswordsEqu;
      emit(state.copyWith(
        isFilled: isFilled,
        whichNotFilled: errors,
        isNotificationShowed: isNotificationShoved,
        arePasswordsEqu: arePasswordsEqu,
        isPassportNotificationShowed: isPasswordNotificationShoved,
      ));
      if (isFilled) {
        if (!doesEmailExist && arePasswordsEqu) {
          repository.userSignup(User(
            firstName: event.controllers['firstName']!.text,
            lastName: event.controllers['lastName']!.text,
            email: event.controllers['email']!.text,
            password: event.controllers['password']!.text,
          ));
          emit(state.copyWith(
            isSuccess: true,
          ));
        } else {
          emit(state.copyWith(
              doesEmailExist: doesEmailExist,
              isEmailNotificationShowed: doesEmailExist));
        }
      }
    });
    on<CloseNotification>((event, emit) {
      emit(state.copyWith(isNotificationShowed: false));
    });
    on<ClosePasswordNotification>((event, emit) {
      emit(state.copyWith(isPassportNotificationShowed: false));
    });
    on<CloseEmailNotification>(
      (event, emit) {
        emit(state.copyWith(isEmailNotificationShowed: false));
      },
    );
    // on<ArePasswordsEqu>(
    //   (event, emit) {
    //     if (event.controllers['password'].text !=
    //         event.controllers['confirmPassword'].text) {}
    //   },
    // );
  }
  SignupPageRep repository;
}
