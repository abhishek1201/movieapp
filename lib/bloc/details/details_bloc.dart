import 'package:flutter_bloc/flutter_bloc.dart';
import 'details_event.dart';
import 'details_state.dart';
import '../../data/models/movie_model.dart';
import '../../data/repository/movie_repository.dart';

class DetailsBloc extends Bloc<DetailsEvent, DetailsState> {
  final MovieRepository repository;

  DetailsBloc(this.repository) : super(DetailsInitial()) {
    on<LoadMovieDetails>(_onLoadMovieDetails);
    on<AddToBookmarks>(_onAddToBookmarks);
    on<RemoveFromBookmarks>(_onRemoveFromBookmarks);
  }

  Future<void> _onLoadMovieDetails(
      LoadMovieDetails event, Emitter<DetailsState> emit) async {
    emit(DetailsLoading());
    try {
      final Movie movie = await repository.fetchMovieDetails(event.movieId);
      final bool isBookmarked = await repository.isBookmarked(event.movieId);
      emit(DetailsLoaded(movie: movie, isBookmarked: isBookmarked));
    } catch (e) {
      emit(DetailsError('Failed to load movie details: $e'));
    }
  }

  Future<void> _onAddToBookmarks(
      AddToBookmarks event, Emitter<DetailsState> emit) async {
    if (state is DetailsLoaded) {
      final current = state as DetailsLoaded;
      await repository.addToBookmarks(event.movie);
      emit(DetailsLoaded(movie: current.movie, isBookmarked: true));
    }
  }

  Future<void> _onRemoveFromBookmarks(
      RemoveFromBookmarks event, Emitter<DetailsState> emit) async {
    if (state is DetailsLoaded) {
      final current = state as DetailsLoaded;
      await repository.removeFromBookmarks(event.movie.id);
      emit(DetailsLoaded(movie: current.movie, isBookmarked: false));
    }
  }
}
