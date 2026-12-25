import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/theme/colors.dart';
import '../../../../core/widgets/main_button.dart';
import '../../../../i18n/strings.g.dart';

/// Full-width save action pinned below the scrollable profile form.
class PatientProfileBottomBar extends StatelessWidget {
  const PatientProfileBottomBar({
    super.key,
    required this.isSaving,
    required this.onSave,
  });

  final bool isSaving;
  final VoidCallback? onSave;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.bottomCenter,
          end: Alignment.topCenter,
          colors: [
            AppColors.primary.withValues(alpha: 0.14),
            AppColors.surface,
          ],
        ),
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 560),
          child: Padding(
            padding: EdgeInsets.fromLTRB(20.w, 16.h, 20.w, 16.h),
            child: MainButton(
              text: isSaving ? t.common.loading : t.common.continueBtn,
              onPressed: onSave,
            ),
          ),
        ),
      ),
    );
  }
}
