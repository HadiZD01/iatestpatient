import 'package:iatestpatient/core/networking/api_error_handler.dart';
import 'package:iatestpatient/core/networking/api_result.dart';
import 'package:iatestpatient/core/networking/api_service.dart';
import 'package:iatestpatient/features/signup/data/model/signup_reqeust_body.dart';
import 'package:iatestpatient/features/signup/data/model/signup_response_body.dart';
import 'package:iatestpatient/features/symptoms/data/models/diagonise_reqeust_body.dart';
import 'package:iatestpatient/features/symptoms/data/models/diagonise_response_body.dart';

class SymptomsRepo {
  ApiService _apiService;
  SymptomsRepo(this._apiService);

  Future<ApiResult<DiagnosisResponseBody>> analyzeSymptoms(
    DiagnosisRequestBody symptomsData,
  ) async {
    try {
      final response = await _apiService.analyzeSymptoms(symptomsData);
      return ApiResult.success(response);
    } catch (error) {
      return ApiResult.failure(ApiErrorHandler.handle(error));
    }
  }
}
