import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pixabay_favorites/features/images/presentation/image_list_context.dart';
import '../../domain/model/entities/ image_entity.dart';
import '../favourites/cubit/favorites_cubit.dart';
import '../search/cubit/search_cubit.dart';
import 'image_list_item.dart';

class ImagesList extends StatefulWidget {
  final List<ImageEntity> items;
  final ImageListContext listContext;
  final VoidCallback onLoadNextPage;

  const ImagesList(
      {super.key, required this.items, required this.listContext, required this.onLoadNextPage});

  @override
  State<ImagesList> createState() => _ImagesListState();
}

class _ImagesListState extends State<ImagesList> {
  final scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    scrollController.addListener(() {
      if (scrollController.position.pixels >=
          scrollController.position.maxScrollExtent) {
        widget.onLoadNextPage.call();
      }
    });
  }

  @override
  void dispose() {
    scrollController.dispose();
    super.dispose();
  }

  void _showAlertDialog(BuildContext context, int id) {
    showDialog(
      context: context,
      builder: (_) =>
          AlertDialog(
            title: const Text('Remove Image?'),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('No'),
              ),
              TextButton(
                onPressed: () {
                  context.read<FavoritesCubit>().removeFavorite(id);
                  Navigator.pop(context);
                },
                child: const Text('Yes'),
              ),
            ],
          ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final favoritesCubit = context.watch<FavoritesCubit>();
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: GridView.builder(
        controller: scrollController,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 8,
          childAspectRatio: .7,
          mainAxisSpacing: 8,
        ),
        itemCount: widget.items.length,
        itemBuilder: (context, index) {
          final image = widget.items[index];
          final isSelected = favoritesCubit.isFavorite(image.id);
          return GestureDetector(
            onTap: () {
              if (widget.listContext == ImageListContext.home) {
                _showAlertDialog(context, image.id);
              } else {
                if (isSelected) {
                  favoritesCubit.removeFavorite(image.id);
                } else {
                  favoritesCubit.addFavorite(image);
                }
              }
            },
            child: ImageListItem(
              imageUrl: image.imageUrl,
              user: image.user,
              imageSize: image.imageSize,
              isSelected:
              isSelected && widget.listContext == ImageListContext.search,
            ),
          );
        },
      ),
    );
  }
}
