import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/my_icons.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/theme/style_atoms.dart';

/// Avatar, name and phone of the signed-in patient at the top of the menu.
class MenuProfileHeader extends StatelessWidget {
  const MenuProfileHeader({
    super.key,
    required this.userName,
    required this.imageUrl,
    required this.userPhone,
  });

  final String userName;
  final String? imageUrl;
  final String userPhone;

  @override
  Widget build(BuildContext context) {
    final url = imageUrl;

    return Row(
      children: [
        Container(
          width: 50.r,
          height: 50.r,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: AppColors.textOnPrimary, width: 2.w),
          ),
          child: ClipOval(
            child: url != null && url.isNotEmpty
                ? CachedNetworkImage(imageUrl: url, fit: BoxFit.cover)
                : Icon(
                    MyIcons.personRounded,
                    color: AppColors.textOnPrimary,
                    size: 32.r,
                  ),
          ),
        ),
        12.horizontalSpace,
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                userName,
                style: context.bold16.copyWith(color: AppColors.textOnPrimary),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              if (userPhone.isNotEmpty) ...[
                4.verticalSpace,
                Row(
                  children: [
                    Icon(
                      MyIcons.phoneRounded,
                      color: AppColors.textOnPrimary,
                      size: 14.r,
                    ),
                    4.horizontalSpace,
                    Expanded(
                      child: Text(
                        userPhone,
                        style: context.regular12.copyWith(
                          color: AppColors.textOnPrimary,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }
}
