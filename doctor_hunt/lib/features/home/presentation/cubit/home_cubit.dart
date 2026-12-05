import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/di/service_locator.dart';
import '../../../../core/enums/doctor_sort.dart';
import '../../../../core/models/doctor.dart';
import '../../../../core/models/patient_model.dart';
import '../../../../core/utils/doctor_sorting.dart';
import '../../../../i18n/strings.g.dart';
import '../../../auth/data/repositories/auth_repository.dart';
import '../../../doctors/data/repositories/doctor_repository.dart';
import '../../../doctors/data/repositories/favorite_repository.dart';
import '../../../patient_profile/data/repositories/patient_repository.dart';
import 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  final DoctorRepository _doctorRepository = sl<DoctorRepository>();
  final PatientRepository _patientRepository = sl<PatientRepository>();
  final AuthRepository _authRepository = sl<AuthRepository>();
  final FavoriteRepository _favoriteRepository = sl<FavoriteRepository>();

  StreamSubscription<PatientModel?>? _patientSub;
  StreamSubscription<List<Doctor>>? _doctorsSub;
  StreamSubscription<Set<String>>? _favoritesSub;

  PatientModel? _currentPatient;
  List<Doctor> _currentDoctors = [];
  Set<String> _currentFavorites = {};

  HomeCubit() : super(HomeLoading());

  void loadHomeData() {
    emit(HomeLoading());
    final uid = _authRepository.currentUserId;

    _patientSub?.cancel();
    _doctorsSub?.cancel();
    _favoritesSub?.cancel();

    _doctorsSub = _doctorRepository.watchDoctors().listen(
      (doctors) {
        _currentDoctors = doctors;
        _emitLoaded();
      },
      onError: (e) {
        debugPrint('HomeCubit: failed to load doctors: $e');
        emit(HomeError(t.common.errorGeneric));
      },
    );

    if (uid != null) {
      _patientSub = _patientRepository.watchPatient(uid).listen(
        (patient) {
          _currentPatient = patient;
          _emitLoaded();
        },
        onError: (e) {
          debugPrint('HomeCubit: failed to load patient: $e');
          emit(HomeError(t.common.errorGeneric));
        },
      );

      _favoritesSub = _favoriteRepository.watchFavoriteIds(uid).listen(
        (favorites) {
          _currentFavorites = favorites;
          _emitLoaded();
        },
        onError: (e) {
          debugPrint('HomeCubit: failed to load favorites: $e');
          emit(HomeError(t.common.errorGeneric));
        },
      );
    } else {
      _emitLoaded();
    }
  }

  void _emitLoaded() {
    // Popular = most reviewed, Top Rated = highest rating (locked MVP scope).
    final popular = sortDoctors(_currentDoctors, DoctorSort.popular);
    final topRated = sortDoctors(_currentDoctors, DoctorSort.topRated);

    emit(
      HomeLoaded(
        patient: _currentPatient,
        doctors: _currentDoctors,
        popularDoctors: popular,
        topRatedDoctors: topRated,
        favoriteIds: _currentFavorites,
      ),
    );
  }

  Future<void> toggleFavorite(String doctorUid) async {
    final uid = _authRepository.currentUserId;
    if (uid != null) {
      await _favoriteRepository.toggleFavorite(
        patientUid: uid,
        doctorUid: doctorUid,
      );
    }
  }

  @override
  Future<void> close() {
    _patientSub?.cancel();
    _doctorsSub?.cancel();
    _favoritesSub?.cancel();
    return super.close();
  }
}
