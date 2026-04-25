import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iatestpatient/core/helpers/extensions.dart';
import 'package:iatestpatient/core/l10n/app_localizations.dart';
import 'package:iatestpatient/core/routing/routes.dart';
import 'package:iatestpatient/core/theming/colors.dart';
import 'package:iatestpatient/core/theming/styles.dart';
import 'package:iatestpatient/features/home/ui/widgets/home_widgets.dart';
import 'package:iatestpatient/features/profile/data/models/profile_data_response_body.dart';
import 'package:iatestpatient/features/profile/logic/profile_cubit.dart';
import 'package:iatestpatient/features/profile/logic/profile_state.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final local = AppLocalizations.of(context)!;

    ProfileDataResponseBody? profileData;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: false,
        title: BlocBuilder<ProfileCubit, ProfileState>(
          buildWhen: (previous, current) => current is ProfileSuccess,
          builder: (context, state) {
            String name = "Guest";
            state.maybeWhen(
              success: (data) => name = data.data?.fullName ?? "Guest",
              orElse: () {},
            );

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "${local.home_hello} $name",
                  style: TextStyles.font18DarkBlueBold,
                ),
                Text(
                  local.home_check_status,
                  style: TextStyles.font12GrayRegular,
                ),
              ],
            );
          },
        ),
        actions: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: GestureDetector(
              onTap: () {
                context.pushNamed(Routes.profilescreen, arguments: profileData);
              },
              child: CircleAvatar(
                radius: 20.r,
                backgroundColor: ColorsApp.mainblue.withOpacity(0.1),
                child: const Icon(
                  Icons.person_2_rounded,
                  color: ColorsApp.mainblue,
                ),
              ),
            ),
          ),
        ],
      ),
      body: BlocBuilder<ProfileCubit, ProfileState>(
        builder: (context, state) {
          String? age;
          String? bloodType;

          state.maybeWhen(
            success: (data) {
              profileData = data.data;
              age = data.data?.age?.toString();
              bloodType = data.data?.bloodType;
            },
            orElse: () {},
          );

          return SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 20.h),
                const HomeAiHeroCard(),
                SizedBox(height: 25.h),
                Row(
                  children: [
                    Expanded(
                      child: ProfileInfoCard(
                        label: local.age,
                        value: age != null ? "$age ${local.years}" : "--",
                        icon: Icons.calendar_today_outlined,
                        color: Colors.blueAccent,
                      ),
                    ),
                    SizedBox(width: 15.w),
                    Expanded(
                      child: ProfileInfoCard(
                        label: local.bloodType,
                        value: bloodType ?? '--',
                        icon: Icons.bloodtype_outlined,
                        color: Colors.redAccent,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 25.h),
                SectionHeader(title: local.home_health_tips, onSeeAll: () {}),
                SizedBox(height: 20.h),
                _buildDailyTipCard(local.home_tip_water),
                SizedBox(height: 20.h),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildDailyTipCard(String tip) {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Colors.orange.withOpacity(0.1),
            Colors.orange.withOpacity(0.05),
          ],
        ),
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: Colors.orange.withOpacity(0.1)),
      ),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(8.w),
            decoration: const BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.lightbulb_outline, color: Colors.orange),
          ),
          SizedBox(width: 12.w),
          Expanded(child: Text(tip, style: TextStyles.font13DarkBlueRegular)),
        ],
      ),
    );
  }
}
