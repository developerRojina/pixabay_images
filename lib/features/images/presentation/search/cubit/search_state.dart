import 'package:equatable/equatable.dart';
import '../../../domain/model/entities/ image_entity.dart';

class SearchState extends Equatable {
  final bool isLoading;
  final String? error;
  final List<ImageEntity> results;
  final int page;
  final bool hasMore;
  final String query;

  const SearchState({
    this.isLoading = false,
    this.error,
    this.results = const [],
    this.page = 1,
    this.hasMore = true,
    this.query = '',
  });

  SearchState copyWith({
    bool? isLoading,
    String? error,
    List<ImageEntity>? results,
    int? page,
    bool? hasMore,
    String? query,
  }) {
    return SearchState(
      isLoading: isLoading ?? this.isLoading,
      error: error,
      results: results ?? this.results,
      page: page ?? this.page,
      hasMore: hasMore ?? this.hasMore,
      query: query ?? this.query,
    );
  }

  @override
  List<Object?> get props => [isLoading, error, results, page, hasMore,query];
}
