import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../core/di/service_locator.dart';
import '../../../../core/repositories/media_repository.dart';
import '../../../auth/data/repositories/auth_repository.dart';
import '../../data/repositories/clinic_repository.dart';

enum EditAdminProfileStatus { idle, saving, success, failed }

class EditAdminProfileState {
  const EditAdminProfileState({
    this.status = EditAdminProfileStatus.idle,
    this.imagePath,
    this.clinicLocation,
    this.emailChangeDetected = false,
    this.errorMessage,
  });

  final EditAdminProfileStatus status;

  /// Path of a freshly picked avatar, not yet uploaded.
  final String? imagePath;

  /// Central clinic location loaded from Firestore.
  final String? clinicLocation;

  /// Changing the account email requires re-authentication, which this screen
  /// cannot do — the profile is still saved, the user is just told about it.
  final bool emailChangeDetected;

  final String? errorMessage;
}

/// Owns the admin profile write: avatar upload, display-name/photo updates and
/// the central clinic location. The screen keeps only its controllers.
class EditAdminProfileCubit extends Cubit<EditAdminProfileState> {
  EditAdminProfileCubit() : super(const EditAdminProfileState());

  final ClinicRepository _clinicRepository = sl<ClinicRepository>();
  final MediaRepository _mediaRepository = sl<MediaRepository>();
  final AuthRepository _authRepository = sl<AuthRepository>();

  Future<void> load() async {
    try {
      final location = await _clinicRepository.getCentralClinicLocation();
      emit(
        EditAdminProfileState(
          status: state.status,
          imagePath: state.imagePath,
          clinicLocation: location,
        ),
      );
    } catch (e) {
      emit(
        EditAdminProfileState(
          status: EditAdminProfileStatus.failed,
          errorMessage: e.toString(),
        ),
      );
    }
  }

  Future<void> pickImage() async {
    try {
      final picked = await ImagePicker().pickImage(source: ImageSource.gallery);
      if (picked == null) return;
      emit(
        EditAdminProfileState(
          status: state.status,
          imagePath: picked.path,
          clinicLocation: state.clinicLocation,
        ),
      );
    } catch (e) {
      emit(
        EditAdminProfileState(
          status: EditAdminProfileStatus.failed,
          imagePath: state.imagePath,
          clinicLocation: state.clinicLocation,
          errorMessage: e.toString(),
        ),
      );
    }
  }

  Future<void> save({
    required String name,
    required String email,
    required String clinicLocation,
  }) async {
    if (!_authRepository.isSignedIn) return;

    emit(
      EditAdminProfileState(
        status: EditAdminProfileStatus.saving,
        imagePath: state.imagePath,
        clinicLocation: state.clinicLocation,
      ),
    );

    try {
      String? photoUrl;
      final imagePath = state.imagePath;
      if (imagePath != null) {
        photoUrl = await _mediaRepository.uploadImage(
          filePath: imagePath,
          folder: 'admin_profiles',
        );
      }

      await _authRepository.updateDisplayName(name);
      if (photoUrl != null) {
        await _authRepository.updatePhotoUrl(photoUrl);
      }

      final emailChange = await _authRepository.changeEmail(email);
      final emailChanged = emailChange != EmailChangeResult.unchanged;

      if (clinicLocation.isNotEmpty) {
        await _clinicRepository.updateCentralClinicLocation(clinicLocation);
      }

      emit(
        EditAdminProfileState(
          status: EditAdminProfileStatus.success,
          imagePath: state.imagePath,
          clinicLocation: clinicLocation,
          emailChangeDetected: emailChanged,
        ),
      );
    } catch (e) {
      emit(
        EditAdminProfileState(
          status: EditAdminProfileStatus.failed,
          imagePath: state.imagePath,
          clinicLocation: state.clinicLocation,
          errorMessage: e.toString(),
        ),
      );
    }
  }
}
