import 'package:device_preview/device_preview.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iatestpatient/core/di/dependency_injection.dart';
import 'package:iatestpatient/core/helpers/constants.dart';
import 'package:iatestpatient/core/helpers/extensions.dart';
import 'package:iatestpatient/core/helpers/shared_pref_helper.dart';
import 'package:iatestpatient/core/routing/app_router.dart';
import 'package:iatestpatient/iaTesting.dart';

// استيراد الملف الخاص بالذكاء الاصطناعي لكي ننادي دالة التحميل

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // 1. إعداد الـ Dependency Injection
  setupDependencyInjection();

  // 2. تحميل نموذج الذكاء الاصطناعي (TFLite) هنا 👈
  // نستخدم getIt لجلب النسخة واستدعاء loadModel

  await ScreenUtil.ensureScreenSize();
  await checkedIfLoggedInUser();

  runApp(
    DevicePreview(
      enabled: !kReleaseMode,
      builder: (context) => Iatesting(appRouter: AppRouter()),
    ),
  );
}

checkedIfLoggedInUser() async {
  String userToken = await SharedPrefHelper.getSecuredString(
    SharedPrefKeys.userToken,
  );
  if (userToken.isNullOrEmpty()) {
    isLoggedIn = false;
  } else {
    isLoggedIn = true;
  }
}
