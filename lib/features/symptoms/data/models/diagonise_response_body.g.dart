// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'diagonise_response_body.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DiagnosisResponseBody _$DiagnosisResponseBodyFromJson(
  Map<String, dynamic> json,
) => DiagnosisResponseBody(
  success: json['success'] as bool?,
  data: json['data'] == null
      ? null
      : DiagnosisData.fromJson(json['data'] as Map<String, dynamic>),
);

Map<String, dynamic> _$DiagnosisResponseBodyToJson(
  DiagnosisResponseBody instance,
) => <String, dynamic>{'success': instance.success, 'data': instance.data};

DiagnosisData _$DiagnosisDataFromJson(Map<String, dynamic> json) =>
    DiagnosisData(
      conversationalText: json['conversationalText'] as String?,
      illnesses: (json['illnesses'] as List<dynamic>?)
          ?.map((e) => Illness.fromJson(e as Map<String, dynamic>))
          .toList(),
      warning: json['warning'] as String?,
      followup: json['followup'] as String?,
    );

Map<String, dynamic> _$DiagnosisDataToJson(DiagnosisData instance) =>
    <String, dynamic>{
      'conversationalText': instance.conversationalText,
      'illnesses': instance.illnesses,
      'warning': instance.warning,
      'followup': instance.followup,
    };

Illness _$IllnessFromJson(Map<String, dynamic> json) => Illness(
  name: json['name'] as String?,
  probability: (json['probability'] as num?)?.toDouble(),
);

Map<String, dynamic> _$IllnessToJson(Illness instance) => <String, dynamic>{
  'name': instance.name,
  'probability': instance.probability,
};
