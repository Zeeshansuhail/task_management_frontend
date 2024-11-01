// lib/view_model/login_view_model.dart
import 'package:flutter/material.dart';
import '../../bloc/login/login_bloc.dart';
import '../../bloc/login/login_event.dart';

class LoginViewModel {
  final TextEditingController usernameController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  String? validateUsername(String username) {
    if (username.isEmpty) return 'Username cannot be empty';
    // if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(email)) {
    //   return 'Enter a valid email';
    // }
    return null;
  }

  String? validatePassword(String password) {
    if (password.isEmpty) return 'Password cannot be empty';
    if (password.length < 6) return 'Password must be at least 6 characters';
    return null;
  }

  bool validateInput() {
    return validateUsername(usernameController.text) == null &&
        validatePassword(passwordController.text) == null;
  }

  void togglePasswordVisibility(LoginBloc loginBloc) {
    loginBloc.add(TogglePasswordVisibility());
  }

  void submitLogin(LoginBloc loginBloc) {
    if (validateInput()) {
      loginBloc.add(LoginSubmitted(
        username: usernameController.text,
        password: passwordController.text,
      ));
    }
  }

  void dispose() {
    usernameController.dispose();
    passwordController.dispose();
  }
}
