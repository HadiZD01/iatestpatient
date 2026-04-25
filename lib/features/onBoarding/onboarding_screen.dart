// onboarding_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iatestpatient/core/helpers/extensions.dart';
import 'package:iatestpatient/core/l10n/app_localizations.dart';
import 'package:iatestpatient/core/routing/routes.dart';
import 'package:iatestpatient/core/theming/colors.dart';
import 'package:iatestpatient/core/theming/styles.dart';
import 'package:iatestpatient/features/onBoarding/widgets/onboarding_widgets.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:lottie/lottie.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  bool isLastPage = false;

  @override
  Widget build(BuildContext context) {
    final local = AppLocalizations.of(context);

    if (local == null)
      return const Scaffold(body: Center(child: CircularProgressIndicator()));

    final List<OnboardingModel> pages = [
      OnboardingModel(
        lottieAsset: 'assets/lotties/doctor_ai.json',
        title: local.onboarding_title_1,
        description: local.onboarding_desc_1,
      ),
      OnboardingModel(
        lottieAsset: 'assets/lotties/medical_history.json',
        title: local.onboarding_title_2,
        description: local.onboarding_desc_2,
      ),
      OnboardingModel(
        lottieAsset: 'assets/lotties/connect_doctor.json',
        title: local.onboarding_title_3,
        description: local.onboarding_desc_3,
      ),
    ];

    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          PageView.builder(
            controller: _pageController,
            itemCount: pages.length,
            onPageChanged: (index) {
              setState(() {
                isLastPage = index == pages.length - 1;
              });
            },
            itemBuilder: (context, index) {
              return OnboardingPageContent(model: pages[index]);
            },
          ),

          if (!isLastPage)
            Positioned(
              top: 50.h,
              right: 20.w, 
              child: TextButton(
                onPressed: () => _pageController.jumpToPage(pages.length - 1),
                child: Text(local.skip, style: TextStyles.font14GrayRegular),
              ),
            ),

          Positioned(
            bottom: 50.h,
            left: 20.w,
            right: 20.w,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                SmoothPageIndicator(
                  controller: _pageController,
                  count: pages.length,
                  effect: ExpandingDotsEffect(
                    activeDotColor: ColorsApp.mainblue,
                    dotColor: ColorsApp.mainblue.withOpacity(0.2),
                    dotHeight: 8.h,
                    dotWidth: 8.w,
                    spacing: 5.w,
                  ),
                ),

                FloatingActionButton.extended(
                  onPressed: () {
                    if (isLastPage) {
                      context.pushNamed(Routes.loginscreen);
                    } else {
                      _pageController.nextPage(
                        duration: const Duration(milliseconds: 500),
                        curve: Curves.easeInOut,
                      );
                    }
                  },
                  backgroundColor: ColorsApp.mainblue,
                  label: Text(
                    isLastPage ? local.get_started : local.next,
                    style: TextStyles.font16WhiteSemiBold,
                  ),
                  icon: Icon(
                    isLastPage ? Icons.check : Icons.arrow_forward,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
