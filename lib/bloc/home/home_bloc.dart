import 'package:flutter_bloc/flutter_bloc.dart';
import 'home_event.dart';
import 'home_state.dart';
import '../../data/repository/movie_repository.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  final MovieRepository repository;

  HomeBloc(this.repository) : super(HomeInitial()) {
    on<LoadHomeMovies>(_onLoadMovies);
    on<RefreshHomeMovies>(_onRefreshMovies);
  }

  Future<void> _onLoadMovies(
      LoadHomeMovies event, Emitter<HomeState> emit) async {
    emit(HomeLoading());
    try {
      final movies = await repository.fetchTrendingMovies();
      emit(HomeLoaded(movies));
    } catch (e) {
      emit(HomeError('Failed to load movies.'));
    }
  }

  Future<void> _onRefreshMovies(
      RefreshHomeMovies event, Emitter<HomeState> emit) async {
    try {
      final movies = await repository.fetchTrendingMovies();
      emit(HomeLoaded(movies));
    } catch (e) {
      emit(HomeError('Failed to refresh movies.'));
    }
  }
}
