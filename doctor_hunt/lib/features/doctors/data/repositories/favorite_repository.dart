import '../../../../core/services/favorite_service.dart';

/// Favorite doctors of a patient.
abstract interface class FavoriteRepository {
  Stream<Set<String>> watchFavoriteIds(String patientUid);
  Future<bool> isFavorited({
    required String patientUid,
    required String doctorUid,
  });
  Future<bool> toggleFavorite({
    required String patientUid,
    required String doctorUid,
  });
  Future<void> addFavorite({
    required String patientUid,
    required String doctorUid,
  });
  Future<void> removeFavorite({
    required String patientUid,
    required String doctorUid,
  });
}

/// [FavoriteRepository] backed by [FavoriteService].
class FirebaseFavoriteRepository implements FavoriteRepository {
  FirebaseFavoriteRepository(this._favoriteService);

  final FavoriteService _favoriteService;

  @override
  Stream<Set<String>> watchFavoriteIds(String patientUid) =>
      _favoriteService.streamFavoriteIds(patientUid);

  @override
  Future<bool> isFavorited({
    required String patientUid,
    required String doctorUid,
  }) => _favoriteService.isFavorited(
    patientUid: patientUid,
    doctorUid: doctorUid,
  );

  @override
  Future<bool> toggleFavorite({
    required String patientUid,
    required String doctorUid,
  }) => _favoriteService.toggleFavorite(
    patientUid: patientUid,
    doctorUid: doctorUid,
  );

  @override
  Future<void> addFavorite({
    required String patientUid,
    required String doctorUid,
  }) => _favoriteService.addFavorite(
    patientUid: patientUid,
    doctorUid: doctorUid,
  );

  @override
  Future<void> removeFavorite({
    required String patientUid,
    required String doctorUid,
  }) => _favoriteService.removeFavorite(
    patientUid: patientUid,
    doctorUid: doctorUid,
  );
}
