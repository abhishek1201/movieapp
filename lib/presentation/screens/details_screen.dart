import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movieapp/bloc/bookmarks/bookmarks_event.dart';
import 'package:share_plus/share_plus.dart';
import '../../bloc/bookmarks/bookmarks_bloc.dart';
import '../../data/models/movie_model.dart';

class MovieDetailsScreen extends StatelessWidget {
  final Movie movie;

  const MovieDetailsScreen({super.key, required this.movie});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(movie.title),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.share),
            onPressed: () {
              final link = 'myapp://movie/${movie.id}';
              Share.share(
                'Check out this movie: ${movie.title}\n$link',
                subject: 'Movie Recommendation',
              );
            },
          ),
        ],
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 🎬 Movie Poster
            Center(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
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
            ),
            const SizedBox(height: 20),

            // 🎞 Title
            Text(
              movie.title,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),

            // 📅 Release Date
            if (movie.releaseDate != null && movie.releaseDate!.isNotEmpty)
              Text(
                'Release Date: ${movie.releaseDate}',
                style: const TextStyle(color: Colors.grey),
              ),
            const SizedBox(height: 12),

            // ⭐ Rating
            if (movie.rating != null)
              Row(
                children: [
                  const Icon(Icons.star, color: Colors.amber, size: 22),
                  const SizedBox(width: 6),
                  Text(
                    movie.rating!.toStringAsFixed(1),
                    style: const TextStyle(fontSize: 16),
                  ),
                ],
              ),
            const SizedBox(height: 20),

            // 📖 Overview
            const Text(
              'Overview',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              movie.overview,
              style: const TextStyle(fontSize: 16, height: 1.4),
            ),

            const SizedBox(height: 24),

            // ❤️ Bookmark Button
            Center(
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  padding:
                  const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
                icon: const Icon(Icons.bookmark),
                label: const Text('Add to Bookmarks'),
                onPressed: () {
                  // 👉 Handle BLoC bookmark event here
                  context.read<BookmarksBloc>().add(AddBookmarkEvent(movie));
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Added to bookmarks!'),
                      duration: Duration(seconds: 1),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
