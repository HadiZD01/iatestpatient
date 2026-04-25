import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:iatestpatient/core/networking/api_error_model.dart';
import 'package:iatestpatient/features/symptoms/data/models/diagonise_response_body.dart';

part 'symptoms_state.freezed.dart';
@freezed
class SymptomsState<T> with _$SymptomsState<T> {
  const factory SymptomsState.initial() = _Initial;
  const factory SymptomsState.loading() = Loading;
  const factory SymptomsState.success(DiagnosisResponseBody data) = Success<T>;
  const factory SymptomsState.failure(ApiErrorModel apiErrorModel) = Error;
}
