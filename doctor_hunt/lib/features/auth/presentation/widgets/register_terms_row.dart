import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/my_icons.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/theme/style_atoms.dart';
import '../../../../i18n/strings.g.dart';

/// Terms & privacy agreement checkbox row of the registration form.
class RegisterTermsRow extends StatelessWidget {
  const RegisterTermsRow({
    super.key,
    required this.agreed,
    required this.onChanged,
  });

  final bool agreed;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        GestureDetector(
          onTap: () => onChanged(!agreed),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            width: 22.r,
            height: 22.r,
            decoration: BoxDecoration(
              color: agreed ? AppColors.primary : AppColors.transparent,
              border: Border.all(
                color: agreed ? AppColors.primary : AppColors.border,
                width: 2,
              ),
              borderRadius: BorderRadius.circular(6.r),
            ),
            child: agreed
                ? Icon(MyIcons.check, size: 14.r, color: AppColors.textOnPrimary)
                : null,
          ),
        ),
        10.horizontalSpace,
        Expanded(
          child: RichText(
            text: TextSpan(
              style: context.regular14.textSecondary,
              children: [
                TextSpan(text: t.auth.register.termsPrefix),
                TextSpan(
                  text: t.auth.register.terms,
                  style: context.semiBold14.primary,
                ),
                TextSpan(text: t.auth.register.termsAnd),
                TextSpan(
                  text: t.auth.register.privacy,
                  style: context.semiBold14.primary,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
