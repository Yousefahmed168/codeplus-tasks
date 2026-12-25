import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../core/routes/app_routes.dart';
import '../../../../core/constants/my_icons.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/theme/style_atoms.dart';
import '../../../../core/utils/constants.dart';
import '../../../../i18n/strings.g.dart';
import '../../../../core/models/patient_model.dart';
import '../../../auth/presentation/cubit/patient_profile_cubit.dart';
import '../../../auth/presentation/cubit/patient_profile_state.dart';
import '../widgets/patient_profile_bottom_bar.dart';
import '../widgets/patient_profile_header.dart';
import '../widgets/patient_profile_shimmer.dart';
import 'patient_profile_view.dart';
import '../../../../core/utils/snack_bar_helper.dart';

/// Patient profile screen, opened from the drawer, the home header avatar or
/// the settings quick information card.
class PatientProfileScreen extends StatefulWidget {
  const PatientProfileScreen({super.key, this.isTab = false});

  /// When true the screen is the "Profile" bottom-navigation tab: the back
  /// button is replaced by a settings shortcut and saving keeps the user here.
  final bool isTab;

  @override
  State<PatientProfileScreen> createState() => _PatientProfileScreenState();
}

class _PatientProfileScreenState extends State<PatientProfileScreen> {
  late final TextEditingController _nameCtrl;
  late final TextEditingController _phoneCtrl;
  final FocusNode _nameFocus = FocusNode();
  final FocusNode _phoneFocus = FocusNode();

  ProfileField _editingField = ProfileField.none;
  String? _localImagePath;
  String? _dob;
  int? _gender;
  bool _isPopulated = false;

  @override
  void initState() {
    super.initState();
    _nameCtrl = TextEditingController();
    _phoneCtrl = TextEditingController();
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _phoneCtrl.dispose();
    _nameFocus.dispose();
    _phoneFocus.dispose();
    super.dispose();
  }

  void _populate(PatientModel patient) {
    _nameCtrl.text = patient.name ?? '';
    _phoneCtrl.text = patient.phone ?? '';
    _dob = patient.dob;
    _gender = patient.gender;
  }

  Future<void> _pickDob() async {
    FocusScope.of(context).unfocus();
    final now = DateTime.now();
    final initial = DateTime.tryParse(_dob ?? '') ?? DateTime(now.year - 25);
    final firstDate = DateTime(1900);
    final lastDate = DateTime(now.year - 1, 12, 31);

    final picked = await showDatePicker(
      context: context,
      initialDate: initial.isAfter(lastDate) ? lastDate : initial,
      firstDate: firstDate,
      lastDate: lastDate,
      helpText: t.patientProfile.dateOfBirth,
    );
    if (picked == null || !mounted) return;

    final month = picked.month.toString().padLeft(2, '0');
    final day = picked.day.toString().padLeft(2, '0');
    setState(() {
      _dob = '${picked.year}-$month-$day';
      _editingField = ProfileField.none;
    });
  }

