import 'package:equatable/equatable.dart';
import '../../data/models/movie_model.dart';


abstract class BookmarksEvent extends Equatable {
  @override
  List<Object?> get props => [];
}


class LoadBookmarksEvent extends BookmarksEvent {}


class AddBookmarkEvent extends BookmarksEvent {
  final Movie movie;
  AddBookmarkEvent(this.movie);


  @override
  List<Object?> get props => [movie];
}


class RemoveBookmarkEvent extends BookmarksEvent {
  final int movieId;
  RemoveBookmarkEvent(this.movieId);


  @override
  List<Object?> get props => [movieId];
}