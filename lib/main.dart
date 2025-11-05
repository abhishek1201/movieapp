import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:dio/dio.dart';
import 'package:movieapp/bloc/bookmarks/bookmarks_event.dart';
import 'package:movieapp/data/repository/movie_repository.dart';
import 'package:movieapp/presentation/screens/details_screen.dart';

import 'data/local/movie_dao.dart';
import 'data/network/retrofit_client.dart';

import 'data/models/movie_model.dart';
import 'presentation/screens/home_screen.dart';
import 'bloc/home/home_bloc.dart';
import 'bloc/search/search_bloc.dart';
import 'bloc/bookmarks/bookmarks_bloc.dart';
import 'bloc/home/home_event.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Hive.initFlutter();
  Hive.registerAdapter(MovieAdapter()); // generated
  await Hive.openBox<Movie>(MovieDao.bookmarksBox);
  await Hive.openBox<Movie>(MovieDao.trendingBox);
  await Hive.openBox<Movie>(MovieDao.nowPlayingBox);

  final apiService = RetrofitClient.create();
  final movieDao = MovieDao();
  final movieRepository = MovieRepository(apiService, movieDao);

  runApp(MyApp(repository: movieRepository, dao: movieDao));
}

class MyApp extends StatelessWidget {
  final MovieRepository repository;
  final MovieDao dao;
  const MyApp({super.key, required this.repository, required this.dao});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<HomeBloc>(create: (_) => HomeBloc(repository)..add(LoadHomeMovies())),
        BlocProvider<SearchBloc>(create: (_) => SearchBloc(repository)),
        BlocProvider<BookmarksBloc>(create: (_) => BookmarksBloc(dao)..add(LoadBookmarksEvent())),
      ],
      child:MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Movie App',
        onGenerateRoute: (settings) {
          final uri = Uri.parse(settings.name ?? '');
          if (uri.scheme == 'myapp' && uri.host == 'movie') {
            final id = int.tryParse(uri.pathSegments.first);
            if (id != null) {
              // Load the movie details via bloc/repository
              return MaterialPageRoute(
                builder: (_) => MovieDetailsScreen(
                  movie: Movie(
                    id: id,
                    title: 'Shared Movie $id',
                    overview: 'This is a shared movie link.',
                    posterPath: '',
                    voteAverage: 0,
                  ),
                ),
              );
            }
          }
          return null;
        },
        home: const HomeScreen(),
      ),

    );
  }
}
