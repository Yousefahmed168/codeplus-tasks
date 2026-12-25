import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/di/service_locator.dart';
import '../../../../core/models/doctor.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/theme/style_atoms.dart';
import '../../../../core/utils/snack_bar_helper.dart';
import '../../../../i18n/strings.g.dart';
import '../../data/repositories/admin_repository.dart';

/// Confirms toggling a doctor's active status and applies the change.
void showAdminDoctorStatusDialog(BuildContext context, Doctor doctor) {
  final willActivate = !doctor.isActive;
  showDialog(
    context: context,
    builder: (ctx) => AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.r)),
      title: Text(t.admin.doctors.statusConfirmTitle),
      content: Text(
        (willActivate
                ? t.admin.doctors.activateConfirm
                : t.admin.doctors.deactivateConfirm)
            .replaceAll('@name', doctor.name ?? ''),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(ctx),
          child: Text(t.common.cancel),
        ),
        TextButton(
          onPressed: () async {
            final uid = doctor.uid;
            Navigator.pop(ctx);
            if (uid == null) return;
            try {
              await sl<AdminRepository>().toggleDoctorStatus(uid, willActivate);
              if (context.mounted) {
                SnackBarHelper.show(
                  context,
                  (willActivate
                          ? t.admin.doctors.activated
                          : t.admin.doctors.deactivated)
                      .replaceAll('@name', doctor.name ?? ''),
                );
              }
            } catch (_) {
              if (context.mounted) {
                SnackBarHelper.showError(context, t.common.errorGeneric);
              }
            }
          },
          child: Text(
            willActivate
                ? t.admin.doctors.activate
                : t.admin.doctors.deactivate,
            style: context.semiBold14.copyWith(
              color: willActivate ? AppColors.success : AppColors.error,
            ),
          ),
        ),
      ],
    ),
  );
}
