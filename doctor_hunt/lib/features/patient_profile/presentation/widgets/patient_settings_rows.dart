import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/my_icons.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/theme/style_atoms.dart';

/// Section title above a group of settings rows.
class PatientSettingsSectionHeader extends StatelessWidget {
  const PatientSettingsSectionHeader({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: context.semiBold14.copyWith(color: AppColors.textSecondary),
    );
  }
}

/// Rounded white row used by every settings entry.
class PatientSettingsRowShell extends StatelessWidget {
  const PatientSettingsRowShell({super.key, required this.child, this.onTap});

  final Widget child;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14.r),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(14.r),
          border: Border.all(color: AppColors.border),
          boxShadow: [
            BoxShadow(
              color: AppColors.textPrimary.withValues(alpha: 0.03),
              blurRadius: 8.r,
              offset: Offset(0, 2.h),
            ),
          ],
        ),
        child: child,
      ),
    );
  }
}

class PatientSettingsIconTile extends StatelessWidget {
  const PatientSettingsIconTile({
    super.key,
    required this.icon,
    required this.background,
  });

  final IconData icon;
  final Color background;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 36.r,
      height: 36.r,
      decoration: BoxDecoration(color: background, shape: BoxShape.circle),
      child: Icon(icon, color: AppColors.textOnPrimary, size: 20.r),
    );
  }
}

/// Tappable navigation row with a leading icon and a trailing chevron.
class PatientSettingsActionRow extends StatelessWidget {
  const PatientSettingsActionRow({
    super.key,
    required this.icon,
    required this.iconBackground,
    required this.title,
    required this.onTap,
  });

  final IconData icon;
  final Color iconBackground;
  final String title;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return PatientSettingsRowShell(
      onTap: onTap,
      child: Row(
        children: [
          PatientSettingsIconTile(icon: icon, background: iconBackground),
          16.horizontalSpace,
          Expanded(child: Text(title, style: context.medium14.textPrimary)),
          Icon(
            MyIcons.chevronRightRounded,
            color: AppColors.textSecondary,
            size: 22.r,
          ),
        ],
      ),
    );
  }
}

/// Row with a leading icon and a trailing toggle.
class PatientSettingsSwitchRow extends StatelessWidget {
  const PatientSettingsSwitchRow({
    super.key,
    required this.icon,
    required this.iconBackground,
    required this.title,
    required this.value,
    required this.onChanged,
  });

  final IconData icon;
  final Color iconBackground;
  final String title;
  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return PatientSettingsRowShell(
      child: Row(
        children: [
          PatientSettingsIconTile(icon: icon, background: iconBackground),
          16.horizontalSpace,
          Expanded(child: Text(title, style: context.medium14.textPrimary)),
          Switch(
            value: value,
            onChanged: onChanged,
            activeThumbColor: AppColors.primary,
          ),
        ],
      ),
    );
  }
}

/// Title plus a read-only value.
class PatientSettingsValueRow extends StatelessWidget {
  const PatientSettingsValueRow({
    super.key,
    required this.title,
    required this.value,
  });

  final String title;
  final String value;

  @override
  Widget build(BuildContext context) {
    return PatientSettingsRowShell(
      child: Row(
        children: [
          Expanded(child: Text(title, style: context.medium14.textPrimary)),
          8.horizontalSpace,
          Flexible(
            child: Text(
              value,
              style: context.regular12.copyWith(color: AppColors.textSecondary),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.end,
            ),
          ),
        ],
      ),
    );
  }
}
