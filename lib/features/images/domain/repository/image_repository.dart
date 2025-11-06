import '../model/entities/ image_entity.dart';

abstract class ImageRepository {
  Future<List<ImageEntity>> searchImages(String query, int page);

  List<ImageEntity> getFavourites();

  void setFavourites(List<ImageEntity> favorites);
}
