// ignore_for_file: public_member_api_docs, sort_constructors_first
part of 'profile_settings_bloc.dart';

class ProfileSettingsState extends Equatable {
  @override
  List<Object?> get props => [];
}

class ProfileSettingsInitial extends ProfileSettingsState {}

class ProfileSettingsLoading extends ProfileSettingsState {}

class ProfileSettingsException extends ProfileSettingsState {}

class ProfileSettingsLoaded extends ProfileSettingsState {
  ProfileSettingsLoaded({
    this.firstName = '',
    this.secondName = '',
    this.birthDate = '',
    this.about = '',
    this.isSuccess = true,
    this.whichNotFilled = const {
      'firstName': false,
      'lastName': false,
    },
    this.isNotificationShowed = false,
    this.isLoading = false,
  });

  final String firstName;
  final String secondName;
  final String birthDate;
  final String about;
  final bool isSuccess;
  final Map<String, bool> whichNotFilled;
  final bool isNotificationShowed;
  final bool isLoading;

  ProfileSettingsLoaded copyWith({
    String? firstName,
    String? secondName,
    String? birthDate,
    String? about,
    bool? isSuccess,
    Map<String, bool>? whichNotFilled,
    bool? isNotificationShowed,
    bool? isLoading,
  }) {
    return ProfileSettingsLoaded(
      firstName: firstName ?? this.firstName,
      secondName: secondName ?? this.secondName,
      birthDate: birthDate ?? this.birthDate,
      about: about ?? this.about,
      isSuccess: isSuccess ?? this.isSuccess,
      whichNotFilled: whichNotFilled ?? this.whichNotFilled,
      isNotificationShowed: isNotificationShowed ?? this.isNotificationShowed,
      isLoading: isLoading ?? this.isLoading,
    );
  }

  @override
  List<Object> get props => [
        firstName,
        secondName,
        birthDate,
        about,
        whichNotFilled,
        isNotificationShowed,
        isSuccess,
        isLoading,
      ];
}
