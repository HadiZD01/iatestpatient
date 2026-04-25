import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iatestpatient/core/di/dependency_injection.dart';
import 'package:iatestpatient/core/l10n/choose_language_screen.dart';
import 'package:iatestpatient/core/routing/routes.dart';
import 'package:iatestpatient/features/historique/ui/history_screen.dart';
import 'package:iatestpatient/features/home/ui/home_screen.dart';
import 'package:iatestpatient/features/loading/ui/loading_screen.dart';
import 'package:iatestpatient/features/login/data/models/login_response_body.dart';
import 'package:iatestpatient/features/login/logic/login_cubit.dart';
import 'package:iatestpatient/features/login/ui/login_screen.dart';
import 'package:iatestpatient/features/onBoarding/onboarding_screen.dart';
import 'package:iatestpatient/features/profile/data/models/profile_data_response_body.dart';
import 'package:iatestpatient/features/profile/logic/profile_cubit.dart';
import 'package:iatestpatient/features/profile/ui/profile_screen.dart';
import 'package:iatestpatient/features/profile/ui/widgets/HelpSupportScreen.dart';
import 'package:iatestpatient/features/profile/ui/widgets/personalinfobuild.dart';
import 'package:iatestpatient/features/result/ui/results_screen.dart';
import 'package:iatestpatient/features/signup/logic/signup_cubit.dart';
import 'package:iatestpatient/features/signup/ui/sign_up_screen.dart';
import 'package:iatestpatient/features/symptoms/logic/symptoms_cubit.dart';
import 'package:iatestpatient/features/symptoms/ui/symptoms_screen.dart';

class AppRouter {
  Route? generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case Routes.onboardingscreen:
        return MaterialPageRoute(builder: (_) => const OnboardingScreen());
      case Routes.symptomsscreen:
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (context) => getIt<SymptomsCubit>(),
            child: const SymptomsScreen(),
          ),
        );
      case Routes.loadingScreen:
        return MaterialPageRoute(builder: (_) => const LoadingScreen());
      case Routes.historicscreen:
        return MaterialPageRoute(builder: (_) => const HistoryScreen());
      case Routes.profilescreen:
        final profileData = settings.arguments as ProfileDataResponseBody?;
        return MaterialPageRoute(
          builder: (_) => ProfileScreen(profileDataResponseBody: profileData),
        );
      case Routes.signupscreen:
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (context) => getIt<SignUpCubit>(),
            child: const SignUpScreen(),
          ),
        );
      case Routes.loginscreen:
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (context) => getIt<LoginCubit>(),
            child: const LoginScreen(),
          ),
        );
      // case Routes.homescreen:
      //   final loginResponse = settings.arguments as LoginResponseBody?;

      //   return MaterialPageRoute(
      //     builder: (_) => BlocProvider(
      //       create: (context) => getIt<ProfileCubit>()..emitGetProfileData(),
      //       child: HomeScreen(loginResponseBody: loginResponse),
      //     ),
      //   );

      case Routes.homescreen:
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            // استدعاء جلب البيانات مباشرة عند إنشاء الكيوبيت
            create: (context) => getIt<ProfileCubit>()..emitGetProfileData(),
            child: const HomeScreen(),
          ),
        );
      case Routes.choseLanguageScreen:
        return MaterialPageRoute(builder: (_) => const ChooseLanguageScreen());
      case Routes.helpSupportScreen:
        return MaterialPageRoute(builder: (_) => const HelpSupportScreen());
      case Routes.resultscreen:
        return MaterialPageRoute(
          builder: (_) => const DiagnosisResultScreen(data: null),
        );
      case Routes.personalInfoScreen:
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (context) => getIt<ProfileCubit>()..emitGetProfileData(),
            child: const Personalinfobuild(),
          ),
        );
      default:
        return null;
    }
  }
}
