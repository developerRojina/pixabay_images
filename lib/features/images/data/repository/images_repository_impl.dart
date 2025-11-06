import 'package:pixabay_favorites/features/images/data/local/image_local_source.dart';

import '../../domain/model/entities/ image_entity.dart';
import '../../domain/repository/image_repository.dart';
import '../mapper/image_mapper.dart';
import '../remote/image_data_source.dart';

class ImagesRepositoryImpl implements ImageRepository {
  final ImageDataSource dataSource;
  final ImageLocalSource localSource;

  ImagesRepositoryImpl(this.dataSource, this.localSource);

  @override
  Future<List<ImageEntity>> searchImages(String query, int page) async {
    final response = await dataSource.searchImages(query, page);
    return ImageMapper.fromApiResponse(response);
  }

  @override
  List<ImageEntity> getFavourites() {
    return localSource.loadFavorites();
  }

  @override
  void setFavourites(List<ImageEntity> favorites) {
    localSource.saveFavorites(favorites);
  }
}
