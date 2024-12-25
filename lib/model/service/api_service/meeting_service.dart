import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:task_management_frontend/model/service/api_service/base_service.dart';
import 'package:task_management_frontend/res/utils/app_exceptions.dart';

import 'package:http/http.dart' as http;

class MeetingService extends BaseService {
  dynamic responseJson;

  Future getMeeting(String token) async {
    try {
      final response = await http.get(
        Uri.parse("${baseUrl}meeting/"),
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

  Future getCurrentMeeting(String token) async {
    try {
      final response = await http.get(
        Uri.parse("${baseUrl}meeting/current-meeting"),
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

  Future getStartedMeeting(String token) async {
    try {
      final response = await http.get(
        Uri.parse("${baseUrl}meeting/started-meeting"),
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

  Future getUpcomingMeeting(String token) async {
    try {
      final response = await http.get(
        Uri.parse("${baseUrl}meeting/upcoming-meeting"),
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

  Future createMeeting(String token, Map<String, dynamic> meetingData) async {
    try {
      final response = await http.post(
        Uri.parse("${baseUrl}meeting/"),
        body: json.encode(meetingData),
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

  Future deleteMeeting(String token, int meetingId) async {
    try {
      final response = await http.delete(
        Uri.parse("$baseUrl/meeting/$meetingId"),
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

  Future updateMeetingInvitingMembers(
      String token, int meetingId, String invitingMembers) async {
    try {
      final body = {'meeting_inviting_member': invitingMembers};
      final response = await http.put(
        Uri.parse("${baseUrl}meeting/$meetingId/inviting_members"),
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

  Future updateMeetingStatus(String token, int meetingId, String status) async {
    try {
      final body = {'meeting_status': status};
      final response = await http.put(
        Uri.parse("${baseUrl}meeting/$meetingId/status"),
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
