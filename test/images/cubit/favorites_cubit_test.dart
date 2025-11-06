import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:pixabay_favorites/features/images/domain/model/entities/%20image_entity.dart';
import 'package:pixabay_favorites/features/images/domain/usecase/favorite_images_usecase.dart';
import 'package:pixabay_favorites/features/images/presentation/favourites/cubit/favorites_cubit.dart';

class MockFavoritesUseCase extends Mock implements FavoriteImagesUseCase {}

void main() {
  late FavoritesCubit cubit;
  late MockFavoritesUseCase useCase;

  final testImage = ImageEntity(
    id: 1,
    user: 'TestUser',
    imageUrl: 'https://example.com/image.jpg',
    imageSize: 1234,
  );

  setUp(() {
    useCase = MockFavoritesUseCase();
    when(() => useCase.getFavorites()).thenAnswer((_) => []);
    when(() => useCase.saveFavorites(any())).thenAnswer((_) {});
    cubit = FavoritesCubit(useCase);
  });

  test('initial state is empty', () {
    expect(cubit.state.favorites, []);
  });

  test('addFavorite adds image', () async {
    cubit.addFavorite(testImage);
    expect(cubit.state.favorites, [testImage]);
    expect(cubit.isFavorite(testImage.id), true);
    verify(() => useCase.saveFavorites([testImage])).called(1);
  });

  test('removeFavorite removes image', () async {
    cubit.addFavorite(testImage);
    cubit.removeFavorite(testImage.id);
    expect(cubit.state.favorites, []);
    expect(cubit.isFavorite(testImage.id), false);
    verify(() => useCase.saveFavorites([])).called(1);
  });

  test('adding same image twice does not duplicate', () async {
    cubit.addFavorite(testImage);
    cubit.addFavorite(testImage);
    expect(cubit.state.favorites.length, 1);
  });
}
