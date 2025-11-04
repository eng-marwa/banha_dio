import 'package:banha_dio/network/api_exception.dart';

 sealed class ApiResult<T> {}

class ApiSuccess<T> extends ApiResult<T> {
  final T data;
  ApiSuccess(this.data);
}

class ApiFailure<T> extends ApiResult<T> {
  final ApiException exception;
  ApiFailure(this.exception);
}
