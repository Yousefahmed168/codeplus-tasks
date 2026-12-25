import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/models/doctor.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/theme/style_atoms.dart';
import '../../../../i18n/strings.g.dart';

/// Confirms activating/deactivating [doctor]. Resolves to `true` when
/// confirmed.
Future<bool?> showToggleDoctorStatusDialog(
  BuildContext context,
  Doctor doctor,
) {
  final willActivate = !doctor.isActive;
  return showDialog<bool>(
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
          onPressed: () => Navigator.pop(ctx, false),
          child: Text(t.common.cancel),
        ),
        TextButton(
          onPressed: () => Navigator.pop(ctx, true),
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

/// Confirms permanent deletion of [doctor]. Resolves to `true` when confirmed.
Future<bool?> showDeleteDoctorDialog(BuildContext context, Doctor doctor) {
  return showDialog<bool>(
    context: context,
    builder: (ctx) => AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.r)),
      title: Text(t.admin.doctors.deleteConfirmTitle),
      content: Text(
        t.admin.doctors.deleteConfirm.replaceAll('@name', doctor.name ?? ''),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(ctx, false),
          child: Text(t.common.cancel),
        ),
        TextButton(
          onPressed: () => Navigator.pop(ctx, true),
          child: Text(
            t.common.delete,
            style: context.semiBold14.copyWith(color: AppColors.error),
          ),
        ),
      ],
    ),
  );
}
