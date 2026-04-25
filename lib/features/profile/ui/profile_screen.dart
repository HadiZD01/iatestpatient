import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iatestpatient/core/helpers/extensions.dart';
import 'package:iatestpatient/core/helpers/shared_pref_helper.dart';
import 'package:iatestpatient/core/l10n/app_localizations.dart';
import 'package:iatestpatient/core/l10n/logic/locale_cubit.dart';
import 'package:iatestpatient/core/routing/routes.dart';
import 'package:iatestpatient/core/theming/colors.dart';
import 'package:iatestpatient/core/theming/styles.dart';
import 'package:iatestpatient/features/login/data/models/login_response_body.dart';
import 'package:iatestpatient/features/profile/data/models/profile_data_response_body.dart';
import 'package:iatestpatient/features/profile/ui/widgets/profile_widgets.dart';

class ProfileScreen extends StatelessWidget {
  final ProfileDataResponseBody? profileDataResponseBody;

  const ProfileScreen({super.key, this.profileDataResponseBody});

  @override
  Widget build(BuildContext context) {
    final local = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(local.profile, style: TextStyles.font18DarkBlueBold),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: Column(
          children: [
            SizedBox(height: 20.h),
            ProfileHeader(data: profileDataResponseBody),
            SizedBox(height: 30.h),

            ProfileMenuTile(
              icon: Icons.person_outline,
              title: local.personal_information,
              onTap: () {
                context.pushNamed(Routes.personalInfoScreen);
                print("Personal Information tapped");
              },
            ),

            ProfileMenuTile(
              icon: Icons.help_outline,
              title: local.help_center,
              onTap: () {
                context.pushNamed(Routes.helpSupportScreen);
              },
            ),
            ProfileMenuTile(
              icon: Icons.language_outlined,
              title: local.change_language,
              trailingText: Text(
                Localizations.localeOf(context).languageCode == 'ar'
                    ? "العربية"
                    : "English",
                style: TextStyles.font14BlueSemiBold,
              ),
              onTap: () {
                _showLanguageBottomSheet(context);
              },
            ),

            SizedBox(height: 250.h),

            ProfileMenuTile(
              icon: Icons.logout,
              title: local.logout,
              color: Colors.red,
              onTap: () {
                SharedPrefHelper.clearAllData().then((_) {
                  context.pushNamedAndRemoveUntil(
                    Routes.loginscreen,
                    (route) => false,
                  );
                });
              },
            ),
          ],
        ),
      ),
    );
  }

  void _showLanguageBottomSheet(BuildContext context) {
    final local = AppLocalizations.of(context)!;

    showModalBottomSheet(
      context: context,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(25.r)),
      ),
      builder: (context) {
        return Container(
          padding: EdgeInsets.symmetric(vertical: 20.h, horizontal: 20.w),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                local.select_language,
                style: TextStyles.font18DarkBlueSemiBold,
              ),
              SizedBox(height: 20.h),
              _languageOption(
                context,
                title: "English",
                isSelected:
                    Localizations.localeOf(context).languageCode == 'en',
                onTap: () {
                  context.read<LocaleCubit>().changeLanguage('en');
                  Navigator.pop(context);
                },
              ),
              const Divider(),
              _languageOption(
                context,
                title: "العربية",
                isSelected:
                    Localizations.localeOf(context).languageCode == 'ar',
                onTap: () {
                  context.read<LocaleCubit>().changeLanguage('ar');
                  Navigator.pop(context);
                },
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _languageOption(
    BuildContext context, {
    required String title,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return ListTile(
      title: Text(
        title,
        style: isSelected
            ? TextStyles.font16DarkBlueMedium.copyWith(
                color: ColorsApp.mainblue,
              )
            : TextStyles.font16DarkBlueMedium,
      ),
      trailing: isSelected
          ? const Icon(Icons.check_circle, color: ColorsApp.mainblue)
          : null,
      onTap: onTap,
    );
  }
}
