import 'package:banha_dio/network/api_constants.dart';
import 'package:dio/dio.dart';

class DioConfig {
  DioConfig._();

  static final Duration _timeout = Duration(seconds: 30);

  static Dio getDio() {
    Dio dio = Dio()
      ..options.baseUrl = ApiConstants.baseUrl
      ..options.responseType = ResponseType.json
      ..options.connectTimeout = _timeout
      ..options.receiveTimeout = _timeout
      ..options.headers = {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      }
      ..interceptors.addAll([
        AuthInterceptor(),
        LogInterceptor(responseBody: true, requestBody: true),
      ]);
    return dio;
  }
}

class AuthInterceptor extends InterceptorsWrapper {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    String token = '';
    if (options.path != ApiConstants.loginEndpoint) {
      options.headers = {'Authorization': ' Bearer $token'};
    }
    handler.next(options);
  }
}

/*
-LogInterceptor -> dio
-RetryInterceptor -> external package
-PrettyDioLogger -> external package
-Custom Interceptor -> create your own
 */
