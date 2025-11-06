import 'package:get_it/get_it.dart';
import 'package:http/http.dart' as http;
import 'package:pixabay_favorites/core/di/injector.dart';
import 'package:pixabay_favorites/features/images/data/local/image_local_source.dart';
import 'package:pixabay_favorites/features/images/domain/usecase/favorite_images_usecase.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../data/remote/image_data_source.dart';
import '../data/repository/images_repository_impl.dart';
import '../domain/repository/image_repository.dart';
import '../domain/usecase/search_images_usecase.dart';
import '../presentation/favourites/cubit/favorites_cubit.dart';
import '../presentation/search/cubit/search_cubit.dart';

Future<void> initImagesFeature() async {
  locator.registerLazySingleton(() => http.Client());
  locator.registerLazySingleton(() => ImageDataSource());
  locator.registerFactory(() => ImageLocalSource(locator<SharedPreferences>()));
  locator.registerLazySingleton<ImageRepository>(
    () => ImagesRepositoryImpl(
      locator<ImageDataSource>(),
      locator<ImageLocalSource>(),
    ),
  );
  locator.registerLazySingleton(() => SearchImagesUseCase(locator()));
  locator.registerLazySingleton(() => FavoriteImagesUseCase(locator()));
  locator.registerFactory(() => SearchCubit(locator()));

  locator.registerFactory(() => FavoritesCubit(locator()));
}
