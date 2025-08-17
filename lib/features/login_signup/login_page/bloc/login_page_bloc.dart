import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mobile_app3/features/repositories/login_page_rep.dart';

part 'login_page_state.dart';
part 'login_page_event.dart';

class LoginPageBloc extends Bloc<LoginPageEvent, LoginPageState> {
  LoginPageBloc(this.repository) : super(LoginPageState()) {
    on<ClickButton>((event, emit) async {
      final Map<String, bool> errors = event.controllers.map(
        (key, controller) => MapEntry(key, controller.text.trim().isEmpty),
      );
      final isFilled = !errors.containsValue(true);
      final isNotificationShowed = !isFilled;

      if (isFilled) {
        if (!(await repository.emailExists(event.controllers['email']!.text))) {
          errors['email'] = true;
          errors['password'] = true;
          emit(state.copyWith(
            doesEmailExist: false,
            whichNotFilled: errors,
            isCorrectNotificationShowed: true,
          ));
        } else {
          final bool isSuccess = await repository.userLogin(
              event.controllers['email']!.text,
              event.controllers['password']!.text);
          if (isSuccess) {
            emit(state.copyWith(
              isSuccess: isSuccess,
            ));
          } else {
            errors['email'] = true;
            errors['password'] = true;
            emit(state.copyWith(
              isCorrectNotificationShowed: true,
              whichNotFilled: errors,
            ));
          }
        }
      } else {
        emit(state.copyWith(isNotificationShowed: isNotificationShowed));
      }
    });
    on<CloseNotification>((event, emit) {
      emit(state.copyWith(isNotificationShowed: false));
    });
    on<CloseCorrectNotification>((event, emit) {
      emit(state.copyWith(isCorrectNotificationShowed: false));
    });
  }
  final LoginPageRep repository;
}
