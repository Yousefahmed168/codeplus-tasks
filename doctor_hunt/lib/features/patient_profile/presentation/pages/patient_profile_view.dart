import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/theme/colors.dart';
import '../../../../core/theme/style_atoms.dart';
import '../../../../i18n/strings.g.dart';
import '../widgets/profile_info_rows.dart';

/// The inline-editable field of the profile screen.
enum ProfileField { none, name, phone }

/// Personal information card of the profile screen.
///
/// Name and phone are edited inline; date of birth and gender open a picker;
/// the email is read-only because it is owned by Firebase Authentication.
class PatientProfileView extends StatelessWidget {
  final TextEditingController nameCtrl;
  final TextEditingController phoneCtrl;
  final FocusNode nameFocus;
  final FocusNode phoneFocus;
  final ProfileField editingField;
  final ValueChanged<ProfileField> onEditField;
  final VoidCallback onStopEditing;

  final String email;
  final String? dob;
  final int? gender;
  final VoidCallback onPickDob;
  final VoidCallback onPickGender;

  const PatientProfileView({
    super.key,
    required this.nameCtrl,
    required this.phoneCtrl,
    required this.nameFocus,
    required this.phoneFocus,
    required this.editingField,
    required this.onEditField,
    required this.onStopEditing,
    required this.email,
    required this.dob,
    required this.gender,
    required this.onPickDob,
    required this.onPickGender,
  });

  String get _genderLabel {
    switch (gender) {
      case 0:
        return t.patientProfile.male;
      case 1:
        return t.patientProfile.female;
      default:
        return t.common.notProvided;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 560),
        child: Padding(
          padding: EdgeInsets.fromLTRB(20.w, 20.h, 20.w, 24.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                t.patientProfile.personalInfo,
                style: context.semiBold16.textPrimary,
              ),
              12.verticalSpace,
              Container(
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(16.r),
                  border: Border.all(color: AppColors.border),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.textPrimary.withValues(alpha: 0.04),
                      blurRadius: 10.r,
                      offset: Offset(0, 2.h),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    EditableProfileInfoRow(
                      label: t.common.name,
                      controller: nameCtrl,
                      focusNode: nameFocus,
                      isEditing: editingField == ProfileField.name,
                      onEdit: () => onEditField(ProfileField.name),
                      onStopEditing: onStopEditing,
                      textInputAction: TextInputAction.next,
                    ),
                    const ProfileRowDivider(),
                    EditableProfileInfoRow(
                      label: t.patientProfile.contactNumber,
                      controller: phoneCtrl,
                      focusNode: phoneFocus,
                      isEditing: editingField == ProfileField.phone,
                      onEdit: () => onEditField(ProfileField.phone),
                      onStopEditing: onStopEditing,
                      keyboardType: TextInputType.phone,
                      textInputAction: TextInputAction.done,
                    ),
                    const ProfileRowDivider(),
                    ReadOnlyProfileInfoRow(
                      label: t.common.email,
                      value: email.isEmpty ? t.common.notProvided : email,
                    ),
                    const ProfileRowDivider(),
                    PickerProfileInfoRow(
                      label: t.patientProfile.dateOfBirth,
                      value: (dob == null || dob!.isEmpty)
                          ? t.common.notProvided
                          : dob!,
                      onTap: onPickDob,
                    ),
                    const ProfileRowDivider(),
                    PickerProfileInfoRow(
                      label: t.patientProfile.gender,
                      value: _genderLabel,
                      onTap: onPickGender,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
