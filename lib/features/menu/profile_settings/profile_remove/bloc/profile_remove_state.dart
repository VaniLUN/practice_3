// ignore_for_file: public_member_api_docs, sort_constructors_first
part of 'profile_remove_bloc.dart';

sealed class ProfileRemoveState extends Equatable {
  const ProfileRemoveState();

  @override
  List<Object> get props => [];
}

final class ProfileRemoveInitial extends ProfileRemoveState {}

class ProfileRemoveLoading extends ProfileRemoveState {}

class ProfileRemoveLoaded extends ProfileRemoveState {
  final bool isChecked;
  final bool isFilled;
  final bool isSuccess;
  final bool isNotificationShowed;
  final bool notFilled;
  final bool isLoading;

  const ProfileRemoveLoaded({
    this.isChecked = false,
    this.isFilled = false,
    this.isSuccess = false,
    this.isNotificationShowed = false,
    this.notFilled = false,
    this.isLoading = false,
  });

  ProfileRemoveLoaded copyWith({
    bool? isChecked,
    bool? isFilled,
    bool? isSuccess,
    bool? isNotificationShowed,
    bool? notFilled,
    bool? isLoading,
  }) {
    return ProfileRemoveLoaded(
      isChecked: isChecked ?? this.isChecked,
      isFilled: isFilled ?? this.isFilled,
      isSuccess: isSuccess ?? this.isSuccess,
      isNotificationShowed: isNotificationShowed ?? this.isNotificationShowed,
      notFilled: notFilled ?? this.notFilled,
      isLoading: isLoading ?? this.isLoading,
    );
  }

  @override
  List<Object> get props => [
        isChecked,
        isFilled,
        isSuccess,
        isNotificationShowed,
        notFilled,
        isLoading,
      ];
}
