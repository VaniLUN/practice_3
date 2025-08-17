part of 'profile_menu_bloc.dart';

sealed class ProfileMenuEvent extends Equatable {
  const ProfileMenuEvent();

  @override
  List<Object> get props => [];
}

class LoadProfile extends ProfileMenuEvent {}

class ClickExitButton extends ProfileMenuEvent {}

class ClickSubscribeButton extends ProfileMenuEvent {}
