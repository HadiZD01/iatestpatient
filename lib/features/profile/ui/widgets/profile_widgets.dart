import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iatestpatient/core/theming/colors.dart';
import 'package:iatestpatient/core/theming/styles.dart';
import 'package:iatestpatient/features/profile/data/models/profile_data_response_body.dart';

class ProfileHeader extends StatelessWidget {
  final ProfileDataResponseBody? data;
  const ProfileHeader({super.key, this.data});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CircleAvatar(
          radius: 50.r,
          backgroundColor: ColorsApp.mainblue.withOpacity(0.1),
          child: Icon(Icons.person, size: 50.sp, color: ColorsApp.mainblue),
        ),
        SizedBox(height: 16.h),
        Text("${data?.fullName}", style: TextStyles.font18DarkBlueBold),
        SizedBox(height: 4.h),
        Text('${data?.email}', style: TextStyles.font12GrayRegular),
      ],
    );
  }
}

class ProfileMenuTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final VoidCallback onTap;
  final Color? color;
  final Text? trailingText;

  const ProfileMenuTile({
    super.key,
    required this.icon,
    required this.title,
    required this.onTap,

    this.color,
    this.trailingText,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Container(
        padding: EdgeInsets.all(8.w),
        decoration: BoxDecoration(
          color: (color ?? ColorsApp.mainblue).withOpacity(0.1),
          borderRadius: BorderRadius.circular(8.r),
        ),
        child: Icon(icon, color: color ?? ColorsApp.mainblue),
      ),
      title: Text(title, style: TextStyles.font14DarkBlueSemiBold),
      trailing: trailingText != null
          ? trailingText
          : Icon(Icons.arrow_forward_ios, size: 16.sp, color: ColorsApp.gray),
      onTap: onTap,
    );
  }
}
