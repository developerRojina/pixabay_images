import '../model/entities/ image_entity.dart';
import '../repository/image_repository.dart';

class FavoriteImagesUseCase {
  final ImageRepository repository;

  FavoriteImagesUseCase(this.repository);

  List<ImageEntity> getFavorites() {
    return repository.getFavourites();
  }

  void saveFavorites(List<ImageEntity> favourites) {
    return repository.setFavourites(favourites);
  }
}
