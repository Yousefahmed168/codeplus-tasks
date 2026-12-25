import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/my_icons.dart';
import '../../../../core/constants/specializations.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/theme/style_atoms.dart';
import '../../../../core/widgets/custom_dropdown.dart';
import '../../../../core/widgets/widgets.dart';
import '../../../../i18n/strings.g.dart';
import 'doctor_form_avatar.dart';
import 'doctor_form_status_card.dart';

class DoctorFormWidget extends StatelessWidget {
  final GlobalKey<FormState> formKey;

  final TextEditingController nameCtrl;
  final TextEditingController feeCtrl;
  final String? selectedSpecialty;
  final ValueChanged<String?> onSpecialtyChanged;

  final String? imagePath; // local file path after picking
  final String? existingImageUrl; // only for Edit — pre-existing network image
  final VoidCallback onPickImage;

  final bool? isActive;
  final ValueChanged<bool>? onStatusChanged;

  // Submit button
  final bool isSubmitting;
  final String submitLabel;
  final String submittingLabel;
  final VoidCallback onSubmit;

  const DoctorFormWidget({
    super.key,
    required this.formKey,
    required this.nameCtrl,
    required this.feeCtrl,
    required this.selectedSpecialty,
    required this.onSpecialtyChanged,
    required this.imagePath,
    required this.onPickImage,
    required this.isSubmitting,
    required this.submitLabel,
    required this.submittingLabel,
    required this.onSubmit,
    this.existingImageUrl,
    this.isActive,
    this.onStatusChanged,
  });

  bool get _isEditMode => isActive != null;

  @override
  Widget build(BuildContext context) {
    return Form(
      key: formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Avatar (Edit/Create picker)
          DoctorFormAvatar(
            imagePath: imagePath,
            existingImageUrl: existingImageUrl,
            isEditMode: _isEditMode,
            onPickImage: onPickImage,
          ),
          24.verticalSpace,

          // Name
          Text(
            t.admin.createDoctor.nameLabel.toUpperCase(),
            style: context.semiBold12.textSecondary,
          ),
          8.verticalSpace,
          CustomTextFormField(
            controller: nameCtrl,
            hintText: t.admin.createDoctor.nameHint,
            prefixIcon: Icon(
              MyIcons.personOutline,
              color: AppColors.textHint,
              size: 20.r,
            ),
            validator: (v) {
              if (v == null || v.isEmpty) {
                return t.common.validation.fieldRequired(
                  field: t.admin.createDoctor.nameLabel,
                );
              }
              return null;
            },
          ),
          16.verticalSpace,

          // Specialty
          Text(
            t.admin.createDoctor.specialtyLabel.toUpperCase(),
            style: context.semiBold12.textSecondary,
          ),
          8.verticalSpace,
          CustomDropdown<String>(
            value: selectedSpecialty,
            hintText: t.admin.createDoctor.specialtyHint,
            items: medicalSpecializations,
            labelBuilder: specialtyLabel,
            onChanged: onSpecialtyChanged,
            validator: (v) =>
                v == null ? t.admin.createDoctor.specialtyHint : null,
          ),
          16.verticalSpace,

          // Consultation Fee
          Text(
            t.admin.createDoctor.feeLabel.toUpperCase(),
            style: context.semiBold12.textSecondary,
          ),
          8.verticalSpace,
          CustomTextFormField(
            controller: feeCtrl,
            hintText: t.admin.createDoctor.feeHint,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            validator: (v) {
              if (v == null || v.isEmpty) {
                return t.common.validation.fieldRequired(
                  field: t.admin.createDoctor.feeLabel,
                );
              }
              if (double.tryParse(v) == null) {
                return t.common.validation.invalidNumber;
              }
              return null;
            },
          ),
          16.verticalSpace,

          if (_isEditMode && isActive != null && onStatusChanged != null) ...[
            DoctorFormStatusCard(
              isActive: isActive!,
              onStatusChanged: onStatusChanged!,
            ),
            24.verticalSpace,
          ],

          // Submit
          16.verticalSpace,
          MainButton(
            text: isSubmitting ? submittingLabel : submitLabel,
            onPressed: isSubmitting ? null : onSubmit,
          ),
          32.verticalSpace,
        ],
      ),
    );
  }
}
