import '../model/entities/ image_entity.dart';
import '../repository/image_repository.dart';

class SearchImagesUseCase {
  final ImageRepository repository;

  SearchImagesUseCase(this.repository);

  Future<List<ImageEntity>> call(String query, {int page = 1}) {
    return repository.searchImages(query, page);
  }
}
