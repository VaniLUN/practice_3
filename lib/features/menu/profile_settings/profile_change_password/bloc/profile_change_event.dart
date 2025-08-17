part of 'profile_change_bloc.dart';

sealed class ProfileChangeEvent extends Equatable {
  const ProfileChangeEvent();

  @override
  List<Object> get props => [];
}

class LoadProfileChange extends ProfileChangeEvent {}

class ClickButton extends ProfileChangeEvent {
  final Map<String, TextEditingController> controllers;

  const ClickButton({required this.controllers});
}

class CloseFilledNotification extends ProfileChangeEvent {}

class CloseEqualNotification extends ProfileChangeEvent {}

class CloseWrongNotification extends ProfileChangeEvent {}
