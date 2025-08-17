part of 'profile_remove_bloc.dart';

sealed class ProfileRemoveEvent extends Equatable {
  const ProfileRemoveEvent();

  @override
  List<Object> get props => [];
}

class LoadProfileRemove extends ProfileRemoveEvent {}

class ClickCheckbox extends ProfileRemoveEvent {}

class ClickButton extends ProfileRemoveEvent {
  final TextEditingController controller;

  const ClickButton({required this.controller});
}

class CloseNotification extends ProfileRemoveEvent {}
