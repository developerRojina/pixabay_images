import 'package:equatable/equatable.dart';

import '../../../domain/model/entities/ image_entity.dart';

class FavoritesState extends Equatable {
  final List<ImageEntity> favorites;

  const FavoritesState({this.favorites = const []});

  FavoritesState copyWith({List<ImageEntity>? favorites}) {
    return FavoritesState(favorites: favorites ?? this.favorites);
  }

  @override
  List<Object?> get props => [favorites];
}
