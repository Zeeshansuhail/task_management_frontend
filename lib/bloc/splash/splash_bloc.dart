import 'dart:async';

import 'package:bloc/bloc.dart';
part 'splash_event.dart';
part 'splash_state.dart';

class SplashBloc extends Bloc<SplashEvent, SplashState> {
  SplashBloc() : super(SplashInitial()) {
    // Register the event handler for StartSplash
    on<StartSplash>(startSplash);
  }

  FutureOr<void> startSplash(
      StartSplash event, Emitter<SplashState> emit) async {
    await Future.delayed(const Duration(seconds: 3)); // Simulate a delay
    emit(SplashLoaded()); // Transition to loaded state
  }
}
