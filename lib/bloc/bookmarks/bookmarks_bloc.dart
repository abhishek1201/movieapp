import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movieapp/data/local/movie_dao.dart';
import 'bookmarks_event.dart';
import 'bookmarks_state.dart';

import '../../data/models/movie_model.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movieapp/data/local/movie_dao.dart';
import 'package:movieapp/data/models/movie_model.dart';
import 'bookmarks_event.dart';
import 'bookmarks_state.dart';

class BookmarksBloc extends Bloc<BookmarksEvent, BookmarksState> {
  final MovieDao dao;

  BookmarksBloc(this.dao) : super(BookmarksInitial()) {
    on<LoadBookmarksEvent>(_onLoadBookmarks);
    on<AddBookmarkEvent>(_onAddBookmark);
    on<RemoveBookmarkEvent>(_onRemoveBookmark);
  }

  Future<void> _onLoadBookmarks(
      LoadBookmarksEvent event, Emitter<BookmarksState> emit) async {
    emit(BookmarksLoading());
    try {
      // ✅ Ensure we wait for Hive to return values
      final bookmarks = await Future.value(dao.getBookmarkedMovies());
      emit(BookmarksLoaded(bookmarks));
    } catch (e) {
      emit(BookmarksError('Failed to load bookmarks: $e'));
    }
  }

  Future<void> _onAddBookmark(
      AddBookmarkEvent event, Emitter<BookmarksState> emit) async {
    try {
      await dao.addBookmark(event.movie); // ✅ async call
      final updatedList = await Future.value(dao.getBookmarkedMovies());
      emit(BookmarksLoaded(updatedList));
    } catch (e) {
      emit(BookmarksError('Failed to add bookmark: $e'));
    }
  }

  Future<void> _onRemoveBookmark(
      RemoveBookmarkEvent event, Emitter<BookmarksState> emit) async {
    try {
      await dao.removeBookmark(event.movieId); // ✅ async call
      final updatedList = await Future.value(dao.getBookmarkedMovies());
      emit(BookmarksLoaded(updatedList));
    } catch (e) {
      emit(BookmarksError('Failed to remove bookmark: $e'));
    }
  }
}
