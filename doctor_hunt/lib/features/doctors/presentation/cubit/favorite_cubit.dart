import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/di/service_locator.dart';
import '../../../../core/models/doctor.dart';
import '../../../../i18n/strings.g.dart';
import '../../../auth/data/repositories/auth_repository.dart';
import '../../data/repositories/doctor_repository.dart';
import '../../data/repositories/favorite_repository.dart';
import 'favorite_state.dart';

class FavoriteCubit extends Cubit<FavoriteState> {
  final DoctorRepository _doctorRepository = sl<DoctorRepository>();
  final AuthRepository _authRepository = sl<AuthRepository>();
  final FavoriteRepository _favoriteRepository = sl<FavoriteRepository>();

  StreamSubscription<List<Doctor>>? _doctorsSub;
  StreamSubscription<Set<String>>? _favoritesSub;

  FavoriteCubit() : super(FavoriteInitial());

  void loadFavorites() {
    final uid = _authRepository.currentUserId;
    if (uid == null) {
      emit(FavoriteError(t.common.errorGeneric));
      return;
    }

    emit(FavoriteLoading());

    _doctorsSub?.cancel();
    _favoritesSub?.cancel();

    Set<String> currentFavoriteIds = {};
    List<Doctor> allDoctors = [];

    void emitIfReady() {
      if (allDoctors.isNotEmpty) {
        final favoriteDoctors = allDoctors
            .where((d) => d.uid != null && currentFavoriteIds.contains(d.uid))
            .toList();
        emit(FavoriteLoaded(favoriteDoctors));
      } else {
        emit(FavoriteLoaded(const []));
      }
    }

    _favoritesSub = _favoriteRepository.watchFavoriteIds(uid).listen(
      (favorites) {
        currentFavoriteIds = favorites;
        emitIfReady();
      },
      onError: (e) {
        debugPrint('FavoriteCubit: failed to load favorites: $e');
        emit(FavoriteError(t.common.errorGeneric));
      },
    );

    _doctorsSub = _doctorRepository.watchDoctors().listen(
      (doctors) {
        allDoctors = doctors;
        emitIfReady();
      },
      onError: (e) {
        debugPrint('FavoriteCubit: failed to load doctors: $e');
        emit(FavoriteError(t.common.errorGeneric));
      },
    );
  }

  Future<void> removeFavorite(String doctorUid) async {
    final uid = _authRepository.currentUserId;
    if (uid != null) {
      await _favoriteRepository.toggleFavorite(
        patientUid: uid,
        doctorUid: doctorUid,
      );
    }
  }

  Future<void> addFavorite(String doctorUid) async {
    final uid = _authRepository.currentUserId;
    if (uid != null) {
      await _favoriteRepository.addFavorite(
        patientUid: uid,
        doctorUid: doctorUid,
      );
    }
  }

  @override
  Future<void> close() {
    _doctorsSub?.cancel();
    _favoritesSub?.cancel();
    return super.close();
  }
}
