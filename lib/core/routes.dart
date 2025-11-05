import 'package:flutter/material.dart';
import 'package:movieapp/presentation/screens/home_screen.dart';
import 'package:movieapp/presentation/screens/search_screen.dart';
import 'package:movieapp/presentation/screens/bookmarks_screen.dart';
import 'package:movieapp/presentation/screens/details_screen.dart';
import '../data/models/movie_model.dart';

/// 🧭 AppRoutes handles all navigation names and page mappings.
class AppRoutes {
  static const String home = '/';
  static const String search = '/search';
  static const String bookmarks = '/bookmarks';
  static const String details = '/details';

  /// Route generator for Navigator
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case home:
        return MaterialPageRoute(builder: (_) => const HomeScreen());

      case search:
        return MaterialPageRoute(builder: (_) => const SearchScreen());

      case bookmarks:
        return MaterialPageRoute(builder: (_) => const BookmarksScreen());

      case details:
        final movie = settings.arguments as Movie;
        return MaterialPageRoute(
          builder: (_) => MovieDetailsScreen(movie: movie),
        );

      default:
        return MaterialPageRoute(
          builder: (_) => const Scaffold(
            body: Center(
              child: Text('Page not found 😢'),
            ),
          ),
        );
    }
  }
}
