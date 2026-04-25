import 'package:iatestpatient/core/networking/api_error_handler.dart';
import 'package:iatestpatient/core/networking/api_result.dart';
import 'package:iatestpatient/core/networking/api_service.dart';
import 'package:iatestpatient/features/signup/data/model/signup_reqeust_body.dart';
import 'package:iatestpatient/features/signup/data/model/signup_response_body.dart';

class SignUpRepo {
  ApiService _apiService;
  SignUpRepo(this._apiService);

  Future<ApiResult<SignupResponseBody>> signUp(
    SignupReqeustBody signUpReqeustBody,
  ) async {
    try {
      final response = await _apiService.signup(signUpReqeustBody);
      return ApiResult.success(response);
    } catch (error) {
      return ApiResult.failure(ApiErrorHandler.handle(error));
    }
  }
}
