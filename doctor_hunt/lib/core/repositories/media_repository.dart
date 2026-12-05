import '../services/cloudinary_service.dart';

/// Image hosting boundary (Cloudinary today, anything else tomorrow).
abstract interface class MediaRepository {
  Future<String> uploadImage({required String filePath, String? folder});
  Future<String> uploadImageBytes({
    required List<int> bytes,
    required String fileName,
    String? folder,
  });
}

/// [MediaRepository] backed by [CloudinaryService].
class CloudinaryMediaRepository implements MediaRepository {
  CloudinaryMediaRepository(this._cloudinaryService);

  final CloudinaryService _cloudinaryService;

  @override
  Future<String> uploadImage({required String filePath, String? folder}) =>
      _cloudinaryService.uploadImage(filePath: filePath, folder: folder);

  @override
  Future<String> uploadImageBytes({
    required List<int> bytes,
    required String fileName,
    String? folder,
  }) => _cloudinaryService.uploadImageBytes(
    bytes: bytes,
    fileName: fileName,
    folder: folder,
  );
}
