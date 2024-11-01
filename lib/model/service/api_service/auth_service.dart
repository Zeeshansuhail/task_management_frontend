import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:task_management_frontend/model/service/api_service/base_service.dart';
import 'package:http/http.dart' as http;
import 'package:task_management_frontend/res/utils/app_exceptions.dart';

class AuthService extends BaseService {
  dynamic responseJson;

  Future loginAuth(String username, String password) async {
    try {
      final body = {'username': username, 'password': password};
      final response = await http.post(Uri.parse("${baseUrl}users/login"),
          body: json.encode(body), headers: baseHeaders);
      responseJson = parseResponse(response);
      debugPrint(responseJson.toString());
    } on SocketException {
      throw FetchDataException('No Internet Connection');
    } catch (e) {
      throw FetchDataException('An unexpected error occureed: $e');
    }
    return responseJson;
  }

  Future verifyToken(String token) async {
    try {
      final response = await http.get(Uri.parse("${baseUrl}users/verify-token"),
          headers: {"Authorization": "Bearer $token"});
      responseJson = parseResponse(response);
      debugPrint(responseJson.toString());
    } on SocketException {
      throw FetchDataException('No Internet Connection');
    } catch (e) {
      throw UnauthorisedException('An unexpected error occureed: $e');
    }
    return responseJson;
  }
}
