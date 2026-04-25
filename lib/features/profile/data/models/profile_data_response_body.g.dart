// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'profile_data_response_body.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ProfileResponse _$ProfileDataFromJson(Map<String, dynamic> json) =>
    ProfileResponse(
      success: json['success'] as bool?,
      data: json['data'] == null
          ? null
          : ProfileDataResponseBody.fromJson(
              json['data'] as Map<String, dynamic>,
            ),
    );

Map<String, dynamic> _$ProfileResponseToJson(ProfileResponse instance) =>
    <String, dynamic>{'success': instance.success, 'data': instance.data};

ProfileDataResponseBody _$ProfileDataResponseBodyFromJson(
  Map<String, dynamic> json,
) => ProfileDataResponseBody(
  id: json['id'] as String?,
  fullName: json['fullName'] as String?,
  email: json['email'] as String?,
  age: (json['age'] as num?)?.toInt(),
  bloodType: json['bloodType'] as String?,
  createdAt: json['createdAt'] == null
      ? null
      : DateTime.parse(json['createdAt'] as String),
  updatedAt: json['updatedAt'] == null
      ? null
      : DateTime.parse(json['updatedAt'] as String),
);

Map<String, dynamic> _$ProfileDataResponseBodyToJson(
  ProfileDataResponseBody instance,
) => <String, dynamic>{
  'id': instance.id,
  'fullName': instance.fullName,
  'email': instance.email,
  'age': instance.age,
  'bloodType': instance.bloodType,
  'createdAt': instance.createdAt?.toIso8601String(),
  'updatedAt': instance.updatedAt?.toIso8601String(),
};

LogoutResponseBody _$LogoutResponseBodyFromJson(Map<String, dynamic> json) =>
    LogoutResponseBody(message: json['message'] as String?);

Map<String, dynamic> _$LogoutResponseBodyToJson(LogoutResponseBody instance) =>
    <String, dynamic>{'message': instance.message};
