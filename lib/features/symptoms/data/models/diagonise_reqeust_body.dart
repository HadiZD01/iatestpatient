import 'package:json_annotation/json_annotation.dart';

part 'diagonise_reqeust_body.g.dart';

@JsonSerializable()
class DiagnosisRequestBody {
  final String symptoms;

  DiagnosisRequestBody({
    required this.symptoms,
  });

  // من أجل تحويل الكائن إلى JSON قبل إرساله في الـ POST request
  factory DiagnosisRequestBody.fromJson(Map<String, dynamic> json) =>
      _$DiagnosisRequestBodyFromJson(json);

  Map<String, dynamic> toJson() => _$DiagnosisRequestBodyToJson(this);
}