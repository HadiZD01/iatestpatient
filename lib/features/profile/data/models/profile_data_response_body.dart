import 'package:json_annotation/json_annotation.dart';

part 'profile_data_response_body.g.dart';

@JsonSerializable()
class ProfileResponse {
  final bool? success;
  final ProfileDataResponseBody? data;

  ProfileResponse({this.success, this.data});

  factory ProfileResponse.fromJson(Map<String, dynamic> json) =>
      _$ProfileDataFromJson(json);
}

@JsonSerializable()
class ProfileDataResponseBody {
  final String? id;
  final String? fullName;
  final String? email;
  final int? age;
  final String? bloodType;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  ProfileDataResponseBody({
    this.id,
    this.fullName,
    this.email,
    this.age,
    this.bloodType,
    this.createdAt,
    this.updatedAt,
  });

  factory ProfileDataResponseBody.fromJson(Map<String, dynamic> json) =>
      _$ProfileDataResponseBodyFromJson(json);
}

@JsonSerializable()
class LogoutResponseBody {
  final String? message;

  LogoutResponseBody({this.message});

  factory LogoutResponseBody.fromJson(Map<String, dynamic> json) =>
      _$LogoutResponseBodyFromJson(json);
}
