import 'dart:io';

import 'package:dio/dio.dart';

import '../../config/app_config.dart';
import '../log/logger.dart';
import 'api_interceptors.dart';

class ApiClient {
  var _dio;

  ApiClient._();

  static final ApiClient _instant = ApiClient._(); // Singleton

  factory ApiClient() {
    _instant._initialize();
    return _instant;
  }

  _initialize() {
    BaseOptions options = BaseOptions(
        baseUrl: AppConfig.API_URL,
        connectTimeout: const Duration(seconds: 10),
        receiveTimeout: const Duration(seconds: 10),
        headers: {"Accept": "application/json", "Content-Type": "application/json"});
    if (_dio == null) {
      _dio = Dio(options);
      _dio!.interceptors.add(ApiInterceptors());
      (_dio.httpClientAdapter).onHttpClientCreate = (HttpClient client) {
        client.badCertificateCallback = (X509Certificate cert, String host, int port) => true;
        return client;
      };
    }
  }

  void setHeaderLanguage(String language) {
    _dio.options.headers["lang"] = language;
  }

  void setAuthorization(String token) {
    _dio.options.headers["Authorization"] = token;
  }

  Dio getInstant() {
    return _dio;
  }

  Future<dynamic> get(String uri, {Map? data}) async {
    try {
      final Response response = await _dio.get(uri, queryParameters: data);
      return response;
    } on DioError catch (e) {
      int? statusCode = e.response?.statusCode;
      String errorMsg = e.response?.data.toString() ?? '';
      logger.e('API: $uri , StatusCode: $statusCode , Error: $errorMsg ');
      return e.response!;
    }
  }

  Future<dynamic> post(String uri, {Map? data}) async {
    try {
      final Response response = await _dio.post(uri, data: data);
      return response;
    } on DioError catch (e) {
      int? statusCode = e.response?.statusCode;
      String errorMsg = e.response?.data.toString() ?? '';
      logger.e('API: $uri , StatusCode: $statusCode , Error: $errorMsg ');
      return e.response!;
    }
  }

  Future<dynamic> put(String uri, {Map? data}) async {
    try {
      final Response response = await _dio.put(uri, data: data);
      return response;
    } on DioError catch (e) {
      int? statusCode = e.response?.statusCode;
      String errorMsg = e.response?.data.toString() ?? '';
      logger.e('API: $uri , StatusCode: $statusCode , Error: $errorMsg ');
      return e.response!;
    }
  }

  Future<dynamic> postFormData(String uri, FormData formData) async {
    try {
      _dio.options.headers['Content-Type'] = 'multipart/form-data';
      final Response response = await _dio.post(uri, data: formData);
      return response;
    } on DioError catch (e) {
      int? statusCode = e.response?.statusCode;
      String errorMsg = e.response?.data.toString() ?? '';
      logger.e('API: $uri , StatusCode: $statusCode , Error: $errorMsg ');
      return e.response!;
    }
  }

  Future<dynamic> putFormData(String uri, FormData formData) async {
    try {
      _dio.options.headers['Content-Type'] = 'multipart/form-data';
      final Response response = await _dio.put(uri, data: formData);
      return response;
    } on DioError catch (e) {
      int? statusCode = e.response?.statusCode;
      String errorMsg = e.response?.data.toString() ?? '';
      logger.e('API: $uri , StatusCode: $statusCode , Error: $errorMsg ');
      return e.response!;
    }
  }
}
