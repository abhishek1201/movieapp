import '../local/movie_dao.dart';
import '../models/movie_model.dart';
import '../network/api_service.dart';
import '../../core/constants.dart';

class MovieRepository {
  final ApiService apiService;
  final MovieDao dao;

  MovieRepository(this.apiService, this.dao);

  Future<List<Movie>> fetchTrendingMovies() async {
    try {
      final response = await apiService.getTrendingMovies(ApiConstants.apiKey);
      final movies = response.results;
      await dao.saveTrendingMovies(movies);
      return movies;
    } catch (e) {
      // fallback to cache
      final cached = dao.getTrendingMovies();
      if (cached.isNotEmpty) return cached;
      rethrow; // let caller handle
    }
  }

  Future<List<Movie>> fetchNowPlayingMovies() async {
    try {
      final response = await apiService.getNowPlayingMovies(ApiConstants.apiKey);
      final movies = response.results;
      await dao.saveNowPlayingMovies(movies);
      return movies;
    } catch (e) {
      final cached = dao.getNowPlayingMovies();
      if (cached.isNotEmpty) return cached;
      rethrow;
    }
  }

  Future<Movie> fetchMovieDetails(int movieId) async {
    // Prefer API; we may not cache full details—simple dummy or call API
    // If you have an API call for details, use it; otherwise, try to find in cache
    try {
      // If ApiService has a getMovieDetails endpoint, call it; otherwise fallback:
      // final res = await apiService.getMovieDetails(movieId, Constants.apiKey);
      // return res; // adapt to your response
      // Fallback to cache or dummy:
      final trending = dao.getTrendingMovies();
      final found = trending.firstWhere((m) => m.id == movieId, orElse: () => Movie(
        id: movieId,
        title: 'Movie $movieId',
        overview: '',
        posterPath: null,
        voteAverage: 0.0,
      ));
      return found;
    } catch (e) {
      throw e;
    }
  }

  // Bookmark helpers
  Future<void> addToBookmarks(Movie movie) async => dao.addBookmark(movie);
  Future<void> removeFromBookmarks(int movieId) async => dao.removeBookmark(movieId);
  Future<bool> isBookmarked(int movieId) async => dao.isBookmarked(movieId);
  List<Movie> getBookmarkedMovies() => dao.getBookmarkedMovies();

  // Search (real API)
  Future<List<Movie>> searchMovies(String query) async {
    try {
      final res = await apiService.searchMovies(ApiConstants.apiKey, query);
      return res.results;
    } catch (e) {
      // optional: return empty or cached list
      return [];
    }
  }
}
