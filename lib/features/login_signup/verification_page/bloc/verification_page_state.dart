part of 'verification_page_bloc.dart';

class VerificationPageState extends Equatable {
  final bool isSuccess;
  final bool isNotificationClosed;

  const VerificationPageState({
    this.isSuccess = true,
    this.isNotificationClosed = true,
  });

  VerificationPageState copyWith({
    bool? isSuccess,
    bool? isNotificationClosed,
  }) {
    return VerificationPageState(
      isSuccess: isSuccess ?? this.isSuccess,
      isNotificationClosed: isNotificationClosed ?? this.isNotificationClosed,
    );
  }

  @override
  List<Object?> get props => [isSuccess, isNotificationClosed];
}
