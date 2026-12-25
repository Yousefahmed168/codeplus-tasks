import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/my_icons.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/theme/style_atoms.dart';
import '../../../../core/widgets/custom_text_form_field.dart';
import '../../../../i18n/strings.g.dart';

/// Divider between rows of the personal information card.
class ProfileRowDivider extends StatelessWidget {
  const ProfileRowDivider({super.key});

  @override
  Widget build(BuildContext context) => Divider(
    height: 1.h,
    indent: 16.w,
    endIndent: 16.w,
    color: AppColors.divider,
  );
}

/// Row that swaps to an inline text field while it is being edited.
class EditableProfileInfoRow extends StatelessWidget {
  const EditableProfileInfoRow({
    super.key,
    required this.label,
    required this.controller,
    required this.focusNode,
    required this.isEditing,
    required this.onEdit,
    required this.onStopEditing,
    this.keyboardType,
    this.textInputAction,
  });

  final String label;
  final TextEditingController controller;
  final FocusNode focusNode;
  final bool isEditing;
  final VoidCallback onEdit;
  final VoidCallback onStopEditing;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;

  @override
  Widget build(BuildContext context) {
    if (isEditing) {
      return Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
        child: Row(
          children: [
            Expanded(
              child: CustomTextFormField(
                controller: controller,
                focusNode: focusNode,
                hintText: label,
                keyboardType: keyboardType,
                textInputAction: textInputAction,
              ),
            ),
            4.horizontalSpace,
            IconButton(
              onPressed: onStopEditing,
              icon: Icon(
                MyIcons.checkCircleRounded,
                color: AppColors.primary,
                size: 26.r,
              ),
            ),
          ],
        ),
      );
    }

    final value = controller.text.trim();

    return InkWell(
      onTap: onEdit,
      borderRadius: BorderRadius.circular(16.r),
      child: ProfileInfoRowBody(
        label: label,
        value: value.isEmpty ? t.common.notProvided : value,
        showEditIcon: true,
      ),
    );
  }
}

/// Read-only row (no pencil action).
class ReadOnlyProfileInfoRow extends StatelessWidget {
  const ReadOnlyProfileInfoRow({
    super.key,
    required this.label,
    required this.value,
  });

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return ProfileInfoRowBody(
      label: label,
      value: value,
      showEditIcon: false,
    );
  }
}

/// Row whose value is chosen through a picker rather than typed.
class PickerProfileInfoRow extends StatelessWidget {
  const PickerProfileInfoRow({
    super.key,
    required this.label,
    required this.value,
    required this.onTap,
  });

  final String label;
  final String value;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16.r),
      child: ProfileInfoRowBody(
        label: label,
        value: value,
        showEditIcon: true,
      ),
    );
  }
}

class ProfileInfoRowBody extends StatelessWidget {
  const ProfileInfoRowBody({
    super.key,
    required this.label,
    required this.value,
    required this.showEditIcon,
  });

  final String label;
  final String value;
  final bool showEditIcon;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: context.regular12.textSecondary),
                4.verticalSpace,
                Text(
                  value,
                  style: context.medium16.textPrimary,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          if (showEditIcon) ...[
            8.horizontalSpace,
            Icon(
              MyIcons.editOutlined,
              color: AppColors.primary,
              size: 20.r,
            ),
          ],
        ],
      ),
    );
  }
}
