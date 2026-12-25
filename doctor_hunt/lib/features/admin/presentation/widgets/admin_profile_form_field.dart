import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/theme/style_atoms.dart';
import '../../../../core/widgets/custom_text_form_field.dart';

/// Label above a validated text field in the admin profile form.
class AdminProfileFormField extends StatelessWidget {
  const AdminProfileFormField({
    super.key,
    required this.label,
    required this.controller,
    required this.hintText,
    required this.prefixIcon,
    this.keyboardType,
    this.validator,
  });

  final String label;
  final TextEditingController controller;
  final String hintText;
  final Widget prefixIcon;
  final TextInputType? keyboardType;
  final FormFieldValidator<String>? validator;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Align(
          alignment: Alignment.centerLeft,
          child: Text(label, style: context.semiBold12.textSecondary),
        ),
        8.verticalSpace,
        CustomTextFormField(
          controller: controller,
          hintText: hintText,
          keyboardType: keyboardType,
          prefixIcon: prefixIcon,
          validator: validator,
        ),
      ],
    );
  }
}
