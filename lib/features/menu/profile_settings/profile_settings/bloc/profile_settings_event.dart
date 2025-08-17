part of 'profile_settings_bloc.dart';

sealed class ProfileSettingsEvent extends Equatable {
  const ProfileSettingsEvent();

  @override
  List<Object> get props => [];
}

class LoadProfileSettings extends ProfileSettingsEvent {}

class ClickButton extends ProfileSettingsEvent {
  final Map<String, TextEditingController> controllers;

  const ClickButton({required this.controllers});
}

class CloseNotification extends ProfileSettingsEvent {}
