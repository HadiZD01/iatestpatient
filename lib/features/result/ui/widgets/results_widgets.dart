import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iatestpatient/core/l10n/app_localizations.dart';
import 'package:iatestpatient/core/theming/colors.dart';
import 'package:iatestpatient/core/theming/styles.dart';

class DiseaseResultCard extends StatelessWidget {
  final String diseaseName;
  final String confidence;

  const DiseaseResultCard({
    super.key,
    required this.diseaseName,
    required this.confidence,
  });

  @override
  Widget build(BuildContext context) {
    final local = AppLocalizations.of(context)!;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
        color: ColorsApp.mainblue.withOpacity(0.05),
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: ColorsApp.mainblue.withOpacity(0.1)),
      ),
      child: Column(
        children: [
          Text(local.predicted_condition, style: TextStyles.font16GrayMedium),
          SizedBox(height: 10.h),
          Text(
            diseaseName,
            style: TextStyles.font20DarkBlueBold,
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 10.h),
          Text(
            local.ai_confidence(confidence),
            style: TextStyles.font14BlueSemiBold,
          ),
        ],
      ),
    );
  }
}

class MedicalAdviceSection extends StatelessWidget {
  final String advice;

  const MedicalAdviceSection({super.key, required this.advice});

  @override
  Widget build(BuildContext context) {
    final local = AppLocalizations.of(context)!;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          local.medical_advice_title,
          style: TextStyles.font18DarkBlueSemiBold,
        ),
        SizedBox(height: 12.h),
        Container(
          padding: EdgeInsets.all(16.w),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12.r),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Text(advice, style: TextStyles.font13DarkBlueRegular),
        ),
      ],
    );
  }
}
