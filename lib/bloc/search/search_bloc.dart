import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'search_event.dart';
import 'search_state.dart';
import '../../data/repository/movie_repository.dart';
import 'package:rxdart/rxdart.dart';


class SearchBloc extends Bloc<SearchEvent, SearchState> {
  final MovieRepository repository;

  SearchBloc(this.repository) : super(SearchInitial()) {
    on<SearchQueryChanged>(_onQueryChanged,
        transformer: (events, mapper) => events
            .debounceTime(const Duration(milliseconds: 500))
            .asyncExpand(mapper));
  }

  Future<void> _onQueryChanged(
      SearchQueryChanged event, Emitter<SearchState> emit) async {
    final query = event.query.trim();
    if (query.isEmpty) {
      emit(SearchInitial());
      return;
    }

    emit(SearchLoading());
    try {
      final results = await repository.searchMovies(query);
      emit(SearchLoaded(results));
    } catch (e) {
      emit(SearchError('Failed to load search results'));
    }
  }
}
