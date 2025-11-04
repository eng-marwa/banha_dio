import 'package:banha_dio/model/login_request.dart';
import 'package:banha_dio/model/login_response.dart';
import 'package:banha_dio/network/api_constants.dart';
import 'package:banha_dio/network/api_exception.dart';
import 'package:banha_dio/network/api_result.dart';
import 'package:banha_dio/network/dio_config.dart';
import 'package:dio/dio.dart';

class ApiService {
  ApiService._();

  static final ApiService instance = ApiService._();

  Future<ApiResult<LoginResponse>> login(LoginRequest loginRequest) async {
    try {
      Dio dio = DioConfig.getDio();
      Response response = await dio.post(
        ApiConstants.loginEndpoint,
        data: loginRequest.toJson(),
      );
      if (response.statusCode == 200) {
        //handle success
        return ApiSuccess(LoginResponse.fromJson(response.data));
      } else {
        //handle error
        return ApiFailure(
          ApiException(
            response.statusMessage ?? 'Unknown error',
            code: response.statusCode,
          ),
        );
      }
    } on DioException catch (e) {
      //handle Dio error
      return ApiFailure(ApiException(e.toString()));
    } catch (e) {
      //handle general error
      return ApiFailure(ApiException(e.toString()));
    }
  }

  void fetchProducts() async {
    Dio dio = DioConfig.getDio();
    Response response = await dio.get(ApiConstants.productsEndpoint);
  }
}
