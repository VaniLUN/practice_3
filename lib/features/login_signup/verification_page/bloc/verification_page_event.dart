part of 'verification_page_bloc.dart';

class VerificationPageEvent {}

class ClickButtonEvent extends VerificationPageEvent {
  final bool isSecondClick;

  ClickButtonEvent({required this.isSecondClick});
}

class CloseNotificationEvent extends VerificationPageEvent {}
