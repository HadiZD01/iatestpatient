import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iatestpatient/core/networking/api_result.dart';
import 'package:iatestpatient/features/profile/data/models/profile_data_response_body.dart';
import 'package:iatestpatient/features/profile/data/repos/profile_data_repo.dart';
import 'package:iatestpatient/features/profile/logic/profile_state.dart';

class ProfileCubit extends Cubit<ProfileState> {
  ProfileDataRepo profileDataRepo;
  ProfileCubit(this.profileDataRepo) : super(ProfileState.initial());

  void emitGetProfileData() async {
    emit(ProfileState.loading());
    final response = await profileDataRepo.getProfile();
    if (isClosed) return;
    response.when(
      success: (profileResponse) {
        emit(ProfileState.success(profileResponse));
      },
      failure: (apiErrorModel) {
        emit(ProfileState.failure(apiErrorModel));
      },
    );
  }


  void updateProfile({int? age, String? bloodType}) async {
    emit(ProfileState.loading());
    final response = await profileDataRepo.updateProfile(
      age: age,
      bloodType: bloodType,
    );
    if (isClosed) return;
    response.when(
      success: (profileResponse) {
        emit(ProfileState.success(profileResponse));
      },
      failure: (apiErrorModel) {
        emit(ProfileState.failure(apiErrorModel));
      },
    );
  }

  

  // void emitLogOut() async {
  //   emit(ProfileState.loading());
  //   final response = await profileDataRepo.logOut();
  //   response.when(
  //     success: (data) {
  //       emit(ProfileState.logOutSuccess());
  //     },
  //     failure: (apiErrorModel) {
  //       emit(ProfileState.failure(apiErrorModel));
  //     },
  //   );
  // }
}
