import 'package:flutter/material.dart';

import '../models/manga.dart';
import '../widgets/manga_tile.dart';
import 'screen_form.dart';

class ListScreen extends StatefulWidget {
  const ListScreen({super.key});

  @override
  State<ListScreen> createState() => _ListScreenState();
}

class _ListScreenState extends State<ListScreen> {
  final List<Manga> _mangaList = [
    Manga(
      id: 1,
      title: 'One Piece',
      year: 1997,
      status: MangaStatus.ongoing,
      genre: 'Avantura',
      rating: 10,
    ),
    Manga(
      id: 2,
      title: 'Naruto',
      year: 1999,
      status: MangaStatus.completed,
      genre: 'Akcija',
      rating: 9,
      read: true,
      favorite: true,
    ),
    Manga(
      id: 3,
      title: 'Death Note',
      year: 2003,
      status: MangaStatus.completed,
      genre: 'Misterij',
      rating: 9,
    ),
  ];

  String _query = '';

  Future<void> _openForm({Manga? manga}) async {
    final result = await Navigator.push<Manga>(
      context,
      MaterialPageRoute(builder: (context) => FormScreen(manga: manga)),
    );
    if (result == null || !mounted) {
      return;
    }
    setState(() {
      final index = _mangaList.indexWhere((m) => m.id == result.id);
      if (index == -1) {
        _mangaList.add(result);
      } else {
        _mangaList[index] = result;
      }
    });
  }

  void _delete(Manga manga) {
    final index = _mangaList.indexOf(manga);
    setState(() {
      _mangaList.remove(manga);
    });
    final messenger = ScaffoldMessenger.of(context);
    messenger.hideCurrentSnackBar();
    messenger.showSnackBar(
      SnackBar(
        content: Text('Obrisano: ${manga.title}'),
        persist: false,
        action: SnackBarAction(
          label: 'Poništi',
          onPressed: () {
            setState(() {
              _mangaList.insert(index.clamp(0, _mangaList.length), manga);
            });
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final found = _mangaList
        .where(
          (manga) => manga.title.toLowerCase().contains(_query.toLowerCase()),
        )
        .toList();
    final readCount = _mangaList.where((manga) => manga.read).length;

    return Scaffold(
      appBar: AppBar(title: const Text('Mangateka')),
      floatingActionButton: FloatingActionButton(
        onPressed: _openForm,
        tooltip: 'Nova manga',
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
            'Pročitano: $readCount / ${_mangaList.length}',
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
                ? const Center(child: Text('Nema mangi'))
                : ListView(
                    padding: const EdgeInsets.only(bottom: 80),
                    children: [
                      for (final manga in found)
                        Dismissible(
                          key: ValueKey(manga.id),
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
                          onDismissed: (_) => _delete(manga),
                          child: MangaTile(
                            manga: manga,
                            onReadChanged: (value) {
                              setState(() {
                                manga.read = value;
                              });
                            },
                            onFavoriteToggled: () {
                              setState(() {
                                manga.favorite = !manga.favorite;
                              });
                            },
                            onEdit: () => _openForm(manga: manga),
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
