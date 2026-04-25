import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:iatestpatient/core/networking/api_error_model.dart';

part 'login_state.freezed.dart';
@freezed
class LoginState<T> with _$LoginState<T> {
  const factory LoginState.initial() = _Initial;
  const factory LoginState.loading() = Loading;
  const factory LoginState.success(T data) = Success<T>;
  const factory LoginState.failure(ApiErrorModel apiErrorModel) = Error;
}
