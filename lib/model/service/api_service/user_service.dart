import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:task_management_frontend/model/service/api_service/base_service.dart';
import 'package:http/http.dart' as http;
import 'package:task_management_frontend/res/utils/app_exceptions.dart';

class UserService extends BaseService {
  dynamic responseJson;

  Future fetchUser(String token) async {
    try {
      final response = await http.get(
        Uri.parse("${baseUrl}users"),
        headers: {
          ...baseHeaders,
          "Authorization": "Bearer $token",
        },
      );
      responseJson = parseResponse(response);
      debugPrint(responseJson.toString());
    } on SocketException {
      throw FetchDataException('No Internet Connection');
    } catch (e) {
      throw FetchDataException('An unexpected error occurred: $e');
    }
    return responseJson;
  }

  Future fetchAllUser(String token) async {
    try {
      final response = await http.get(
        Uri.parse("${baseUrl}users/all-users"),
        headers: {
          ...baseHeaders,
          "Authorization": "Bearer $token",
        },
      );
      responseJson = parseResponse(response);
      debugPrint(responseJson.toString());
    } on SocketException {
      throw FetchDataException('No Internet Connection');
    } catch (e) {
      throw FetchDataException('An unexpected error occurred: $e');
    }
    return responseJson;
  }
}
