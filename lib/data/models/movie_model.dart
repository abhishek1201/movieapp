import 'package:json_annotation/json_annotation.dart';
import 'package:hive/hive.dart';

part 'movie_model.g.dart';

@HiveType(typeId: 0)
@JsonSerializable()
class Movie {
  @HiveField(0)
  final int id;

  @HiveField(1)
  final String title;

  @HiveField(2)
  @JsonKey(name: 'poster_path')
  final String? posterPath;

  @HiveField(3)
  final String overview;

  @HiveField(4)
  @JsonKey(name: 'vote_average')
  final double voteAverage;

  @HiveField(5)
  @JsonKey(name: 'release_date')
  final String? releaseDate;

  Movie({
    required this.id,
    required this.title,
    required this.posterPath,
    required this.overview,
    required this.voteAverage,
    this.releaseDate,
  });

  // ✅ Helper getter to form complete image URL
  String? get posterUrl =>
      posterPath != null && posterPath!.isNotEmpty
          ? 'https://image.tmdb.org/t/p/w500$posterPath'
          : null;

  // ✅ Helper getter for rating
  double? get rating => voteAverage;

  // ✅ JSON serialization
  factory Movie.fromJson(Map<String, dynamic> json) => _$MovieFromJson(json);
  Map<String, dynamic> toJson() => _$MovieToJson(this);
}
