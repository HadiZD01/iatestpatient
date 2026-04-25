import 'package:json_annotation/json_annotation.dart';

part 'diagonise_response_body.g.dart';

@JsonSerializable()
class DiagnosisResponseBody {
  final bool? success;
  final DiagnosisData? data;

  DiagnosisResponseBody({this.success, this.data});

  factory DiagnosisResponseBody.fromJson(Map<String, dynamic> json) =>
      _$DiagnosisResponseBodyFromJson(json);

  Map<String, dynamic> toJson() => _$DiagnosisResponseBodyToJson(this);
}

@JsonSerializable()
class DiagnosisData {
  final String? conversationalText;
  final List<Illness>? illnesses;
  final String? warning;
  final String? followup;

  DiagnosisData({
    this.conversationalText,
    this.illnesses,
    this.warning,
    this.followup,
  });

  factory DiagnosisData.fromJson(Map<String, dynamic> json) =>
      _$DiagnosisDataFromJson(json);

  Map<String, dynamic> toJson() => _$DiagnosisDataToJson(this);
}

@JsonSerializable()
class Illness {
  final String? name;
  final double? probability;

  Illness({this.name, this.probability});

  factory Illness.fromJson(Map<String, dynamic> json) =>
      _$IllnessFromJson(json);

  Map<String, dynamic> toJson() => _$IllnessToJson(this);
}
