import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movieapp/bloc/bookmarks/bookmarks_bloc.dart';
import 'package:movieapp/bloc/bookmarks/bookmarks_event.dart';
import 'package:movieapp/bloc/bookmarks/bookmarks_state.dart';
import 'package:movieapp/presentation/screens/details_screen.dart';

import '../../data/models/movie_model.dart';


class BookmarksScreen extends StatelessWidget {
  const BookmarksScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Saved Movies')),
      body: BlocBuilder<BookmarksBloc, BookmarksState>(
        builder: (context, state) {
          if (state is BookmarksInitial) {
            context.read<BookmarksBloc>().add(LoadBookmarksEvent());
            return const Center(child: CircularProgressIndicator());
          } else if (state is BookmarksLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is BookmarksLoaded) {
            final movies = state.bookmarks;
            if (movies.isEmpty) {
              return const Center(child: Text('No saved movies yet.'));
            }
            return ListView.separated(
              padding: const EdgeInsets.all(12),
              separatorBuilder: (_, __) => const Divider(height: 1),
              itemCount: movies.length,
              itemBuilder: (context, index) {
                final Movie movie = movies[index];
                return ListTile(
                  leading: ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: CachedNetworkImage(
                      imageUrl: movie.posterUrl ?? '',
                      width: 60,
                      height: 80,
                      fit: BoxFit.cover,
                      placeholder: (_, __) => const Center(
                          child: CircularProgressIndicator(strokeWidth: 1.5, color: Colors.redAccent)),
                      errorWidget: (_, __, ___) => const Icon(Icons.broken_image),
                    )
                  ),
                  title: Text(movie.title),
                  subtitle: Text(
                    movie.overview,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => MovieDetailsScreen(movie: movie),
                    ),
                  ),
                );
              },
            );
          } else if (state is BookmarksError) {
            return Center(child: Text(state.message));
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }
}

