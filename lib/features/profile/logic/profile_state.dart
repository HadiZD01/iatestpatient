import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:iatestpatient/core/networking/api_error_model.dart';
import 'package:iatestpatient/features/profile/data/models/profile_data_response_body.dart';

part 'profile_state.freezed.dart';

@freezed
class ProfileState<T> with _$ProfileState<T> {
  const factory ProfileState.initial() = _Initial;
  const factory ProfileState.loading() = ProfileLoading;
  const factory ProfileState.success(ProfileResponse profileResponse) =
      ProfileSuccess;
  const factory ProfileState.failure(ApiErrorModel apiErrorModel) =
      ProfileError;
  const factory ProfileState.updateLoading() = ProfileUpdateLoading;
  const factory ProfileState.updateSuccess(ProfileResponse profileResponse) =
      ProfileUpdateSuccess;
  const factory ProfileState.updateError(ApiErrorModel apiErrorModel) =
      ProfileUpdateError;
  const factory ProfileState.logOutSuccess() = LogOutSuccess;
}
