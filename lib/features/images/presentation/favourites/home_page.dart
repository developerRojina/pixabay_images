import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pixabay_favorites/features/images/presentation/image_list_context.dart';
import '../search/search_page.dart';
import '../widgets/images_list.dart';
import 'cubit/favorites_cubit.dart';
import 'cubit/favorites_state.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('My Favorite Images')),
      body: BlocBuilder<FavoritesCubit, FavoritesState>(
        builder: (context, state) {
          if (state.favorites.isEmpty) {
            return const Center(child: Text('Your favorite list is empty'));
          }
          return ImagesList(
            items: state.favorites,
            listContext: ImageListContext.home,
            onLoadNextPage: () => {},
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => SearchPage()),
          );
        },
      ),
    );
  }
}
