import 'dart:async';
import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

import 'api_end_points.dart';

class DioNetwork {
  static late Dio dio;
  static Completer? completer;
  static init() async {
    dio = Dio(_baseOptions(baseUrl));
    dio.interceptors.add(_queuedInterceptorsWrapper());
  }

  static InterceptorsWrapper _queuedInterceptorsWrapper() {
    return InterceptorsWrapper(
      onRequest: (options, handler) {
        log(options.uri.toString());
        log(options.extra.toString());
        options.headers['X-Api-Key'] = dotenv.env['API_KEY'];
        return handler.next(options);
      },
      onResponse: (response, handler) {
        log("Response ----- $response");
        return handler.next(response);
      },
      onError: (error, handler) async {
          return handler.next(error);
      },
    );
  }

  static BaseOptions _baseOptions(String baseUrl) {
    return BaseOptions(
        baseUrl: baseUrl,
        responseType: ResponseType.json,
        connectTimeout: Duration(seconds: 30));
  }

}
