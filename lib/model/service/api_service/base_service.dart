import 'dart:convert';

import 'package:http/http.dart';

import '../../../res/utils/app_exceptions.dart';

abstract class BaseService {
  final String baseUrl = 'http://192.168.31.208:3000/api/v1/';

  final Map<String, String> baseHeaders = {
    "content-type": "application/json",
  };

  parseResponse(Response response) {
    final responseBody = response.body;
    switch (response.statusCode) {
      case 200:
        return jsonDecode(responseBody);
      case 201:
        return jsonDecode(responseBody);
      case 400:
        throw BadRequestException(responseBody.toString());
      case 401:
      case 403:
        throw UnauthorisedException(responseBody.toString());
      case 500:
      default:
        throw FetchDataException(
            'Error occurred while communicating with server'
            ' with status code : ${response.statusCode}');
    }
  }
}
