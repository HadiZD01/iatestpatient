import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iatestpatient/core/l10n/app_localizations.dart';
import 'package:iatestpatient/core/theming/colors.dart';
import 'package:iatestpatient/core/theming/styles.dart';

class SignUpHeader extends StatelessWidget {
  const SignUpHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final local = AppLocalizations.of(context)!; 

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(
              padding: EdgeInsets.all(12.w),
              decoration: BoxDecoration(
                color: ColorsApp.mainblue.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12.r),
              ),
              child: Icon(
                Icons.person_add_outlined,
                color: ColorsApp.mainblue,
                size: 30.sp,
              ),
            ),
            Expanded(
              child: Text(
                local.signup_title,
                textAlign: TextAlign.end, 
                style: TextStyles.font28BlueBold,
              ),
            ),
          ],
        ),
        SizedBox(height: 24.h),
        Text(
          local.signup_desc,
          style: TextStyles.font14GrayMedium,
        ),
      ],
    );
  }
}

class CreativeTermsText extends StatelessWidget {
  const CreativeTermsText({super.key});

  @override
  Widget build(BuildContext context) {
    final local = AppLocalizations.of(context)!;

    return Row(
      children: [
        Icon(
          Icons.check_circle_outline,
          size: 20.sp,
          color: ColorsApp.mainblue,
        ),
        SizedBox(width: 8.w),
        Expanded(
          child: RichText(
            text: TextSpan(
              children: [
                TextSpan(
                  text: local.terms_agree,
                  style: TextStyles.font12GrayRegular,
                ),
                TextSpan(
                  text: local.terms_service,
                  style: TextStyles.font12GrayMedium.copyWith(color: ColorsApp.mainblue),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}