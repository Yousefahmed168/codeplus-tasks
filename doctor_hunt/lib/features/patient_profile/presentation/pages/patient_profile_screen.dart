import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../core/routes/app_routes.dart';
import '../../../../core/utils/constants.dart';
import '../../../../core/utils/snack_bar_helper.dart';
import '../../../../i18n/strings.g.dart';
import '../../../../core/models/patient_model.dart';
import '../../../auth/presentation/cubit/patient_profile_cubit.dart';
import '../../../auth/presentation/cubit/patient_profile_state.dart';
import '../widgets/patient_profile_body.dart';
import '../widgets/patient_profile_dialogs.dart';
import 'patient_profile_view.dart';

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
    final picked = await showDateOfBirthPicker(context, currentDob: _dob);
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
    final selected = await showGenderPickerSheet(
      context,
      currentGender: _gender,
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

          return PatientProfileBody(
            isLoading: isLoading,
            isSaving: isSaving,
            isTab: widget.isTab,
            patient: patient,
            localImagePath: _localImagePath,
            nameCtrl: _nameCtrl,
            phoneCtrl: _phoneCtrl,
            nameFocus: _nameFocus,
            phoneFocus: _phoneFocus,
            editingField: _editingField,
            dob: _dob,
            gender: _gender,
            onAvatarTap: _pickImage,
            onSettingsTap: () => context.push(AppRoutes.patientSettings),
            onEditField: _startEditing,
            onStopEditing: _stopEditing,
            onPickDob: _pickDob,
            onPickGender: _pickGender,
            onSave: () =>
                _save(context.read<PatientProfileCubit>(), patient!),
          );
        },
      ),
    );
  }
}

