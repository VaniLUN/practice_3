import 'package:flutter_bloc/flutter_bloc.dart';

part 'success_page_state.dart';
part 'success_page_event.dart';

class SuccessPageBloc extends Bloc<SuccessPageEvent, SuccessPageState> {
  SuccessPageBloc() : super(SuccessPageState()) {
    on<ShowSuccessPage>((event, emit) async {
      await Future.delayed(Duration(seconds: 3));
      emit(SuccessPageState(isPageShowed: false));
    });
  }
}
