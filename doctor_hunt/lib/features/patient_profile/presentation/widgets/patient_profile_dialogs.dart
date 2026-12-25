import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/my_icons.dart';
import '../../../../core/theme/colors.dart';
import '../../../../i18n/strings.g.dart';

/// Bottom sheet for choosing gender (0 = male, 1 = female).
Future<int?> showGenderPickerSheet(
  BuildContext context, {
  required int? currentGender,
}) {
  return showModalBottomSheet<int>(
    context: context,
    backgroundColor: AppColors.surface,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
    ),
    builder: (sheetContext) => SafeArea(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ListTile(
            title: Text(t.patientProfile.male),
            trailing: currentGender == 0
                ? Icon(MyIcons.checkRounded, color: AppColors.primary)
                : null,
            onTap: () => Navigator.of(sheetContext).pop(0),
          ),
          ListTile(
            title: Text(t.patientProfile.female),
            trailing: currentGender == 1
                ? Icon(MyIcons.checkRounded, color: AppColors.primary)
                : null,
            onTap: () => Navigator.of(sheetContext).pop(1),
          ),
        ],
      ),
    ),
  );
}

/// Date-of-birth picker limited to past dates.
Future<DateTime?> showDateOfBirthPicker(
  BuildContext context, {
  String? currentDob,
}) {
  final now = DateTime.now();
  final initial = DateTime.tryParse(currentDob ?? '') ?? DateTime(now.year - 25);
  final firstDate = DateTime(1900);
  final lastDate = DateTime(now.year - 1, 12, 31);

  return showDatePicker(
    context: context,
    initialDate: initial.isAfter(lastDate) ? lastDate : initial,
    firstDate: firstDate,
    lastDate: lastDate,
    helpText: t.patientProfile.dateOfBirth,
  );
}
