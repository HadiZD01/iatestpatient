import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iatestpatient/core/helpers/extensions.dart';
import 'package:iatestpatient/core/l10n/app_localizations.dart'; // استيراد الترجمة
import 'package:iatestpatient/core/l10n/logic/locale_cubit.dart';
import 'package:iatestpatient/core/routing/routes.dart';
import 'package:iatestpatient/core/theming/colors.dart';
import 'package:iatestpatient/core/theming/styles.dart';
import 'package:iatestpatient/core/widgets/app_text_button.dart';

class ChooseLanguageScreen extends StatelessWidget {
  const ChooseLanguageScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // جلب نصوص الترجمة للزر
    final local = AppLocalizations.of(context);

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 40.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                local?.chooseLanguageEn ?? 'Choose Your Language',
                style: TextStyles.font28DarkBlueBold,
              ),
              SizedBox(height: 8.h),
              Text(
                local?.choseBestLanguage ?? 'Chose The Best Language For You',
                style: TextStyles.font14GrayMedium,
              ),
              SizedBox(height: 40.h),

              _buildLanguageCard(
                context,
                title: 'English',
                subtitle: 'United States',
                langCode: 'en',
                icon: '🇺🇸',
              ),

              SizedBox(height: 16.h),

              _buildLanguageCard(
                context,
                title: 'العربية',
                subtitle: 'الجزائر / المنطقة العربية',
                langCode: 'ar',
                icon: '🇩🇿',
              ),

              const Spacer(),

              // زر الاستمرار المترجم
              AppTextButton(
                buttontext: local?.continue_button ?? 'Continue',
                onpressed: () {
                  context.pushNamed(Routes.onboardingscreen);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLanguageCard(
    BuildContext context, {
    required String title,
    required String subtitle,
    required String langCode,
    required String icon,
  }) {
    final bool isSelected =
        context.watch<LocaleCubit>().state.languageCode == langCode;

    return GestureDetector(
      onTap: () {
        context.read<LocaleCubit>().changeLanguage(langCode);
      },
      child: AnimatedContainer(
        // تحويله لـ AnimatedContainer لإضافة سلاسة
        duration: const Duration(milliseconds: 300),
        padding: EdgeInsets.all(16.w),
        decoration: BoxDecoration(
          color: isSelected
              ? ColorsApp.mainblue.withOpacity(0.05)
              : Colors.white,
          borderRadius: BorderRadius.circular(16.r),
          border: Border.all(
            color: isSelected ? ColorsApp.mainblue : ColorsApp.LigherGray,
            width: isSelected ? 2 : 1,
          ),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: ColorsApp.mainblue.withOpacity(0.1),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ]
              : [],
        ),
        child: Row(
          children: [
            Text(icon, style: TextStyle(fontSize: 24.sp)),
            SizedBox(width: 16.w),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: TextStyles.font16DarkBlueBold),
                Text(subtitle, style: TextStyles.font12GrayRegular),
              ],
            ),
            const Spacer(),
            if (isSelected)
              const Icon(Icons.check_circle, color: ColorsApp.mainblue),
          ],
        ),
      ),
    );
  }
}
