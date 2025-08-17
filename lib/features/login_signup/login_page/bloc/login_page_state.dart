part of 'login_page_bloc.dart';

class LoginPageState {
  final bool doesEmailExist;
  final bool isCorrectPassword;
  final bool isSuccess;
  final Map<String, bool> whichNotFilled;
  final bool isNotificationShowed;
  final bool isCorrectNotificationShowed;

  LoginPageState({
    this.doesEmailExist = true,
    this.isCorrectPassword = false,
    this.isSuccess = false,
    this.whichNotFilled = const {},
    this.isNotificationShowed = false,
    this.isCorrectNotificationShowed = false,
  });

  LoginPageState copyWith({
    bool? doesEmailExist,
    bool? isCorrectPassword,
    bool? isSuccess,
    Map<String, bool>? whichNotFilled,
    bool? isNotificationShowed,
    bool? isCorrectNotificationShowed,
  }) {
    return LoginPageState(
      doesEmailExist: doesEmailExist ?? this.doesEmailExist,
      isCorrectPassword: isCorrectPassword ?? this.isCorrectPassword,
      isSuccess: isSuccess ?? this.isSuccess,
      whichNotFilled: whichNotFilled ?? this.whichNotFilled,
      isNotificationShowed: isNotificationShowed ?? this.isNotificationShowed,
      isCorrectNotificationShowed:
          isCorrectNotificationShowed ?? this.isCorrectNotificationShowed,
    );
  }
}
