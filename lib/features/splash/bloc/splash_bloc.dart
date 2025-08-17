import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mobile_app3/features/repositories/splash_rep.dart';

part 'splash_event.dart';
part 'splash_state.dart';

class SplashBloc extends Bloc<SplashEvent, SplashState> {
  SplashBloc(this.repository) : super(SplashState()) {
    on<SplashShowEvent>((event, emit) async {
      emit(SplashState(isLogined: await repository.isLogined()));
    });
  }
  final SplashRep repository;
}
