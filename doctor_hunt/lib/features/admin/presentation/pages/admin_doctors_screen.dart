import 'package:flutter/material.dart';
import 'package:flutter_debouncer/flutter_debouncer.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/my_icons.dart';
import '../../../../core/constants/specializations.dart';
import '../../../../core/di/service_locator.dart';
import '../../../../core/models/doctor.dart';
import '../../../../core/routes/app_routes.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/theme/style_atoms.dart';
import '../../../../core/widgets/doctor_shimmer.dart';
import '../../../../i18n/strings.g.dart';
import '../../data/repositories/admin_repository.dart';
import '../widgets/admin_doctor_card.dart';
import '../widgets/admin_doctor_status_dialog.dart';
import '../widgets/admin_doctors_empty_state.dart';
import '../widgets/admin_doctors_filter_bar.dart';
import '../widgets/admin_stat_card.dart';

class AdminDoctorsScreen extends StatefulWidget {
  const AdminDoctorsScreen({super.key});

  @override
  State<AdminDoctorsScreen> createState() => _AdminDoctorsScreenState();
}

class _AdminDoctorsScreenState extends State<AdminDoctorsScreen> {
  final _searchCtrl = TextEditingController();
  final _searchDebouncer = Debouncer();
  String _searchQuery = '';
  String? _selectedCategory;
  late final Stream<List<Doctor>> _doctorsStream;

  @override
  void initState() {
    super.initState();
    _doctorsStream = sl<AdminRepository>().watchDoctors();
  }

  @override
  void dispose() {
    _searchDebouncer.cancel();
    _searchCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        title: Text(
          t.admin.doctors.title,
          style: context.bold18.copyWith(color: AppColors.textOnPrimary),
        ),
        centerTitle: true,
      ),
      body: _buildDoctorsList(),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.push(AppRoutes.createDoctor),
        backgroundColor: AppColors.primary,
        icon: Icon(MyIcons.add, color: AppColors.textOnPrimary, size: 20.r),
        label: Text(
          t.admin.doctors.addDoctor,
          style: context.semiBold14.copyWith(color: AppColors.textOnPrimary),
        ),
      ),
    );
  }

  Widget _buildDoctorsList() {
    return StreamBuilder<List<Doctor>>(
      stream: _doctorsStream,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting &&
            !snapshot.hasData) {
          return ListView(
            padding: EdgeInsets.all(16.r),
            children: [
              const DoctorListRowShimmer(),
              12.verticalSpace,
              const DoctorListRowShimmer(),
              12.verticalSpace,
              const DoctorListRowShimmer(),
            ],
          );
        }

        final allDoctors = snapshot.data ?? [];
        final query = _searchQuery.trim().toLowerCase();
        final category = _selectedCategory?.toLowerCase();
        final filteredDoctors = allDoctors.where((d) {
          final matchesSearch =
              query.isEmpty ||
              (d.name ?? '').toLowerCase().contains(query) ||
              (d.specialization ?? '').toLowerCase().contains(query);

          final matchesCategory =
              _selectedCategory == null ||
              (d.specialization ?? '').toLowerCase().contains(category ?? '');

          return matchesSearch && matchesCategory;
        }).toList();

        final totalDoctors = allDoctors.length;
        final activeDoctors = allDoctors
            .where((doctor) => doctor.isActive)
            .length;

        final categoryPills = <String?>[null, ...medicalSpecializations];

        return ListView(
          padding: EdgeInsets.all(16.r),
          children: [
            AdminDoctorsFilterBar(
              searchController: _searchCtrl,
              onSearchChanged: (v) {
                _searchDebouncer.debounce(
                  duration: const Duration(milliseconds: 350),
                  onDebounce: () {
                    if (!mounted) return;
                    setState(() => _searchQuery = v.trim());
                  },
                );
              },
              categories: categoryPills,
              selectedCategory: _selectedCategory,
              onCategorySelected: (cat) =>
                  setState(() => _selectedCategory = cat),
            ),
            16.verticalSpace,

            // Stats row
            Row(
              children: [
                AdminStatCard(
                  icon: MyIcons.peopleOutline,
                  label: t.admin.doctors.totalDoctors,
                  count: totalDoctors,
                ),
                16.horizontalSpace,
                AdminStatCard(
                  icon: MyIcons.checkCircleOutline,
                  label: t.admin.doctors.active,
                  count: activeDoctors,
                  isGreen: true,
                ),
              ],
            ),
            20.verticalSpace,

            // Doctor list
            if (filteredDoctors.isEmpty)
              const AdminDoctorsEmptyState()
            else
              ...filteredDoctors.map(
                (doctor) => GestureDetector(
                  onTap: () =>
                      context.push(AppRoutes.adminDoctorDetails, extra: doctor),
                  child: AdminDoctorCard(
                    doctor: doctor,
                    onToggleStatus: () =>
                        showAdminDoctorStatusDialog(context, doctor),
                    onEdit: () => context.push(
                      AppRoutes.adminDoctorDetails,
                      extra: doctor,
                    ),
                  ),
                ),
              ),
            80.verticalSpace,
          ],
        );
      },
    );
  }
}
