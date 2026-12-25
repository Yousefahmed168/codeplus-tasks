import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/my_icons.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/widgets/main_button.dart';
import '../../../../i18n/strings.g.dart';
import 'admin_profile_form_field.dart';
import 'edit_admin_profile_avatar.dart';

/// Avatar and editable fields of the admin profile form.
class EditAdminProfileForm extends StatelessWidget {
  const EditAdminProfileForm({
    super.key,
    required this.formKey,
    required this.nameController,
    required this.emailController,
    required this.locationController,
    required this.imagePath,
    required this.photoUrl,
    required this.initials,
    required this.isSaving,
    required this.onPickImage,
    required this.onSave,
  });

  final GlobalKey<FormState> formKey;
  final TextEditingController nameController;
  final TextEditingController emailController;
  final TextEditingController locationController;
  final String? imagePath;
  final String? photoUrl;
  final String initials;
  final bool isSaving;
  final VoidCallback onPickImage;
  final VoidCallback onSave;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.all(24.r),
      child: Form(
        key: formKey,
        child: Column(
          children: [
            // Avatar
            EditAdminProfileAvatar(
              imagePath: imagePath,
              photoUrl: photoUrl,
              initials: initials,
              onTap: onPickImage,
            ),
            32.verticalSpace,

            // Full Name
            AdminProfileFormField(
              label: t.admin.editProfile.fullName,
              controller: nameController,
              hintText: t.admin.editProfile.nameHint,
              prefixIcon: Icon(
                MyIcons.personOutline,
                color: AppColors.textHint,
                size: 20.r,
              ),
              validator: (v) {
                if (v == null || v.isEmpty) {
                  return t.common.validation.enterName;
                }
                return null;
              },
            ),
            20.verticalSpace,

            // Email Address
            AdminProfileFormField(
              label: t.admin.editProfile.emailAddress,
              controller: emailController,
              hintText: t.common.email,
              keyboardType: TextInputType.emailAddress,
              prefixIcon: Icon(
                MyIcons.emailOutlined,
                color: AppColors.textHint,
                size: 20.r,
              ),
              validator: (v) {
                if (v == null || v.isEmpty) {
                  return t.common.validation.enterEmail;
                }
                if (!v.contains('@')) return t.common.validation.validEmail;
                return null;
              },
            ),
            20.verticalSpace,

            // Clinic Central Location
            AdminProfileFormField(
              label: t.admin.editProfile.clinicLocation,
              controller: locationController,
              hintText: t.admin.editProfile.clinicLocationHint,
              prefixIcon: Icon(
                MyIcons.locationOnOutlined,
                color: AppColors.textHint,
                size: 20.r,
              ),
              validator: (v) {
                if (v == null || v.isEmpty) {
                  return t.common.validation.fieldRequired(
                    field: t.admin.editProfile.clinicLocation,
                  );
                }
                return null;
              },
            ),
            32.verticalSpace,

            // Save Changes button
            SizedBox(
              width: double.infinity,
              child: MainButton(
                text: isSaving
                    ? t.admin.editProfile.saving
                    : t.admin.editProfile.saveChanges,
                onPressed: isSaving ? null : onSave,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
