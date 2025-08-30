import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

class Api {
  final Dio dio = Dio(
    BaseOptions(
      connectTimeout: const Duration(seconds: 30), // بدل 10 خليها 30 أو أكتر
      receiveTimeout: const Duration(seconds: 30),
    ),
  );
  Future<dynamic> get({required String url, @required String? token}) async {
    Map<String, dynamic> headers = {};

    if (token != null) {
      headers.addAll({'Authorization': 'Bearer $token'});
    }
    var response = await dio.get(url, options: Options(headers: headers));

    if (response.statusCode == 200) {
      return response.data;
    } else {
      throw Exception(
        'There Was A Problem With The Status Code ${response.statusCode}',
      );
    }
  }

  Future<dynamic> post({
    required String url,
    @required dynamic data,
    @required String? token,
  }) async {
    Map<String, dynamic> headers = {};

    if (token != null) {
      headers.addAll({'Authorization': 'Bearer $token'});
    }

    var response = await dio.post(
      url,
      data: data,
      options: Options(headers: headers),
    );

    if (response.statusCode != 201) {
      throw Exception(
        'Error: ${response.statusCode}, With Body: ${response.data}',
      );
    }

    return response.data;
  }

  Future<dynamic> put({
    required String url,
    @required dynamic data,
    @required String? token,
  }) async {
    print('url: $url, with data $data, with token $token');
    Map<String, dynamic> headers = {
      'Content-Type': 'application/x-www-form-urlencoded',
    };

    if (token != null) {
      headers.addAll({'Authorization': 'Bearer $token'});
    }

    var response = await dio.put(
      url,
      data: data,
      options: Options(headers: headers),
    );

    if (response.statusCode != 200 && response.statusCode != 201) {
      throw Exception(
        'Error: ${response.statusCode}, With Body: ${response.data}',
      );
    }
    print('respose data ${response.data}');
    return response.data;
  }
}
