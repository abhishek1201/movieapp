import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movieapp/bloc/search/search_bloc.dart';
import 'package:movieapp/bloc/search/search_event.dart';
import 'package:movieapp/bloc/search/search_state.dart';
import '../../data/models/movie_model.dart';

class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final searchBloc = context.read<SearchBloc>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Search Movies'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          children: [
            // 🔍 Search Bar
            TextField(
              decoration: InputDecoration(
                hintText: 'Type to search...',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onChanged: (query) {
                searchBloc.add(SearchQueryChanged(query));
              },
            ),
            const SizedBox(height: 12),

            // 🔄 Results Section
            Expanded(
              child: BlocBuilder<SearchBloc, SearchState>(
                builder: (context, state) {
                  if (state is SearchInitial) {
                    return const Center(
                      child: Text(
                        'Start typing to search for movies...',
                        style: TextStyle(fontSize: 16),
                      ),
                    );
                  } else if (state is SearchLoading) {
                    return const Center(child: CircularProgressIndicator());
                  } else if (state is SearchLoaded) {
                    if (state.results.isEmpty) {
                      return const Center(child: Text('No movies found.'));
                    }
                    return ListView.separated(
                      itemCount: state.results.length,
                      separatorBuilder: (_, __) => const Divider(height: 1),
                      itemBuilder: (context, index) {
                        final Movie movie = state.results[index];
                        return ListTile(
                          leading: movie.posterUrl != null
                              ? ClipRRect(
                            borderRadius: BorderRadius.circular(8),
                            child: CachedNetworkImage(
                              imageUrl: movie.posterUrl ?? '',
                              width: 60,
                              height: 80,
                              fit: BoxFit.cover,
                              placeholder: (_, __) => const Center(
                                  child: CircularProgressIndicator(strokeWidth: 1.5, color: Colors.redAccent)),
                              errorWidget: (_, __, ___) => const Icon(Icons.broken_image),
                            ),
                          )
                              : const Icon(Icons.movie, size: 40),
                          title: Text(movie.title),
                          subtitle: Text(
                            movie.overview,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                          onTap: () {
                            // 👉 Navigate to movie details if available
                            // Navigator.push(...);
                          },
                        );
                      },
                    );
                  } else if (state is SearchError) {
                    return Center(
                      child: Text(state.message,
                          style: const TextStyle(color: Colors.red)),
                    );
                  } else {
                    return const SizedBox.shrink();
                  }
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
