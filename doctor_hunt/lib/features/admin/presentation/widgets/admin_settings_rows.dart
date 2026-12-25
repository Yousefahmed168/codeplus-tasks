import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/my_icons.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/theme/style_atoms.dart';

/// Tappable settings row with a leading icon, title, subtitle and chevron.
class AdminSettingsNavRow extends StatelessWidget {
  const AdminSettingsNavRow({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: _SettingsRowCard(
        child: Row(
          children: [
            _SettingsIconTile(icon: icon),
            12.horizontalSpace,
            Expanded(child: _SettingsRowText(title: title, subtitle: subtitle)),
            Icon(
              MyIcons.chevronRightRounded,
              color: AppColors.textHint,
              size: 24.r,
            ),
          ],
        ),
      ),
    );
  }
}

/// Read-only settings row with an optional trailing widget.
class AdminSettingsInfoRow extends StatelessWidget {
  const AdminSettingsInfoRow({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
    this.trailing,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return _SettingsRowCard(
      child: Row(
        children: [
          _SettingsIconTile(icon: icon),
          12.horizontalSpace,
          Expanded(child: _SettingsRowText(title: title, subtitle: subtitle)),
          ?trailing,
        ],
      ),
    );
  }
}

class _SettingsRowCard extends StatelessWidget {
  const _SettingsRowCard({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: [
          BoxShadow(
            color: AppColors.textPrimary.withValues(alpha: 0.05),
            blurRadius: 10.r,
            offset: Offset(0, 2.h),
          ),
        ],
      ),
      child: child,
    );
  }
}

class _SettingsIconTile extends StatelessWidget {
  const _SettingsIconTile({required this.icon});

  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 40.r,
      height: 40.r,
      decoration: BoxDecoration(
        color: AppColors.primary.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(10.r),
      ),
      child: Icon(icon, color: AppColors.primary, size: 22.r),
    );
  }
}

class _SettingsRowText extends StatelessWidget {
  const _SettingsRowText({required this.title, required this.subtitle});

  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: context.semiBold14.textPrimary),
        2.verticalSpace,
        Text(subtitle, style: context.regular12.textSecondary),
      ],
    );
  }
}
