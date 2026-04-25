import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:iatestpatient/core/helpers/extensions.dart';
import 'package:iatestpatient/core/l10n/app_localizations.dart';
import 'package:iatestpatient/core/routing/routes.dart';
import 'package:iatestpatient/core/theming/colors.dart';
import 'package:iatestpatient/core/theming/styles.dart';
import 'package:iatestpatient/core/widgets/app_text_button.dart';

class LoadingScreen extends StatelessWidget {
  const LoadingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final local = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 24.w),
          child: Column(
            children: [
              const Spacer(),
              const LoadingAnimation(),
              const Spacer(),
              Text(
                local.loading_desc,
                textAlign: TextAlign.center,
                style: TextStyles.font14GrayRegular,
              ),
              SizedBox(height: 40.h),
              // AppTextButton(
              //   buttontext: local.skip_test,
              //   onpressed: () {
              //     context.pushNamed(Routes.resultscreen);
              //   },
              // ),
              // SizedBox(height: 20.h),
            ],
          ),
        ),
      ),
    );
  }
}

class LoadingAnimation extends StatelessWidget {
  const LoadingAnimation({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(
            height: 120.h,
            width: 120.w,
            child: Stack(
              alignment: Alignment.center,
              children: [
                Container(
                  width: 120.w,
                  height: 120.h,
                  child: CircularProgressIndicator(
                    strokeWidth: 6.w,
                    valueColor: AlwaysStoppedAnimation<Color>(
                      ColorsApp.mainblue,
                    ),
                    backgroundColor: ColorsApp.mainblue.withOpacity(0.1),
                  ),
                ),
                Positioned(
                  child: Icon(
                    Icons.psychology,
                    size: 100.sp,
                    color: ColorsApp.mainblue,
                  ),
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
