import 'package:dio/dio.dart';
import 'package:movieapp/core/constants.dart';
import 'package:movieapp/data/network/api_service.dart';


class RetrofitClient {
  static ApiService create() {
    final dio = Dio(
      BaseOptions(
        baseUrl: ApiConstants.baseUrl, // ✅ use your constant base URL
        connectTimeout: const Duration(seconds: 10),
        receiveTimeout: const Duration(seconds: 10),
        responseType: ResponseType.json,
      ),
    );

    // Optional: add logging to see what’s happening in console
    dio.interceptors.add(LogInterceptor(
      request: true,
      requestBody: true,
      responseBody: true,
      responseHeader: false,
      error: true,
    ));

    return ApiService(dio);
  }
}
