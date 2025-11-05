import 'package:movieapp/data/local/movie_dao.dart';
import 'package:movieapp/data/models/movie_response.dart';
import 'package:retrofit/retrofit.dart';
import 'package:dio/dio.dart';

part 'api_service.g.dart';
@RestApi(baseUrl: "https://api.themoviedb.org/3")
abstract class ApiService {
  factory ApiService(Dio dio, {String baseUrl}) = _ApiService;

  @GET("/trending/movie/day")
  Future<MovieResponse> getTrendingMovies(@Query("api_key") String apiKey);

  @GET("/movie/now_playing")
  Future<MovieResponse> getNowPlayingMovies(@Query("api_key") String apiKey);

  @GET("/search/movie")
  Future<MovieResponse> searchMovies(
      @Query("api_key") String apiKey, @Query("query") String query);
}
