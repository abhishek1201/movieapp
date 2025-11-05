import 'package:equatable/equatable.dart';
import '../../data/models/movie_model.dart';

abstract class DetailsState extends Equatable {
  @override
  List<Object?> get props => [];
}

class DetailsInitial extends DetailsState {}

class DetailsLoading extends DetailsState {}

class DetailsLoaded extends DetailsState {
  final Movie movie;
  final bool isBookmarked;

  DetailsLoaded({required this.movie, required this.isBookmarked});

  @override
  List<Object?> get props => [movie, isBookmarked];
}

class DetailsError extends DetailsState {
  final String message;
  DetailsError(this.message);

  @override
  List<Object?> get props => [message];
}
