import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iatestpatient/core/helpers/extensions.dart';
import 'package:iatestpatient/core/l10n/app_localizations.dart';
import 'package:iatestpatient/core/routing/routes.dart';
import 'package:iatestpatient/core/theming/styles.dart';
import 'package:iatestpatient/core/widgets/app_text_button.dart';
import 'package:iatestpatient/features/symptoms/data/models/diagonise_response_body.dart';
import 'package:lottie/lottie.dart';

class DiagnosisResultScreen extends StatelessWidget {
  final DiagnosisData? data;

  const DiagnosisResultScreen({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    final local = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FD), 
      appBar: AppBar(
        title: Text(
          local.result_title,
          style: TextStyles.font18DarkBlueSemiBold,
        ),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.transparent,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 24.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Lottie.asset(
                  'assets/lotties/doctors.json',
                  height: 220.h,
                ),
              ),

              Text(
                data?.conversationalText ?? "",
                style: TextStyles.font14GrayRegular.copyWith(
                  color: Colors.black87,
                ),
              ),
              SizedBox(height: 24.h),

              // ترجمة "التشخيصات المحتملة"
              Text(local.possible_diagnoses, style: TextStyles.font16DarkBlueBold),
              SizedBox(height: 12.h),
              ...?data?.illnesses
                  ?.map((illness) => _buildIllnessCard(illness))
                  .toList(),

              SizedBox(height: 24.h),

              if (data?.warning != null) _buildWarningSection(data!.warning!),

              SizedBox(height: 24.h),

              if (data?.followup != null)
                _buildFollowUpSection(local, data!.followup!), // تمرير local

              SizedBox(height: 40.h),

              AppTextButton(
                buttontext: local.find_doctors,
                onpressed: () => context.pushNamed(Routes.historicscreen),
              ),

              SizedBox(height: 16.h),
              Center(
                child: Text(
                  local.disclaimer_note,
                  textAlign: TextAlign.center,
                  style: TextStyles.font13GrayRegular,
                ),
              ),
              SizedBox(height: 40.h),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildIllnessCard(Illness illness) {
    double prob = illness.probability ?? 0.0;
    return Container(
      margin: EdgeInsets.only(bottom: 12.h),
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(illness.name ?? "", style: TextStyles.font14BlueSemiBold),
              Text(
                "${(prob * 100).toStringAsFixed(0)}%",
                style: TextStyles.font14BlueSemiBold,
              ),
            ],
          ),
          SizedBox(height: 8.h),
          LinearProgressIndicator(
            value: prob,
            backgroundColor: Colors.grey[200],
            color: prob > 0.7 ? Colors.redAccent : Colors.blueAccent,
            minHeight: 6.h,
            borderRadius: BorderRadius.circular(10),
          ),
        ],
      ),
    );
  }

  Widget _buildWarningSection(String warning) {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF3F3),
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: Colors.red.withOpacity(0.1)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.warning_amber_rounded, color: Colors.redAccent),
          SizedBox(width: 12.w),
          Expanded(
            child: Text(
              warning,
              style: TextStyles.font13GrayRegular.copyWith(
                color: Colors.red[900],
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFollowUpSection(AppLocalizations local, String followup) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // ترجمة "الخطوات القادمة"
        Text(local.next_steps, style: TextStyles.font16DarkBlueBold),
        SizedBox(height: 8.h),
        Text(followup, style: TextStyles.font14GrayRegular),
      ],
    );
  }
}