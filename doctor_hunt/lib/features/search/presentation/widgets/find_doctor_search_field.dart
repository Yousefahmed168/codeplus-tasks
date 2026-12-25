import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/my_icons.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/widgets/custom_text_form_field.dart';
import '../../../../i18n/strings.g.dart';

/// Search field with prefix search icon and suffix clear action.
class FindDoctorSearchField extends StatelessWidget {
  const FindDoctorSearchField({
    super.key,
    required this.controller,
    required this.onChanged,
    required this.onClear,
  });

  final TextEditingController controller;
  final ValueChanged<String> onChanged;
  final VoidCallback onClear;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      child: Row(
        children: [
          Expanded(
            child: CustomTextFormField(
              suffixIcon: GestureDetector(
                onTap: onClear,
                child: Icon(
                  MyIcons.closeRounded,
                  color: AppColors.textSecondary,
                  size: 20.r,
                ),
              ),
              prefixIcon: Icon(
                MyIcons.searchRounded,
                color: AppColors.success,
                size: 16.r,
              ),
              controller: controller,
              onChange: onChanged,
              textInputAction: TextInputAction.search,
              hintText: t.home.searchHint,
            ),
          ),
        ],
      ),
    );
  }
}
