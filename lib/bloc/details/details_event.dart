import 'package:equatable/equatable.dart';
import '../../data/models/movie_model.dart';

import '../../data/models/movie_model.dart';
import 'package:equatable/equatable.dart';

abstract class DetailsEvent extends Equatable {
  const DetailsEvent();

  @override
  List<Object?> get props => [];
}

class LoadMovieDetails extends DetailsEvent {
  final int movieId;

  const LoadMovieDetails(this.movieId);

  @override
  List<Object?> get props => [movieId];
}

class AddToBookmarks extends DetailsEvent {
  final Movie movie;

  const AddToBookmarks(this.movie);

  @override
  List<Object?> get props => [movie];
}

class RemoveFromBookmarks extends DetailsEvent {
  final Movie movie;

  const RemoveFromBookmarks(this.movie);

  @override
  List<Object?> get props => [movie];
}

