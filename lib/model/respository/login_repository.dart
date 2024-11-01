import 'package:task_management_frontend/model/service/api_service/auth_service.dart';

import '../data_model/user/user_model.dart';

class LoginRepository {
  final AuthService _authService;

  LoginRepository(this._authService);

  Future<UserResponse> loginVerified(
      {required String username, required String password}) async {
    dynamic response = await _authService.loginAuth(username, password);
    return UserResponse.fromJson(response);
  }

  Future<bool> verifyToken(String token) async {
    dynamic response = await _authService.verifyToken(token);
    return true;
  }
}
