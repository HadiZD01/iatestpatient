import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iatestpatient/core/helpers/extensions.dart';
import 'package:iatestpatient/core/l10n/app_localizations.dart'; // استيراد ملف الترجمة
import 'package:iatestpatient/core/theming/colors.dart';
import 'package:iatestpatient/core/theming/styles.dart';

class HelpSupportScreen extends StatelessWidget {
  const HelpSupportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // تعريف كائن الترجمة
    final local = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FE),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Colors.black),
          onPressed: () => context.pop(),
        ),
        // استخدام الترجمة للعنوان
        title: Text(
          local.help_center,
          style: TextStyles.font18DarkBlueSemiBold,
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 24.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 20.h),
              _buildSupportHeader(local), // تمرير كائن الترجمة
              SizedBox(height: 30.h),
              Text(local.contact_us, style: TextStyles.font16DarkBlueBold),
              SizedBox(height: 16.h),
              _buildContactCards(local),
              SizedBox(height: 30.h),
              Text(local.faqs, style: TextStyles.font16DarkBlueBold),
              SizedBox(height: 16.h),
              _buildFAQList(local),
              SizedBox(height: 40.h),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSupportHeader(AppLocalizations local) {
    return Container(
      padding: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
        color: ColorsApp.mainblue,
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "${local.hi} , ${local.how_can_we_help}",
            style: TextStyles.font18DarkBlueSemiBold.copyWith(
              color: Colors.white,
            ),
          ),
          SizedBox(height: 10.h),
          Text(
            local.support_subtitle,
            style: TextStyles.font12BlueRegular.copyWith(
              color: Colors.white.withOpacity(0.8),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildContactCards(AppLocalizations local) {
    return Row(
      children: [
        _contactItem(
          icon: Icons.chat_bubble_outline,
          title: local.chat,
          color: Colors.orange,
        ),
        SizedBox(width: 15.w),
        _contactItem(
          icon: Icons.email_outlined,
          title: local.email,
          color: ColorsApp.mainblue,
        ),
        SizedBox(width: 15.w),
        _contactItem(
          icon: Icons.phone_in_talk_outlined,
          title: local.call,
          color: Colors.green,
        ),
      ],
    );
  }

  Widget _contactItem({
    required IconData icon,
    required String title,
    required Color color,
  }) {
    return Expanded(
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 20.h),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(15.r),
          boxShadow: [
            BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 10),
          ],
        ),
        child: Column(
          children: [
            Icon(icon, color: color, size: 28.sp),
            SizedBox(height: 8.h),
            Text(title, style: TextStyles.font14DarkBlueMedium),
          ],
        ),
      ),
    );
  }

  Widget _buildFAQList(AppLocalizations local) {
    // قائمة الأسئلة مترجمة
    final faqs = [
      {"q": local.faq_q1, "a": local.faq_a1},
      {"q": local.faq_q2, "a": local.faq_a2},
      {"q": local.faq_q3, "a": local.faq_a3},
    ];

    return Column(
      children: faqs
          .map(
            (faq) => Container(
              margin: EdgeInsets.only(bottom: 12.h),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(15.r),
              ),
              child: ExpansionTile(
                iconColor: ColorsApp.mainblue,
                title: Text(faq['q']!, style: TextStyles.font14DarkBlueMedium),
                children: [
                  Padding(
                    padding: EdgeInsets.fromLTRB(16.w, 0, 16.w, 16.h),
                    child: Text(
                      faq['a']!,
                      style: TextStyles.font12BlueRegular.copyWith(
                        color: Colors.grey[600],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          )
          .toList(),
    );
  }
}
