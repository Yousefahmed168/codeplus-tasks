import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/models/patient_model.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/theme/style_atoms.dart';
import '../../../../i18n/strings.g.dart';
import '../pages/patient_profile_view.dart';
import 'patient_profile_bottom_bar.dart';
import 'patient_profile_header.dart';
import 'patient_profile_shimmer.dart';

/// Scaffold body of the patient profile screen: header, editable info card
/// and the save bar.
class PatientProfileBody extends StatelessWidget {
  const PatientProfileBody({
    super.key,
    required this.isLoading,
    required this.isSaving,
    required this.isTab,
    required this.patient,
    required this.localImagePath,
    required this.nameCtrl,
    required this.phoneCtrl,
    required this.nameFocus,
    required this.phoneFocus,
    required this.editingField,
    required this.dob,
    required this.gender,
    required this.onAvatarTap,
    required this.onSettingsTap,
    required this.onEditField,
    required this.onStopEditing,
    required this.onPickDob,
    required this.onPickGender,
    required this.onSave,
  });

  final bool isLoading;
  final bool isSaving;
  final bool isTab;
  final PatientModel? patient;
  final String? localImagePath;
  final TextEditingController nameCtrl;
  final TextEditingController phoneCtrl;
  final FocusNode nameFocus;
  final FocusNode phoneFocus;
  final ProfileField editingField;
  final String? dob;
  final int? gender;
  final VoidCallback onAvatarTap;
  final VoidCallback onSettingsTap;
  final ValueChanged<ProfileField> onEditField;
  final VoidCallback onStopEditing;
  final VoidCallback onPickDob;
  final VoidCallback onPickGender;
  final VoidCallback onSave;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: isLoading
          ? const PatientProfileShimmer()
          : Column(
              children: [
                PatientProfileHeader(
                  patient: patient,
                  localImagePath: localImagePath,
                  onAvatarTap: onAvatarTap,
                  isTab: isTab,
                  onSettingsTap: onSettingsTap,
                ),
                Expanded(
                  child: SingleChildScrollView(
                    keyboardDismissBehavior:
                        ScrollViewKeyboardDismissBehavior.onDrag,
                    child: patient == null
                        ? Padding(
                            padding: EdgeInsets.all(32.r),
                            child: Text(
                              t.patientProfile.noProfileData,
                              style: context.regular14.textSecondary,
                            ),
                          )
                        : PatientProfileView(
                            nameCtrl: nameCtrl,
                            phoneCtrl: phoneCtrl,
                            nameFocus: nameFocus,
                            phoneFocus: phoneFocus,
                            editingField: editingField,
                            onEditField: onEditField,
                            onStopEditing: onStopEditing,
                            email: patient!.email ?? '',
                            dob: dob,
                            gender: gender,
                            onPickDob: onPickDob,
                            onPickGender: onPickGender,
                          ),
                  ),
                ),
                if (patient != null)
                  PatientProfileBottomBar(
                    isSaving: isSaving,
                    onSave: isSaving ? null : onSave,
                  ),
              ],
            ),
    );
  }
}
