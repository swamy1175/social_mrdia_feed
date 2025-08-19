
import 'package:dio/dio.dart';

class ApiClient {
  final Dio _dio = Dio(
    BaseOptions(
      connectTimeout: const Duration(seconds: 15),
      receiveTimeout: const Duration(seconds: 20),
    ),
  );

  Future<Response<dynamic>> get(String url, {Map<String, dynamic>? query}) async {
    return _dio.get(url, queryParameters: query);
  }
}
