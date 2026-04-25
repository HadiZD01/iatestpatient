import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iatestpatient/core/theming/colors.dart';
import 'package:iatestpatient/features/login/ui/login_screen.dart';
import 'package:iatestpatient/features/profile/logic/profile_cubit.dart';
import 'package:iatestpatient/features/profile/logic/profile_state.dart';
import 'package:iatestpatient/features/profile/ui/widgets/PersonalInfoScreen.dart';

class ProfileDataBlocBuilder extends StatelessWidget {
  const ProfileDataBlocBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProfileCubit, ProfileState>(
      buildWhen: (previous, current) {
        return current is ProfileLoading ||
            current is ProfileSuccess ||
            current is ProfileError ||
            current is LogOutSuccess;
      },
      builder: (context, state) {
        return state.maybeWhen(
          loading: () {
            return CircularProgressIndicator(color: ColorsApp.mainblue);
          },
          success: (profileResponse) {
            return setUpSuccess(profileResponse);
          },
          failure: (apiErrorModel) {
            return setUpError();
          },
          logOutSuccess: () {
            return LoginScreen();
          },
          orElse: () {
            return SizedBox.shrink();
          },
        );
      },
    );
  }
}

Widget setUpSuccess(profileResponse) {
  return PersonalInfoScreen(profileResponse: profileResponse);
}

Widget setUpError() {
  return SizedBox.shrink();
}
