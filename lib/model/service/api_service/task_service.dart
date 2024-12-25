import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:task_management_frontend/model/service/api_service/base_service.dart';
import 'package:http/http.dart' as http;
import 'package:task_management_frontend/res/utils/app_exceptions.dart';

class TaskService extends BaseService {
  dynamic responseJson;

  Future getTasks(String token, String status) async {
    try {
      final response = await http.get(
        Uri.parse("${baseUrl}task?status=$status"),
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

  Future createTask(String token, Map<String, dynamic> taskData) async {
    try {
      final response = await http.post(
        Uri.parse("${baseUrl}task/"),
        body: json.encode(taskData),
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

  Future deleteTask(String token, int taskId) async {
    try {
      final response = await http.delete(
        Uri.parse("$baseUrl/$taskId"),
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

  Future updateTaskWorkingMembers(
      String token, int taskId, String workingMembers) async {
    try {
      final body = {'task_working_members': workingMembers};
      final response = await http.put(
        Uri.parse("${baseUrl}task/$taskId/working_members"),
        body: json.encode(body),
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

  Future updateTaskStatus(String token, int taskId, String status) async {
    try {
      final body = {'task_status': status};
      final response = await http.put(
        Uri.parse("${baseUrl}task/$taskId/status"),
        body: json.encode(body),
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

  Future updateTaskProgress(String token, int taskId, int progress) async {
    try {
      final body = {'task_progress': progress};
      final response = await http.put(
        Uri.parse("${baseUrl}task/$taskId/status"),
        body: json.encode(body),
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
