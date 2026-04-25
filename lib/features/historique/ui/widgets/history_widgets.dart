import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iatestpatient/core/l10n/app_localizations.dart';
import 'package:iatestpatient/core/theming/colors.dart';
import 'package:iatestpatient/core/theming/styles.dart';

class HistoryItemCard extends StatelessWidget {
  final String diseaseName;
  final String date;
  final String accuracy;

  const HistoryItemCard({
    super.key,
    required this.diseaseName,
    required this.date,
    required this.accuracy,
  });

  @override
  Widget build(BuildContext context) {
    final local = AppLocalizations.of(context)!;

    Color getStatusColor() {
      double score = double.tryParse(accuracy) ?? 0;
      if (score >= 90) return const Color(0xFF10B981); // Emerald Green
      if (score >= 70) return ColorsApp.mainblue;
      return const Color(0xFFF59E0B); // Amber
    }

    return Container(
      margin: EdgeInsets.only(bottom: 16.h),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20.r), 
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 15,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20.r),
        child: Stack(
          children: [
            Positioned(
              left: 0,
              top: 0,
              bottom: 0,
              width: 5.w,
              child: Container(color: getStatusColor()),
            ),
            Padding(
              padding: EdgeInsets.fromLTRB(20.w, 16.h, 16.w, 16.h),
              child: Row(
                children: [
                  Container(
                    height: 50.h,
                    width: 50.w,
                    decoration: BoxDecoration(
                      color: getStatusColor().withOpacity(0.1),
                      borderRadius: BorderRadius.circular(14.r),
                    ),
                    child: Icon(
                      Icons.analytics_outlined,
                      color: getStatusColor(),
                      size: 24.sp,
                    ),
                  ),
                  SizedBox(width: 15.w),
                  // النصوص
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          diseaseName,
                          style: TextStyles.font16DarkBlueBold.copyWith(
                            letterSpacing: -0.5,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        SizedBox(height: 5.h),
                        Row(
                          children: [
                            Icon(
                              Icons.calendar_today_outlined,
                              size: 12.sp,
                              color: Colors.grey,
                            ),
                            SizedBox(width: 5.w),
                            Text(
                              date,
                              style: TextStyles.font12GrayMedium.copyWith(
                                color: Colors.grey.shade500,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 12.w,
                      vertical: 8.h,
                    ),
                    decoration: BoxDecoration(
                      color: getStatusColor().withOpacity(0.05),
                      borderRadius: BorderRadius.circular(12.r),
                      border: Border.all(
                        color: getStatusColor().withOpacity(0.1),
                      ),
                    ),
                    child: Column(
                      children: [
                        Text(
                          '$accuracy%',
                          style: TextStyles.font14BlueSemiBold.copyWith(
                            color: getStatusColor(),
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                        Text(
                          local.match_label.toUpperCase(),
                          style: TextStyle(
                            fontSize: 8.sp,
                            fontWeight: FontWeight.bold,
                            color: getStatusColor().withOpacity(0.6),
                            letterSpacing: 1,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
