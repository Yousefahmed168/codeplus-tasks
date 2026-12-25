import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/di/service_locator.dart';
import '../../../../core/models/doctor.dart';
import '../../../../core/routes/app_routes.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/theme/style_atoms.dart';
import '../../../../core/utils/snack_bar_helper.dart';
import '../../../../core/widgets/custom_back_button.dart';
import '../../../../core/widgets/main_button.dart';
import '../../../../i18n/strings.g.dart';
import '../../data/repositories/admin_repository.dart';
import '../widgets/admin_doctor_confirm_dialogs.dart';
import '../widgets/admin_doctor_header.dart';
import '../widgets/admin_doctor_info_section.dart';

class AdminDoctorDetailsScreen extends StatefulWidget {
  final Doctor doctor;

  const AdminDoctorDetailsScreen({super.key, required this.doctor});

  @override
  State<AdminDoctorDetailsScreen> createState() =>
      _AdminDoctorDetailsScreenState();
}

class _AdminDoctorDetailsScreenState extends State<AdminDoctorDetailsScreen> {
  late Doctor _doctor;
  bool _isDeleting = false;

  @override
  void initState() {
    super.initState();
    _doctor = widget.doctor;
  }

  Future<void> _toggleStatus() async {
    final uid = _doctor.uid;
    if (uid == null) return;
    final willActivate = !_doctor.isActive;

    final confirmed = await showToggleDoctorStatusDialog(context, _doctor);

    if (confirmed != true || !mounted) return;
    try {
      await sl<AdminRepository>().toggleDoctorStatus(uid, willActivate);
      if (mounted) {
        setState(() => _doctor = _doctor.copyWith(isActive: willActivate));
        SnackBarHelper.show(
          context,
          (willActivate
                  ? t.admin.doctors.activated
                  : t.admin.doctors.deactivated)
              .replaceAll('@name', _doctor.name ?? ''),
        );
      }
    } catch (_) {
      if (mounted) SnackBarHelper.showError(context, t.common.errorGeneric);
    }
  }

  Future<void> _deleteDoctor() async {
    final uid = _doctor.uid;
    if (uid == null || _isDeleting) return;

    final confirmed = await showDeleteDoctorDialog(context, _doctor);

    if (confirmed != true || !mounted) return;

    setState(() => _isDeleting = true);
    try {
      await sl<AdminRepository>().deleteDoctor(uid);
      if (!mounted) return;
      SnackBarHelper.showSuccess(
        context,
        t.admin.doctors.deleted.replaceAll('@name', _doctor.name ?? ''),
      );
      context.pop();
    } catch (_) {
      if (mounted) {
        SnackBarHelper.showError(context, t.admin.doctors.deleteFailed);
      }
    } finally {
      if (mounted) setState(() => _isDeleting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        elevation: 0,
        leadingWidth: 70.w,
        leading: Padding(
          padding: EdgeInsets.only(left: 16.w),
          child: const CustomBackButton(),
        ),
        title: Text(
          t.admin.doctorDetails.title,
          style: context.bold18.copyWith(color: AppColors.textOnPrimary),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(20.r),
        child: Column(
          children: [
            // Doctor photo, name and active status pill
            AdminDoctorHeader(doctor: _doctor),
            24.verticalSpace,

            // Info section
            AdminDoctorInfoSection(doctor: _doctor),
            32.verticalSpace,

            // Edit Doctor button
            MainButton(
              text: t.admin.doctorDetails.editDoctor,
              onPressed: () async {
                await context.push(AppRoutes.editDoctor, extra: _doctor);
                if (mounted) setState(() {});
              },
              bgColor: AppColors.primary,
            ),
            16.verticalSpace,

            // Manage Availability button
            MainButton(
              text: t.admin.availability.title,
              onPressed: () async {
                await context.push(
                  AppRoutes.adminDoctorAvailability,
                  extra: _doctor,
                );
                if (mounted) setState(() {});
              },
              bgColor: AppColors.background,
              textColor: AppColors.primary,
            ),
            16.verticalSpace,

            // Status Switch (Activate / Deactivate)
            MainButton(
              text: _doctor.isActive
                  ? t.admin.doctors.deactivate
                  : t.admin.doctors.activate,
              onPressed: _toggleStatus,
              bgColor: _doctor.isActive ? AppColors.error : AppColors.success,
              textColor: AppColors.textOnPrimary,
            ),
            16.verticalSpace,

            // Permanent deletion
            MainButton(
              text: _isDeleting
                  ? t.admin.doctors.deleting
                  : t.admin.doctors.delete,
              onPressed: _isDeleting ? null : _deleteDoctor,
              bgColor: AppColors.background,
              textColor: AppColors.error,
              borderColor: AppColors.error,
            ),
            32.verticalSpace,
          ],
        ),
      ),
    );
  }
}
