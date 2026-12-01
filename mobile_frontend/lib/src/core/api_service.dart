import 'package:dio/dio.dart';

class ApiService {
  static final String _baseUrl = "https://zylu-production.up.railway.app/api";

  final Dio _dio = Dio(
    BaseOptions(
      baseUrl: _baseUrl,
      connectTimeout: const Duration(seconds: 30),
      receiveTimeout: const Duration(seconds: 30),
    ),
  );

  Future<T> get<T>(String path, {Map<String, dynamic>? query}) async {
    try {
      final response = await _dio.get<T>(path, queryParameters: query);
      return response.data as T;
    } on DioException catch (e) {
      throw Exception(e.response?.data ?? e.message ?? 'Request failed');
    }
  }
}
