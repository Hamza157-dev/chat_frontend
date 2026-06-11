import 'package:dio/dio.dart';
import 'package:flutter/material.dart';

class AppLoggingInterceptor extends LogInterceptor {
  AppLoggingInterceptor()
      : super(
          request: true,
          requestBody: true,
          responseBody: true,
          error: true,
          logPrint: (obj) {
            assert(() {
              debugPrint(obj.toString());
              return true;
            }());
          },
        );
}