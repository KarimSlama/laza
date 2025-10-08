import 'package:dio/dio.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

class DioFactory {
  DioFactory._();

  static Dio? dio;

  static Dio getDio() {
    Duration timeout = const Duration(seconds: 30);
    if (dio == null) {
      dio = Dio();
      dio!
        ..options.connectTimeout = timeout
        ..options.receiveTimeout = timeout;
      addDioHeaders();
      addDioInterceptor();
      return dio!;
    } else {
      return dio!;
    }
  }

  static void addDioHeaders() {
    dio?.options.headers = {
      'Accept': 'application/json',
      'Authorization':
          'Bearer eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOiI1ZmFmMDdhYi0yOGY1LTQ5YmItNTM5Mi0wOGRlMDQ4NTRkODkiLCJqdGkiOiIwODFiYTQ5Zi01NzEwLTQ2ZWMtYmJjMy1iNzkxZDM3N2E5M2MiLCJlbWFpbCI6ImtyaW1zbGFtYTQxMkBnbWFpbC5jb20iLCJuYW1lIjoiS2FyaW0gU2xhbWEiLCJyb2xlcyI6IiIsInBpY3R1cmUiOiIiLCJleHAiOjE3NTk5OTMxMzksImlzcyI6ImVzaG9wLm5ldCIsImF1ZCI6ImVzaG9wLm5ldCJ9.5fl1patC6Nk93AhyhPwwVWy3z2e2Mbo6D8WqqrciF0I'
    };
  }

  static void addDioInterceptor() {
    dio?.interceptors.add(
      PrettyDioLogger(
        requestBody: true,
        requestHeader: true,
        responseHeader: true,
      ),
    );
  }
}