  Future<void> _pickGender() async {
    FocusScope.of(context).unfocus();
    final selected = await showModalBottomSheet<int>(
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
              trailing: _gender == 0
                  ? Icon(MyIcons.checkRounded, color: AppColors.primary)
                  : null,
              onTap: () => Navigator.of(sheetContext).pop(0),
            ),
            ListTile(
              title: Text(t.patientProfile.female),
              trailing: _gender == 1
                  ? Icon(MyIcons.checkRounded, color: AppColors.primary)
                  : null,
              onTap: () => Navigator.of(sheetContext).pop(1),
            ),
          ],
        ),
      ),
    );
    if (selected == null || !mounted) return;
    setState(() {
      _gender = selected;
      _editingField = ProfileField.none;
    });
  }

  void _startEditing(ProfileField field) {
    setState(() => _editingField = field);
    // The focus node is only attached once the inline field is mounted.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final focusNode = field == ProfileField.name ? _nameFocus : _phoneFocus;
      focusNode.requestFocus();
    });
  }

  void _stopEditing() {
    FocusScope.of(context).unfocus();
    setState(() => _editingField = ProfileField.none);
  }

  Future<void> _pickImage() async {
    final picked = await ImagePicker().pickImage(
      source: ImageSource.gallery,
      imageQuality: 75,
    );
    if (picked == null || !mounted) return;
    setState(() => _localImagePath = picked.path);
  }

  /// Saves the edited profile.
  ///
  /// [cubit] is passed in rather than resolved here: the state's own context
  /// sits *above* the [BlocProvider] created in [build], so it cannot look the
  /// cubit up. The caller reads it from the builder context instead.
  Future<void> _save(PatientProfileCubit cubit, PatientModel patient) async {
    FocusScope.of(context).unfocus();

    final name = _nameCtrl.text.trim();
    if (name.isEmpty) {
      _showMessage(t.common.validation.enterName, isError: true);
      return;
    }

    final phone = _phoneCtrl.text.trim();
    if (phone.isNotEmpty && !AppConstants.phoneRegex.hasMatch(phone)) {
      _showMessage(t.common.validation.validPhone, isError: true);
      return;
    }

    final succeeded = await cubit.updateProfile(
      currentPatient: patient,
      name: name,
      phone: phone,
      dob: _dob,
      gender: _gender,
      localImagePath: _localImagePath,
    );
    if (!mounted) return;

    setState(() {
      _localImagePath = null;
      _editingField = ProfileField.none;
    });

    // Failures are surfaced by the cubit through the screen's listener.
    if (!succeeded) return;

    _showMessage(t.patientProfile.profileUpdated);
    if (!widget.isTab && context.canPop()) {
      context.pop();
    }
  }

  void _showMessage(String message, {bool isError = false}) {
    if (isError) {
      SnackBarHelper.showError(context, message);
    } else {
      SnackBarHelper.showSuccess(context, message);
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => PatientProfileCubit()..loadProfile(),
      child: BlocConsumer<PatientProfileCubit, PatientProfileState>(
        listener: (context, state) {
          if (state is PatientProfileError) {
            _showMessage(state.message, isError: true);
          }
        },
        builder: (context, state) {
          final isLoading =
              state is PatientProfileInitial || state is PatientProfileLoading;
          final isSaving = state is PatientProfileSaving;

          PatientModel? patient;
          if (state is PatientProfileLoaded) {
            patient = state.patient;
          } else if (state is PatientProfileSaving) {
            patient = state.patient;
          }

          if (patient != null && !_isPopulated) {
            _populate(patient);
            _isPopulated = true;
          }

          return Scaffold(
            backgroundColor: AppColors.background,
            body: isLoading
                ? const PatientProfileShimmer()
                : Column(
                    children: [
                      PatientProfileHeader(
                        patient: patient,
                        localImagePath: _localImagePath,
                        onAvatarTap: _pickImage,
                        isTab: widget.isTab,
                        onSettingsTap: () =>
                            context.push(AppRoutes.patientSettings),
                      ),
                      Expanded(
                        child: SingleChildScrollView(
                          keyboardDismissBehavior:
                              ScrollViewKeyboardDismissBehavior.onDrag,
                          child: patient == null
                              ? Padding(
                                  padding: EdgeInsets.all(32.r),
                                  child: Text(
                                    t.patientProfile.noProfileData,
                                    style: context.regular14.textSecondary,
                                  ),
                                )
                              : PatientProfileView(
                                  nameCtrl: _nameCtrl,
                                  phoneCtrl: _phoneCtrl,
                                  nameFocus: _nameFocus,
                                  phoneFocus: _phoneFocus,
                                  editingField: _editingField,
                                  onEditField: _startEditing,
                                  onStopEditing: _stopEditing,
                                  email: patient.email ?? '',
                                  dob: _dob,
                                  gender: _gender,
                                  onPickDob: _pickDob,
                                  onPickGender: _pickGender,
                                ),
                        ),
                      ),
                      if (patient != null)
                        PatientProfileBottomBar(
                          isSaving: isSaving,
                          onSave: isSaving
                              ? null
                              : () => _save(
                                  context.read<PatientProfileCubit>(),
                                  patient!,
                                ),
                        ),
                    ],
                  ),
          );
        },
      ),
    );
  }
}

