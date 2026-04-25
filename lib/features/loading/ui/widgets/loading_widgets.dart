import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iatestpatient/core/l10n/app_localizations.dart';
import 'package:iatestpatient/core/theming/colors.dart';
import 'package:iatestpatient/core/theming/styles.dart';

class LoadingAnimation extends StatelessWidget {
  const LoadingAnimation({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(
            height: 150.h,
            width: 150.w,
            child: Stack(
              alignment: Alignment.center,
              children: [
                Text('data'),
                CircularProgressIndicator(
                  strokeWidth: 50,
                  valueColor: AlwaysStoppedAnimation<Color>(ColorsApp.mainblue),
                  backgroundColor: ColorsApp.mainblue.withOpacity(0.1),
                ),
                Icon(
                  Icons.psychology_outlined,
                  size: 60,
                  color: ColorsApp.mainblue,
                ),
              ],
            ),
          ),
          SizedBox(height: 40.h),
          const AnimatedLoadingText(),
        ],
      ),
    );
  }
}

class AnimatedLoadingText extends StatelessWidget {
  const AnimatedLoadingText({super.key});

  @override
  Widget build(BuildContext context) {
    final local = AppLocalizations.of(context)!;  

    return SizedBox(
      height: 50.h,
      child: DefaultTextStyle(
        style: TextStyles.font16DarkBlueMedium,
        child: AnimatedTextKit(
          repeatForever: true,
          animatedTexts: [
            FadeAnimatedText(local.loading_step1),
            FadeAnimatedText(local.loading_step2),
            FadeAnimatedText(local.loading_step3),
            FadeAnimatedText(local.loading_step4),
          ],
        ),
      ),
    );
  }
}
