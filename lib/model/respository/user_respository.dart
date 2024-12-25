import 'package:task_management_frontend/model/data_model/user/user_model.dart';
import 'package:task_management_frontend/model/service/api_service/user_service.dart';

class UserRespository {
  final UserService _userService;

  UserRespository(this._userService);

  // Fetch working users
  Future<UserResponse> fetchUser(String token) async {
    final response = await _userService.fetchUser(token);
    return UserResponse.fromJson(response);
  }

  // Fetch all users
  Future<UserResponse> fetchAllUser(String token) async {
    final response = await _userService.fetchAllUser(token);
    return UserResponse.fromJson(response);
  }
}
