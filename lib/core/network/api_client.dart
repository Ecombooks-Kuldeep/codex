import 'package:dio/dio.dart';

class ApiClient {
  ApiClient(String baseUrl, {Dio? dio}) : _dio = dio ?? Dio(BaseOptions(baseUrl: baseUrl));
  final Dio _dio;

  Future<Map<String, dynamic>> postJson(String path, Map<String, dynamic> body) async {
    final response = await _dio.post<Map<String, dynamic>>(path, data: body);
    return response.data ?? <String, dynamic>{};
  }
}
