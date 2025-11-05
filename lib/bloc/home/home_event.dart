import 'package:equatable/equatable.dart';

abstract class HomeEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

// 🚀 Load all trending or popular movies
class LoadHomeMovies extends HomeEvent {}

// 🔄 Refresh the home movie list
class RefreshHomeMovies extends HomeEvent {}
