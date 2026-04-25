import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:iatestpatient/core/l10n/app_localizations.dart';
import 'package:iatestpatient/core/theming/styles.dart';

class LoginHeader extends StatelessWidget {
  const LoginHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final local = AppLocalizations.of(context)!;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          local.login_welcome_title, 
          style: TextStyles.font30DarkBlueBold,
        ),
        SizedBox(height: 10.h),
        Text(
          local.login_welcome_desc, 
          style: TextStyles.font15GrayRegular,
        ),
      ],
    );
  }
}


