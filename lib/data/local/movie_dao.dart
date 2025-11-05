import 'package:hive/hive.dart';
import '../models/movie_model.dart';

class MovieDao {
  static const String bookmarksBox = 'bookmarks_box';
  static const String trendingBox = 'trending_box';
  static const String nowPlayingBox = 'now_playing_box';

  // Bookmarks
  Future<void> addBookmark(Movie movie) async {
    final box = Hive.box<Movie>(bookmarksBox);
    await box.put(movie.id, movie);
  }

  Future<void> removeBookmark(int movieId) async {
    final box = Hive.box<Movie>(bookmarksBox);
    await box.delete(movieId);
  }

  Future<bool> isBookmarked(int movieId) async {
    final box = Hive.box<Movie>(bookmarksBox);
    return box.containsKey(movieId);
  }

  List<Movie> getBookmarkedMovies() {
    final box = Hive.box<Movie>(bookmarksBox);
    return box.values.toList();
  }

  // Cache trending
  Future<void> saveTrendingMovies(List<Movie> movies) async {
    final box = Hive.box<Movie>(trendingBox);
    await box.clear();
    for (var m in movies) {
      await box.put(m.id, m);
    }
  }

  List<Movie> getTrendingMovies() {
    final box = Hive.box<Movie>(trendingBox);
    return box.values.toList();
  }

  // Cache now playing
  Future<void> saveNowPlayingMovies(List<Movie> movies) async {
    final box = Hive.box<Movie>(nowPlayingBox);
    await box.clear();
    for (var m in movies) {
      await box.put(m.id, m);
    }
  }

  List<Movie> getNowPlayingMovies() {
    final box = Hive.box<Movie>(nowPlayingBox);
    return box.values.toList();
  }
}
