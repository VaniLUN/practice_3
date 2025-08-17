import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mobile_app3/features/repositories/models/user.dart';
import 'package:mobile_app3/features/repositories/profile_page_rep.dart';

part 'profile_menu_event.dart';
part 'profile_menu_state.dart';

class ProfileMenuBloc extends Bloc<ProfileMenuEvent, ProfileMenuState> {
  ProfileMenuBloc(this.repository) : super(ProfileMenuState()) {
    on<ClickExitButton>((event, emit) {
      repository.removeCurrent();
      emit(state.copyWith(isExitButtonClicked: true));
    });
    on<ClickSubscribeButton>(
      (event, emit) async {
        emit(state.copyWith(isSubscribed: await repository.subscribe()));
      },
    );
    on<LoadProfile>(
      (event, emit) async {
        final User information = await repository.getInformation();

        emit(state.copyWith(
          firstName: information.firstName,
          secondName: information.lastName,
          about: information.about,
          birthDate: information.birthDate,
          isSubscribed: information.isSubscribed,
        ));
      },
    );
  }
  final ProfilePageRep repository;
}
