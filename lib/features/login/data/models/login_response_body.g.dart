// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'login_response_body.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LoginResponseBody _$LoginResponseBodyFromJson(Map<String, dynamic> json) =>
    LoginResponseBody(
      success: json['success'] as bool?,
      data: json['data'] == null
          ? null
          : AuthData.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$LoginResponseBodyToJson(LoginResponseBody instance) =>
    <String, dynamic>{'success': instance.success, 'data': instance.data};

AuthData _$AuthDataFromJson(Map<String, dynamic> json) => AuthData(
  user: json['user'] == null
      ? null
      : UserData.fromJson(json['user'] as Map<String, dynamic>),
  accessToken: json['accessToken'] as String?,
  expiresAt: json['expiresAt'] as String?,
);

Map<String, dynamic> _$AuthDataToJson(AuthData instance) => <String, dynamic>{
  'user': instance.user,
  'accessToken': instance.accessToken,
  'expiresAt': instance.expiresAt,
};

UserData _$UserDataFromJson(Map<String, dynamic> json) => UserData(
  id: json['id'] as String?,
  email: json['email'] as String?,
  fullName: json['fullName'] as String?,
  createdAt: json['createdAt'] as String?,
  age: (json['age'] as num?)?.toInt(),
  bloodType: json['bloodType'] as String?,
);

Map<String, dynamic> _$UserDataToJson(UserData instance) => <String, dynamic>{
  'id': instance.id,
  'email': instance.email,
  'fullName': instance.fullName,
  'age': instance.age,
  'bloodType': instance.bloodType,
  'createdAt': instance.createdAt,
};
