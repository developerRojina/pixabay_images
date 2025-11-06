import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

import 'core/di/injector.dart';
import 'features/images/presentation/favourites/cubit/favorites_cubit.dart';
import 'features/images/presentation/favourites/home_page.dart';
import 'features/images/presentation/search/cubit/search_cubit.dart';

void main() async {
  await dotenv.load(fileName: ".env");
  await initDependencies();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => locator<FavoritesCubit>()),
        BlocProvider(create: (_) => locator<SearchCubit>()),
      ],
      child: MaterialApp(
        title: 'Pixabay Images',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        ),
        home: const HomePage(),
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}
