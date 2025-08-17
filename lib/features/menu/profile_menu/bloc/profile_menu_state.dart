// ignore_for_file: public_member_api_docs, sort_constructors_first
part of 'profile_menu_bloc.dart';

class ProfileMenuState extends Equatable {
  const ProfileMenuState({
    this.isExitButtonClicked = false,
    this.isSubscribed = false,
    this.firstName = '',
    this.secondName = '',
    this.about = '',
    this.birthDate = '',
  });

  final bool isExitButtonClicked;
  final bool isSubscribed;
  final String firstName;
  final String secondName;
  final String birthDate;
  final String about;

  ProfileMenuState copyWith({
    bool? isExitButtonClicked,
    bool? isSubscribed,
    String? firstName,
    String? secondName,
    String? birthDate,
    String? about,
  }) {
    return ProfileMenuState(
      isExitButtonClicked: isExitButtonClicked ?? this.isExitButtonClicked,
      isSubscribed: isSubscribed ?? this.isSubscribed,
      firstName: firstName ?? this.firstName,
      secondName: secondName ?? this.secondName,
      birthDate: birthDate ?? this.birthDate,
      about: about ?? this.about,
    );
  }

  @override
  List<Object> get props => [isExitButtonClicked, isSubscribed];
}
