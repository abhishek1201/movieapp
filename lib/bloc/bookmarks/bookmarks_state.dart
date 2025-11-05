import 'package:equatable/equatable.dart';
import '../../data/models/movie_model.dart';


abstract class BookmarksState extends Equatable {
  @override
  List<Object?> get props => [];
}


class BookmarksInitial extends BookmarksState {}


class BookmarksLoading extends BookmarksState {}


class BookmarksLoaded extends BookmarksState {
  final List<Movie> bookmarks;
  BookmarksLoaded(this.bookmarks);


  @override
  List<Object?> get props => [bookmarks];
}


class BookmarksError extends BookmarksState {
  final String message;
  BookmarksError(this.message);


  @override
  List<Object?> get props => [message];
}