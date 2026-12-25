import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../core/routes/app_routes.dart';
import '../../core/services/local/shared_pref.dart';
import '../../core/theme/colors.dart';
import '../../core/theme/style_atoms.dart';
import '../../core/utils/app_images.dart';
import '../../core/widgets/widgets.dart';
import '../../i18n/strings.g.dart';
import 'onboarding_page_view.dart';

//  Data model

class _OnboardingPage {
  final String image;

  const _OnboardingPage({required this.image});
}

const _pages = [
  _OnboardingPage(image: AppImages.on1),
  _OnboardingPage(image: AppImages.on2),
  _OnboardingPage(image: AppImages.on3),
];

//  Screen

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _controller = PageController();
  int _currentPage = 0;

  @override
  void initState() {
    super.initState();
  }

  void _goToNextPage() {
    if (_currentPage < _pages.length - 1) {
      _controller.nextPage(
        duration: const Duration(milliseconds: 350),
        curve: Curves.easeInOut,
      );
    } else {
      _finishOnboarding();
    }
  }

  Future<void> _finishOnboarding() async {
    await SharedPref.setOnboardingShown();
    if (!mounted) return;
    context.go(AppRoutes.role);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isLast = _currentPage == _pages.length - 1;

    return AppBackground(
      child: Stack(
        children: [
          //  PageView
          PageView.builder(
            controller: _controller,
            itemCount: _pages.length,
            onPageChanged: (i) => setState(() => _currentPage = i),
            itemBuilder: (context, index) =>
                OnboardingPageView(image: _pages[index].image, index: index),
          ),

          //  Bottom controls
          Positioned(
            left: 24.w,
            right: 24.w,
            bottom: 40.h,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Dot indicators
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(
                    _pages.length,
                    (i) => AnimatedContainer(
                      duration: const Duration(milliseconds: 300),
                      margin: EdgeInsets.symmetric(horizontal: 4.w),
                      width: _currentPage == i ? 24.w : 8.w,
                      height: 8.h,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(4.r),
                        color: _currentPage == i
                            ? AppColors.primaryLight
                            : AppColors.surfaceDim,
                      ),
                    ),
                  ),
                ),
                24.verticalSpace,

                // Next / Get Started button
                SizedBox(
                  width: double.infinity,
                  height: 52.h,
                  child: MainButton(
                    text: isLast ? t.common.getStarted : t.common.next,
                    onPressed: _goToNextPage,
                  ),
                ),
                12.verticalSpace,

                // Skip button
                TextButton(
                  onPressed: _finishOnboarding,
                  child: Text(
                    t.common.skip,
                    style: context.regular14.textSecondary,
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
