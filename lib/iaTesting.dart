import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:device_preview/device_preview.dart';
import 'package:iatestpatient/core/helpers/constants.dart';
import 'package:iatestpatient/core/l10n/app_localizations.dart';
import 'package:iatestpatient/core/l10n/logic/locale_cubit.dart';
import 'package:iatestpatient/core/routing/app_router.dart';
import 'package:iatestpatient/core/routing/routes.dart';
import 'package:iatestpatient/core/theming/colors.dart';

class Iatesting extends StatelessWidget {
  final AppRouter appRouter;
  const Iatesting({super.key, required this.appRouter});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => LocaleCubit(),
      child: ScreenUtilInit(
        designSize: const Size(390, 884),
        minTextAdapt: true,
        splitScreenMode: true,
        builder: (context, child) {
          return BlocBuilder<LocaleCubit, Locale>(
            builder: (context, locale) {
              return MaterialApp(
                debugShowCheckedModeBanner: false,
                locale: locale,

                supportedLocales: AppLocalizations.supportedLocales,
                localizationsDelegates: const [
                  AppLocalizations.delegate,
                  GlobalMaterialLocalizations.delegate,
                  GlobalWidgetsLocalizations.delegate,
                  GlobalCupertinoLocalizations.delegate,
                ],

                builder: (context, widget) {
                  widget = DevicePreview.appBuilder(context, widget);
                  return widget;
                },
                theme: ThemeData(
                  primaryColor: ColorsApp.mainblue,
                  scaffoldBackgroundColor: Colors.white,
                ),
                initialRoute: Routes.choseLanguageScreen,
                //   isLoggedIn
                // ? Routes.homescreen
                // : Routes.onboardingscreen,
                onGenerateRoute: appRouter.generateRoute,
              );
            },
          );
        },
      ),
    );
  }
}
