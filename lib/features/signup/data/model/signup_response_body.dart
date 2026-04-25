import 'package:json_annotation/json_annotation.dart';

part 'signup_response_body.g.dart';

@JsonSerializable()
class SignupResponseBody {
  final bool? success;
  final AuthData? data;

  SignupResponseBody({
    this.success,
    this.data,
  });

  factory SignupResponseBody.fromJson(Map<String, dynamic> json) =>
      _$SignupResponseBodyFromJson(json);

  Map<String, dynamic> toJson() => _$SignupResponseBodyToJson(this);
}

@JsonSerializable()
class AuthData {
  final User? user;
  final String? accessToken;
  final String? expiresAt;

  AuthData({
    this.user,
    this.accessToken,
    this.expiresAt,
  });

  factory AuthData.fromJson(Map<String, dynamic> json) =>
      _$AuthDataFromJson(json);

  Map<String, dynamic> toJson() => _$AuthDataToJson(this);
}

@JsonSerializable()
class User {
  final String? id;
  final String? email;
  final String? fullName;
  final String? createdAt;

  User({
    this.id,
    this.email,
    this.fullName,
    this.createdAt,
  });

  factory User.fromJson(Map<String, dynamic> json) =>
      _$UserFromJson(json);

  Map<String, dynamic> toJson() => _$UserToJson(this);
}