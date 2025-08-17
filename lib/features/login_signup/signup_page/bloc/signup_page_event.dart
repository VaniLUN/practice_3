part of 'signup_page_bloc.dart';

abstract class SignupPageEvent {}

class IsCheckedEvent extends SignupPageEvent {
  final bool isChecked;
  IsCheckedEvent({required this.isChecked});
}

class IsFilledEvent extends SignupPageEvent {
  final Map<String, TextEditingController> controllers;
  IsFilledEvent({required this.controllers});
}

class CloseNotification extends SignupPageEvent {}

class ClosePasswordNotification extends SignupPageEvent {}

class CloseEmailNotification extends SignupPageEvent {}
