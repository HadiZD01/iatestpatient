import 'package:json_annotation/json_annotation.dart';

part 'api_error_model.g.dart';

@JsonSerializable()
class ApiResponse {
  final bool? success;
  final ApiErrorModel? error;

  ApiResponse({this.success, this.error});

  factory ApiResponse.fromJson(Map<String, dynamic> json) =>
      _$ApiResponseFromJson(json);

  Map<String, dynamic> toJson() => _$ApiResponseToJson(this);
}

@JsonSerializable()
class ApiErrorModel {
  final String? code;
  final String? message;

  ApiErrorModel({this.code, this.message});

  factory ApiErrorModel.fromJson(Map<String, dynamic> json) =>
      _$ApiErrorModelFromJson(json);

  Map<String, dynamic> toJson() => _$ApiErrorModelToJson(this);

  // دالة مساعدة للحصول على الرسالة بشكل آمن
  String getAllErrorsMessages() => message ?? "Unknown Error";
}
