import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/my_icons.dart';
import '../../../../core/constants/specializations.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/theme/style_atoms.dart';
import '../../../../core/widgets/custom_text_form_field.dart';
import '../../../../i18n/strings.g.dart';

/// Search field and specialty filter pills above the admin doctors list.
class AdminDoctorsFilterBar extends StatelessWidget {
  const AdminDoctorsFilterBar({
    super.key,
    required this.searchController,
    required this.onSearchChanged,
    required this.categories,
    required this.selectedCategory,
    required this.onCategorySelected,
  });

  final TextEditingController searchController;
  final ValueChanged<String> onSearchChanged;
  final List<String?> categories;
  final String? selectedCategory;
  final ValueChanged<String?> onCategorySelected;

  @override
  Widget build(BuildContext context) {
    final allLabel = t.admin.doctors.allSpecialties;

    return Column(
      children: [
        // Search bar
        CustomTextFormField(
          maxLines: 1,
          hintText: t.admin.doctors.searchHint,
          prefixIcon: Icon(MyIcons.search, size: 20.r),
          controller: searchController,
          onChange: onSearchChanged,
        ),
        14.verticalSpace,

        // Horizontal Category Pills
        SizedBox(
          height: 38.h,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: categories.length,
            separatorBuilder: (_, _) => 8.horizontalSpace,
            itemBuilder: (context, index) {
              final cat = categories[index];
              final isSelected = selectedCategory == cat;
              // Selection values stay in English; only the chip label is localized.
              final label = cat == null ? allLabel : specialtyLabel(cat);
              return GestureDetector(
                onTap: () => onCategorySelected(cat),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  padding: EdgeInsets.symmetric(
                    horizontal: 16.w,
                    vertical: 8.h,
                  ),
                  decoration: BoxDecoration(
                    color: isSelected ? AppColors.primary : AppColors.surface,
                    borderRadius: BorderRadius.circular(20.r),
                    border: Border.all(
                      color: isSelected ? AppColors.primary : AppColors.border,
                    ),
                    boxShadow: [
                      if (isSelected)
                        BoxShadow(
                          color: AppColors.primary.withValues(alpha: 0.3),
                          blurRadius: 6.r,
                          offset: Offset(0, 2.h),
                        ),
                    ],
                  ),
                  child: Center(
                    child: Text(
                      label,
                      style: context.semiBold12.copyWith(
                        color: isSelected
                            ? AppColors.textOnPrimary
                            : AppColors.textSecondary,
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
