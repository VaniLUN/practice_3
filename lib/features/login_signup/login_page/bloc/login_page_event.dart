part of 'login_page_bloc.dart';

class LoginPageEvent {}

class ClickButton extends LoginPageEvent {
  final Map<String, TextEditingController> controllers;

  ClickButton({required this.controllers});
}

class CloseNotification extends LoginPageEvent {}

class CloseCorrectNotification extends LoginPageEvent {}
