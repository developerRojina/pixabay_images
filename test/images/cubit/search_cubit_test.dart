import 'package:flutter_test/flutter_test.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:pixabay_favorites/features/images/domain/model/entities/%20image_entity.dart';
import 'package:pixabay_favorites/features/images/domain/usecase/search_images_usecase.dart';
import 'package:pixabay_favorites/features/images/presentation/search/cubit/search_cubit.dart';
import 'package:pixabay_favorites/features/images/presentation/search/cubit/search_state.dart';

class MockSearchImagesUseCase extends Mock implements SearchImagesUseCase {}

void main() {
  late SearchCubit cubit;
  late MockSearchImagesUseCase mockUseCase;

  final testQuery = 'cats';
  final testResult = [
    ImageEntity(
      id: 1,
      user: 'TestUser',
      imageUrl: 'https://example.com/image.jpg',
      imageSize: 1234,
    ),
  ];

  setUp(() {
    mockUseCase = MockSearchImagesUseCase();
    cubit = SearchCubit(mockUseCase);
  });

  tearDown(() {
    cubit.close();
  });

  blocTest<SearchCubit, SearchState>(
    'emits [loading, success] when searchImages succeeds',
    build: () {
      when(
        () => mockUseCase.call(testQuery, page: any(named: 'page')),
      ).thenAnswer((_) async => testResult);
      return cubit;
    },
    act: (cubit) => cubit.searchImages(testQuery),
    expect: () => [
      SearchState(isLoading: true, results: [], error: null),
      SearchState(
        isLoading: false,
        results: testResult,
        error: null,
        page: 1,
        hasMore: true,
      ),
    ],
  );

  blocTest<SearchCubit, SearchState>(
    'emits [loading, error] when searchImages fails',
    build: () {
      when(
        () => mockUseCase.call(testQuery, page: any(named: 'page')),
      ).thenThrow(Exception('Failed to fetch'));
      return cubit;
    },
    act: (cubit) => cubit.searchImages(testQuery),
    expect: () => [
      SearchState(isLoading: true, results: [], error: null),
      SearchState(
        isLoading: false,
        results: [],
        error: 'Exception: Failed to fetch',
        page: 1,
        hasMore: false,
      ),
    ],
  );

  blocTest<SearchCubit, SearchState>(
    'does nothing when query is empty',
    build: () => cubit,
    act: (cubit) => cubit.searchImages(''),
    expect: () => [],
  );

  blocTest<SearchCubit, SearchState>(
    'appends results when loadMore is true',
    build: () {
      when(
        () => mockUseCase.call(testQuery, page: any(named: 'page')),
      ).thenAnswer((invocation) async {
        final page = invocation.namedArguments[#page] as int;
        return [
          ImageEntity(
            id: page,
            user: 'User$page',
            imageUrl: 'https://example.com/image$page.jpg',
            imageSize: 1000 * page,
          ),
        ];
      });
      return cubit;
    },
    act: (cubit) async {
      await cubit.searchImages(testQuery); // first page
      await cubit.searchImages(testQuery, loadMore: true); // second page
    },
    expect: () => [
      // First page loading
      const SearchState(isLoading: true, results: [], error: null),
      SearchState(
        isLoading: false,
        results: [
          ImageEntity(
            id: 1,
            user: 'User1',
            imageUrl: 'https://example.com/image1.jpg',
            imageSize: 1000,
          ),
        ],
        error: null,
        page: 1,
        hasMore: true,
      ),
      // Load more appends
      SearchState(
        isLoading: false,
        results: [
          ImageEntity(
            id: 1,
            user: 'User1',
            imageUrl: 'https://example.com/image1.jpg',
            imageSize: 1000,
          ),
          ImageEntity(
            id: 2,
            user: 'User2',
            imageUrl: 'https://example.com/image2.jpg',
            imageSize: 2000,
          ),
        ],
        error: null,
        page: 2,
        hasMore: true,
      ),
    ],
  );
}
