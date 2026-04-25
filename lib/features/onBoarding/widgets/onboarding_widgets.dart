import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iatestpatient/core/theming/styles.dart';
import 'package:lottie/lottie.dart'; 

class OnboardingModel {
  final String lottieAsset;
  final String title;
  final String description;

  OnboardingModel({
    required this.lottieAsset,
    required this.title,
    required this.description,
  });
}

class OnboardingPageContent extends StatelessWidget {
  final OnboardingModel model;

  const OnboardingPageContent({super.key, required this.model});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Spacer(),
        Lottie.asset(
          model.lottieAsset,
          height: 300.h,
          fit: BoxFit.contain,
        ),
        const Spacer(),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: Column(
            children: [
              Text(
                model.title,
                textAlign: TextAlign.center,
                style: TextStyles.font28DarkBlueBold,
              ),
              SizedBox(height: 16.h),
              Text(
                model.description,
                textAlign: TextAlign.center,
                style: TextStyles.font16GrayRegular,
              ),
            ],
          ),
        ),
        const Spacer(flex: 2),
      ],
    );
  }
}