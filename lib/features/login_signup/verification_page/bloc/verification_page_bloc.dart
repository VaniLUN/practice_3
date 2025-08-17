import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'verification_page_state.dart';
part 'verification_page_event.dart';

class VerificationPageBloc
    extends Bloc<VerificationPageEvent, VerificationPageState> {
  VerificationPageBloc() : super(const VerificationPageState()) {
    on<ClickButtonEvent>((event, emit) {
      if (event.isSecondClick == true) {
        emit(state.copyWith(isSuccess: true, isNotificationClosed: true));
      } else {
        emit(state.copyWith(isSuccess: false, isNotificationClosed: false));
      }
    });
    on<CloseNotificationEvent>((event, emit) {
      emit(state.copyWith(isNotificationClosed: true));
    });
  }
}
