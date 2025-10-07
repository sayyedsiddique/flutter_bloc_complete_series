import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter_bloc_complete_series/data/exceptions/app_exceptions.dart';
import 'package:flutter_bloc_complete_series/data/network/base_api_services.dart';
import 'package:http/http.dart' as http;

class NetworkServicesApi implements BaseApiServices {
  @override
  Future<dynamic> getApi(String url) async {
    dynamic jsonResponse;
    try {
      final response = await http
          .get(Uri.parse(url))
          .timeout(const Duration(seconds: 50));

      jsonResponse = returnResponse(response);
    } on SocketException {
      throw NoInternetException('');
    } on TimeoutException {
      throw FetchDataException('Time out try again');
    }

    return jsonResponse;
  }

  @override
  Future<dynamic> postApi(String url, data) async {
    dynamic jsonResponse;
    if (kDebugMode) {
      print(url);
      print(data);
    }
    try {
      final response = await http
          .post(
            Uri.parse(url),
            body: jsonEncode(data), // ✅ convert map to JSON
            headers: {
              "Content-Type": "application/json", // ✅ required
              "x-api-key": "reqres-free-v1", // ✅ custom header
            },
          )
          .timeout(const Duration(seconds: 50));
      print("response $response");

      jsonResponse = returnResponse(response);
    } catch (error) {
      print("error $error");
    }
    // on SocketException {
    //   throw NoInternetException('');
    // } on TimeoutException {
    //   throw FetchDataException('Time out try again');
    // }

    return jsonResponse;
  }

  dynamic returnResponse(http.Response response) {
    print('statusCode');
    print(response.statusCode);
    switch (response.statusCode) {
      case 200:
        dynamic jsonResponse = jsonDecode(response.body);
        print('success response 200: $jsonResponse');

        return jsonResponse;

      case 400:
        dynamic jsonResponse = jsonDecode(response.body);

        return jsonResponse;
      case 401:
        throw UnauthorisedException('');

      case 500:
        throw FetchDataException(
          'Error coommunicating with server' + response.statusCode.toString(),
        );
      default:
        throw UnauthorisedException('');
    }
  }
}
