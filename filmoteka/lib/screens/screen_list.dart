import 'package:flutter/material.dart';

import '../models/movie.dart';
import '../widgets/movie_tile.dart';
import 'screen_form.dart';

class ListScreen extends StatefulWidget {
  const ListScreen({super.key});

  @override
  State<ListScreen> createState() => _ListScreenState();
}

class _ListScreenState extends State<ListScreen> {
  final List<Movie> _movies = [
    Movie(
      id: 1,
      title: 'Interstellar',
      year: 2014,
      type: MovieType.movie,
      genre: 'Znanstvena fantastika',
      rating: 9,
    ),
    Movie(
      id: 2,
      title: 'Shrek',
      year: 2001,
      type: MovieType.movie,
      genre: 'Animirani',
      rating: 8,
      watched: true,
      favorite: true,
    ),
    Movie(
      id: 3,
      title: 'Breaking Bad',
      year: 2008,
      type: MovieType.series,
      genre: 'Drama',
      rating: 10,
    ),
  ];

  String _query = '';

  Future<void> _openForm({Movie? movie}) async {
    final result = await Navigator.push<Movie>(
      context,
      MaterialPageRoute(builder: (context) => FormScreen(movie: movie)),
    );
    if (result == null || !mounted) {
      return;
    }
    setState(() {
      final index = _movies.indexWhere((m) => m.id == result.id);
      if (index == -1) {
        _movies.add(result);
      } else {
        _movies[index] = result;
      }
    });
  }

  void _delete(Movie movie) {
    final index = _movies.indexOf(movie);
    setState(() {
      _movies.remove(movie);
    });
    final messenger = ScaffoldMessenger.of(context);
    messenger.hideCurrentSnackBar();
    messenger.showSnackBar(
      SnackBar(
        content: Text('Obrisano: ${movie.title}'),
        persist: false,
        action: SnackBarAction(
          label: 'Poništi',
          onPressed: () {
            setState(() {
              _movies.insert(index.clamp(0, _movies.length), movie);
            });
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final found = _movies
        .where(
          (movie) => movie.title.toLowerCase().contains(_query.toLowerCase()),
        )
        .toList();
    final watchedCount = _movies.where((movie) => movie.watched).length;

    return Scaffold(
      appBar: AppBar(title: const Text('Filmoteka')),
      floatingActionButton: FloatingActionButton(
        onPressed: _openForm,
        tooltip: 'Novi film',
        child: const Icon(Icons.add),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              decoration: const InputDecoration(
                labelText: 'Traži',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
              ),
              onChanged: (value) {
                setState(() {
                  _query = value;
                });
              },
            ),
          ),
          Text(
            'Pogledano: $watchedCount / ${_movies.length}',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          if (_query.isNotEmpty) Text('Pronađeno: ${found.length}'),
          const SizedBox(height: 4),
          Text(
            'Dugi dodir: uredi · Dvostruki dodir: favorit · Povuci: obriši',
            style: Theme.of(context).textTheme.bodySmall,
          ),
          const SizedBox(height: 8),
          Expanded(
            child: found.isEmpty
                ? const Center(child: Text('Nema filmova'))
                : ListView(
                    padding: const EdgeInsets.only(bottom: 80),
                    children: [
                      for (final movie in found)
                        Dismissible(
                          key: ValueKey(movie.id),
                          direction: DismissDirection.endToStart,
                          background: Container(
                            color: Colors.red,
                            alignment: Alignment.centerRight,
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            child: const Icon(
                              Icons.delete,
                              color: Colors.white,
                            ),
                          ),
                          onDismissed: (_) => _delete(movie),
                          child: MovieTile(
                            movie: movie,
                            onWatchedChanged: (value) {
                              setState(() {
                                movie.watched = value;
                              });
                            },
                            onFavoriteToggled: () {
                              setState(() {
                                movie.favorite = !movie.favorite;
                              });
                            },
                            onEdit: () => _openForm(movie: movie),
                          ),
                        ),
                    ],
                  ),
          ),
        ],
      ),
    );
  }
}
