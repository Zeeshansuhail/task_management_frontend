// login_state.dart

abstract class LoginState {
  final bool isPasswordVisible;

  const LoginState({this.isPasswordVisible = false});
}

class LoginInitial extends LoginState {
  const LoginInitial() : super(isPasswordVisible: false);
}

class LoginLoading extends LoginState {
  const LoginLoading({required super.isPasswordVisible});
}

class LoginSuccess extends LoginState {
  const LoginSuccess({required super.isPasswordVisible});
}

class LoginFailure extends LoginState {
  final String error;

  const LoginFailure({required this.error, required super.isPasswordVisible});
}

class LoginPasswordVisibilityToggled extends LoginState {
  const LoginPasswordVisibilityToggled({required super.isPasswordVisible});
}
