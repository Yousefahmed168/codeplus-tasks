import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/theme/colors.dart';
import '../../../../core/theme/style_atoms.dart';
import '../../../../core/utils/snack_bar_helper.dart';
import '../../../../core/utils/string_utils.dart';
import '../../../../core/widgets/custom_back_button.dart';
import '../../../../i18n/strings.g.dart';
import '../cubit/edit_admin_profile_cubit.dart';
import '../widgets/edit_admin_profile_form.dart';

class EditAdminProfileScreen extends StatefulWidget {
  const EditAdminProfileScreen({super.key});

  @override
  State<EditAdminProfileScreen> createState() => _EditAdminProfileScreenState();
}

class _EditAdminProfileScreenState extends State<EditAdminProfileScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameCtrl;
  late final TextEditingController _emailCtrl;
  late final TextEditingController _locationCtrl;
  User? get _user => FirebaseAuth.instance.currentUser;

  @override
  void initState() {
    super.initState();
    _nameCtrl = TextEditingController(text: _user?.displayName ?? '');
    _emailCtrl = TextEditingController(text: _user?.email ?? '');
    _locationCtrl = TextEditingController();
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _emailCtrl.dispose();
    _locationCtrl.dispose();
    super.dispose();
  }

  void _pickImage(BuildContext context) {
    context.read<EditAdminProfileCubit>().pickImage();
  }

  void _save(BuildContext context) {
    if (!_formKey.currentState!.validate()) return;
    context.read<EditAdminProfileCubit>().save(
      name: _nameCtrl.text.trim(),
      email: _emailCtrl.text.trim(),
      clinicLocation: _locationCtrl.text.trim(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => EditAdminProfileCubit()..load(),
      child: BlocConsumer<EditAdminProfileCubit, EditAdminProfileState>(
        listener: (context, state) {
          if (state.clinicLocation != null && _locationCtrl.text.isEmpty) {
            _locationCtrl.text = state.clinicLocation!;
          }
          if (state.status == EditAdminProfileStatus.success) {
            if (state.emailChangeDetected) {
              SnackBarHelper.showWarning(
                context,
                t.admin.editProfile.reauthRequired,
              );
            }
            SnackBarHelper.showSuccess(context, t.admin.editProfile.success);
            context.pop();
          } else if (state.status == EditAdminProfileStatus.failed) {
            SnackBarHelper.showError(context, t.admin.editProfile.failed);
          }
        },
        builder: (context, state) => _buildScaffold(context, state),
      ),
    );
  }

  Widget _buildScaffold(BuildContext context, EditAdminProfileState state) {
    final user = _user;
    final initials = StringUtils.getInitials(_nameCtrl.text);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.primaryLight,
        elevation: 0,
        scrolledUnderElevation: 0,
        leadingWidth: 70.w,
        leading: Padding(
          padding: EdgeInsets.only(left: 16.w),
          child: const CustomBackButton(),
        ),
        title: Text(
          t.admin.editProfile.title,
          style: context.bold18.textPrimary,
        ),
        centerTitle: true,
      ),
      body: EditAdminProfileForm(
        formKey: _formKey,
        nameController: _nameCtrl,
        emailController: _emailCtrl,
        locationController: _locationCtrl,
        imagePath: state.imagePath,
        photoUrl: user?.photoURL,
        initials: initials,
        isSaving: state.status == EditAdminProfileStatus.saving,
        onPickImage: () => _pickImage(context),
        onSave: () => _save(context),
      ),
    );
  }
}
