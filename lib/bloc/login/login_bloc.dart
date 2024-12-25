// lib/bloc/login/login_bloc.dart
import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../model/respository/login_repository.dart';
import '../../model/service/local_db_service/shared_pref_service.dart';
import 'login_event.dart';
import 'login_state.dart';

class LoginBloc extends Bloc<LoginEvent, LoginState> {
  final LoginRepository loginRepository;
  final SharedPrefService sharedPrefService;

  LoginBloc(this.loginRepository, this.sharedPrefService)
      : super(const LoginInitial()) {
    on<LoginSubmitted>(_onLoginSubmitted);
    on<TogglePasswordVisibility>(_onTogglePasswordVisibility);
  }

  Future<void> _onLoginSubmitted(
      LoginSubmitted event, Emitter<LoginState> emit) async {
    emit(LoginLoading(isPasswordVisible: state.isPasswordVisible));

    try {
      final success = await loginRepository.loginVerified(
          username: event.username, password: event.password);

      if (success.status_code == 200) {
        await sharedPrefService.saveAccessToken(success.access_token ?? '');
        emit(LoginSuccess(isPasswordVisible: state.isPasswordVisible));
      } else {
        emit(LoginFailure(
            error: 'Invalid email or password',
            isPasswordVisible: state.isPasswordVisible));
      }
    } catch (e) {
      debugPrint(e.toString());
      emit(LoginFailure(
          error: '$e', isPasswordVisible: state.isPasswordVisible));
    }
  }

  void _onTogglePasswordVisibility(
      TogglePasswordVisibility event, Emitter<LoginState> emit) {
    emit(LoginPasswordVisibilityToggled(
        isPasswordVisible: !state.isPasswordVisible));
  }
}
