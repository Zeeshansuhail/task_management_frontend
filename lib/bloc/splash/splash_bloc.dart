import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';

part 'splash_event.dart';
part 'splash_state.dart';

class SplashBloc extends Bloc<SplashEvent, SplashState> {
  SplashBloc() : super(SplashInitial());

  @override
  Stream<SplashState> mapEventToState(SplashEvent event) async* {
    if (event is StartSplash) {
      await Future.delayed(const Duration(seconds: 3)); // Simulate a delay
      yield SplashLoaded(); // Transition to loaded state
    }
  }
  }