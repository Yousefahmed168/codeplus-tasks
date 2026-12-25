import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../core/theme/colors.dart';
import '../../core/theme/style_atoms.dart';
import '../../i18n/strings.g.dart';

/// One onboarding slide: circular photo with title and description.
class OnboardingPageView extends StatelessWidget {
  final String image;
  final int index;

  const OnboardingPageView({
    super.key,
    required this.image,
    required this.index,
  });

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Column(
      children: [
        //  Top image section with teal arc background
        SizedBox(
          height: size.height * 0.52,
          width: double.infinity,
          child: Stack(
            alignment: Alignment.center,
            children: [
              // Circle: top-left on pages 0 & 2, top-right on page 1
              Positioned(
                top: -size.width * 0.35,
                left: index.isEven ? -size.width * 0.36 : null,
                right: index.isOdd ? -size.width * 0.36 : null,
                child: Container(
                  width: size.width * 1.1,
                  height: size.width * 1.1,
                  decoration: const BoxDecoration(
                    color: AppColors.primary,
                    shape: BoxShape.circle,
                  ),
                ),
              ),

              // Circular clipped photo
              Positioned(
                bottom: 0,
                child: Container(
                  width: size.width * 0.72,
                  height: size.width * 0.72,
                  decoration: const BoxDecoration(shape: BoxShape.circle),
                  child: ClipOval(
                    child: Image.asset(image, fit: BoxFit.cover),
                  ),
                ),
              ),
            ],
          ),
        ),

        32.verticalSpace,

        //  Text content
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 32.w),
          child: Column(
            children: [
              Text(
                t.onboarding.pages[index].title,
                textAlign: TextAlign.center,
                style: context.bold24.textPrimary,
              ),
              12.verticalSpace,
              Text(
                t.onboarding.pages[index].description,
                textAlign: TextAlign.center,
                style: context.regular14.textSecondary,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
