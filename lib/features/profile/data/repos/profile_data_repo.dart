import 'package:iatestpatient/core/networking/api_error_handler.dart';
import 'package:iatestpatient/core/networking/api_result.dart';
import 'package:iatestpatient/core/networking/api_service.dart';
import 'package:iatestpatient/features/profile/data/models/profile_data_response_body.dart';

class ProfileDataRepo {
  ApiService _apiService;
  ProfileDataRepo(this._apiService);

  Future<ApiResult<ProfileResponse>> getProfile() async {
    try {
      final response = await _apiService.getProfile();
      return ApiResult.success(response);
    } catch (error) {
      return ApiResult.failure(ApiErrorHandler.handle(error));
    }
  }

  Future<ApiResult<ProfileResponse>> updateProfile({
    int? age,
    String? bloodType,
  }) async {
    try {
      final response = await _apiService.updateProfile(
        age: age,
        bloodType: bloodType,
      );
      return ApiResult.success(response);
    } catch (error) {
      return ApiResult.failure(ApiErrorHandler.handle(error));
    }
  }

  // Future<ApiResult<LogoutResponseBody>> logOut() async {
  //   try {
  //     final response = await _apiService.logOut();
  //     return ApiResult.success(response);
  //   } catch (e) {
  //     return ApiResult.failure(ApiErrorHandler.handle(e));
  //   }
  // }
}
