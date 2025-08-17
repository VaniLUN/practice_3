part of 'signup_page_bloc.dart';

class SignupPageState extends Equatable {
  final bool isChecked;
  final bool isFilled;
  final Map<String, bool> whichNotFilled;
  final bool isNotificationShowed;
  final bool arePasswordsEqu;
  final bool isPassportNotificationShowed;
  final bool doesEmailExist;
  final bool isSuccess;
  final bool isEmailNotificationShowed;

  const SignupPageState({
    this.isChecked = false,
    this.isFilled = true,
    this.whichNotFilled = const {},
    this.isNotificationShowed = false,
    this.arePasswordsEqu = true,
    this.isPassportNotificationShowed = false,
    this.doesEmailExist = false,
    this.isSuccess = false,
    this.isEmailNotificationShowed = false,
  });

  SignupPageState copyWith({
    bool? isChecked,
    bool? isFilled,
    Map<String, bool>? whichNotFilled,
    bool? isNotificationShowed,
    bool? arePasswordsEqu,
    bool? isPassportNotificationShowed,
    bool? doesEmailExist,
    bool? isSuccess,
    bool? isEmailNotificationShowed,
  }) {
    return SignupPageState(
        isChecked: isChecked ?? this.isChecked,
        isFilled: isFilled ?? this.isFilled,
        whichNotFilled: whichNotFilled ?? this.whichNotFilled,
        isNotificationShowed: isNotificationShowed ?? this.isNotificationShowed,
        arePasswordsEqu: arePasswordsEqu ?? this.arePasswordsEqu,
        isPassportNotificationShowed:
            isPassportNotificationShowed ?? this.isPassportNotificationShowed,
        doesEmailExist: doesEmailExist ?? this.doesEmailExist,
        isSuccess: isSuccess ?? this.isSuccess,
        isEmailNotificationShowed:
            isEmailNotificationShowed ?? this.isEmailNotificationShowed);
  }

  @override
  List<Object?> get props => [
        isChecked,
        isFilled,
        whichNotFilled,
        isNotificationShowed,
        arePasswordsEqu,
        isPassportNotificationShowed,
        doesEmailExist,
        isSuccess,
        isEmailNotificationShowed,
      ];
}
