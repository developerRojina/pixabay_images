import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pixabay_favorites/features/images/domain/usecase/favorite_images_usecase.dart';

import '../../../domain/model/entities/ image_entity.dart';
import 'favorites_state.dart';

class FavoritesCubit extends Cubit<FavoritesState> {
  final FavoriteImagesUseCase useCase;

  FavoritesCubit(this.useCase) : super(FavoritesState()) {
    _loadFavorites();
  }

  void _loadFavorites() {
    final saved = useCase.getFavorites();
    emit(state.copyWith(favorites: saved));
  }

  void addFavorite(ImageEntity image) {
    if (state.favorites.any((e) => e.id == image.id)) return;

    final updated = [...state.favorites, image];
    emit(state.copyWith(favorites: updated));
    useCase.saveFavorites(updated);
  }

  void removeFavorite(int id) {
    final updated = state.favorites.where((item) => item.id != id).toList();
    emit(state.copyWith(favorites: updated));
    useCase.saveFavorites(updated);
  }

  bool isFavorite(int id) {
    return state.favorites.any((e) => e.id == id);
  }
}
