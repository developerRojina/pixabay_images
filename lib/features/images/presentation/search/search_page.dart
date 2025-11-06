import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pixabay_favorites/features/images/presentation/image_list_context.dart';
import '../widgets/images_list.dart';
import 'cubit/search_cubit.dart';
import 'cubit/search_state.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  TextEditingController controller = TextEditingController();

  @override
  void initState() {
    super.initState();
    final currentQuery = context.read<SearchCubit>().state.query;
    controller = TextEditingController(text: currentQuery);
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Add New Images")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: controller,
                    decoration: const InputDecoration(
                      hintText: "Search for images...",
                    ),
                    textInputAction: TextInputAction.search,
                    onSubmitted: (value) {
                      if (value.trim().isNotEmpty) {
                        context.read<SearchCubit>().searchImages(value.trim());
                      }
                    },
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.search),
                  onPressed: () => context.read<SearchCubit>().searchImages(
                    controller.text.trim(),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Expanded(
              child: BlocBuilder<SearchCubit, SearchState>(
                builder: (context, state) {
                  if (state.isLoading) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  if (state.error != null) {
                    return Center(child: Text("Error: ${state.error}"));
                  }
                  if (state.results.isEmpty) {
                    return const Center(child: Text("No results found."));
                  }
                  return ImagesList(
                    items: state.results,
                    listContext: ImageListContext.search,
                    onLoadNextPage: () => {
                      context.read<SearchCubit>().searchImages(
                        controller.text,
                        loadMore: true,
                      ),
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
