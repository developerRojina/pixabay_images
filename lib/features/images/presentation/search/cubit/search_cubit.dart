import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pixabay_favorites/features/images/presentation/search/cubit/search_state.dart';

import '../../../domain/usecase/search_images_usecase.dart';

class SearchCubit extends Cubit<SearchState> {
  final SearchImagesUseCase useCase;

  SearchCubit(this.useCase) : super(SearchState());

  Future<void> searchImages(String query, {bool loadMore = false}) async {
    if (query.isEmpty) return;

    final nextPage = loadMore ? state.page + 1 : 1;

    if (state.isLoading || (loadMore && !state.hasMore)) return;

    if (!loadMore) {
      emit(state.copyWith(isLoading: true, error: null));
    }

    try {
      final results = await useCase.call(query, page: nextPage);

      final allResults = loadMore ? [...state.results, ...results] : results;

      emit(
        state.copyWith(
          isLoading: false,
          results: allResults,
          page: nextPage,
          hasMore: results.isNotEmpty,
          error: null,
          query: query,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(isLoading: false, error: e.toString(), hasMore: false),
      );
    }
  }
}
