import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/theme/colors.dart';
import '../../../../core/theme/style_atoms.dart';
import '../../../../i18n/strings.g.dart';

/// Confirms cancelling an appointment. Resolves to `true` when confirmed.
Future<bool?> showCancelAppointmentDialog(BuildContext context) {
  return showDialog<bool>(
    context: context,
    builder: (ctx) => AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.r)),
      title: Text(t.admin.appointments.cancelConfirmTitle),
      content: Text(t.admin.appointments.cancelConfirmMessage),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(ctx, false),
          child: Text(
            t.common.cancel,
            style: context.regular14.textSecondary,
          ),
        ),
        TextButton(
          onPressed: () => Navigator.pop(ctx, true),
          child: Text(
            t.common.confirm,
            style: context.semiBold14.copyWith(color: AppColors.error),
          ),
        ),
      ],
    ),
  );
}

/// Confirms marking an appointment as completed. Resolves to `true` when
/// confirmed.
Future<bool?> showCompleteAppointmentDialog(BuildContext context) {
  return showDialog<bool>(
    context: context,
    builder: (ctx) => AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.r)),
      title: Text(t.admin.appointments.completeConfirmTitle),
      content: Text(t.admin.appointments.completeConfirmMessage),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(ctx, false),
          child: Text(
            t.common.cancel,
            style: context.regular14.textSecondary,
          ),
        ),
        TextButton(
          onPressed: () => Navigator.pop(ctx, true),
          child: Text(
            t.common.confirm,
            style: context.semiBold14.copyWith(color: AppColors.primary),
          ),
        ),
      ],
    ),
  );
}
