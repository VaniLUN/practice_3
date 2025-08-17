// ignore_for_file: public_member_api_docs, sort_constructors_first
part of 'profile_change_bloc.dart';

sealed class ProfileChangeState extends Equatable {
  const ProfileChangeState();
  @override
  List<Object?> get props => [];
}

final class ProfileChangeInitial extends ProfileChangeState {}

class ProfileChangeLoading extends ProfileChangeState {}

class ProfileChangeLoaded extends ProfileChangeState {
  final bool isFilled;
  final bool isFilledNotificationShowed;
  final bool isPasswordWrong;
  final bool isPasswordWrongNotificationShowed;
  final bool doPasswordEqual;
  final bool doPasswordEqualNotificationShowed;
  final Map<String, bool> whichNotFilled;
  final bool isLoading;

  const ProfileChangeLoaded({
    this.isFilled = false,
    this.isFilledNotificationShowed = false,
    this.isPasswordWrong = false,
    this.isPasswordWrongNotificationShowed = false,
    this.doPasswordEqual = false,
    this.doPasswordEqualNotificationShowed = false,
    this.whichNotFilled = const {
      'lastPassword': false,
      'newPassword': false,
      'repeatPassword': false,
    },
    this.isLoading = false,
  });

  ProfileChangeLoaded copyWith({
    bool? isFilled,
    bool? isFilledNotificationShowed,
    bool? isPasswordWrong,
    bool? isPasswordWrongNotificationShowed,
    bool? doPasswordEqual,
    bool? doPasswordEqualNotificationShowed,
    Map<String, bool>? whichNotFilled,
    bool? isLoading,
  }) {
    return ProfileChangeLoaded(
      isFilled: isFilled ?? this.isFilled,
      isFilledNotificationShowed:
          isFilledNotificationShowed ?? this.isFilledNotificationShowed,
      isPasswordWrong: isPasswordWrong ?? this.isPasswordWrong,
      isPasswordWrongNotificationShowed: isPasswordWrongNotificationShowed ??
          this.isPasswordWrongNotificationShowed,
      doPasswordEqual: doPasswordEqual ?? this.doPasswordEqual,
      doPasswordEqualNotificationShowed: doPasswordEqualNotificationShowed ??
          this.doPasswordEqualNotificationShowed,
      whichNotFilled: whichNotFilled ?? this.whichNotFilled,
      isLoading: isLoading ?? this.isLoading,
    );
  }

  @override
  List<Object?> get props => [
        isFilled,
        isFilledNotificationShowed,
        isPasswordWrong,
        isPasswordWrongNotificationShowed,
        doPasswordEqual,
        doPasswordEqualNotificationShowed,
        isLoading,
        whichNotFilled,
      ];
}
