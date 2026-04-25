import 'package:json_annotation/json_annotation.dart';

part 'login_response_body.g.dart';

@JsonSerializable()
class LoginResponseBody {
  final bool? success;
  final AuthData? data;

  LoginResponseBody({this.success, this.data});

  factory LoginResponseBody.fromJson(Map<String, dynamic> json) =>
      _$LoginResponseBodyFromJson(json);
}

@JsonSerializable()
class AuthData {
  final UserData? user;
  final String? accessToken;
  final String? expiresAt;

  AuthData({this.user, this.accessToken, this.expiresAt});

  factory AuthData.fromJson(Map<String, dynamic> json) =>
      _$AuthDataFromJson(json);
}

@JsonSerializable()
class UserData {
  final String? id;
  final String? email;
  final String? fullName;
  final int? age;
  final String? bloodType;
  final String? createdAt;

  UserData({
    this.id,
    this.email,
    this.fullName,
    this.createdAt,
    this.age,
    this.bloodType,
  });

  factory UserData.fromJson(Map<String, dynamic> json) =>
      _$UserDataFromJson(json);
}
