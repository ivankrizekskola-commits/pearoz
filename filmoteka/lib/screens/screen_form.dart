import 'package:flutter/material.dart';

import '../models/movie.dart';
import '../validators.dart';

class FormScreen extends StatefulWidget {
  const FormScreen({super.key, this.movie});

  final Movie? movie;

  @override
  State<FormScreen> createState() => _FormScreenState();
}

class _FormScreenState extends State<FormScreen> {
  static const _genres = [
    'Akcija',
    'Animirani',
    'Drama',
    'Komedija',
    'Znanstvena fantastika',
  ];

  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _yearController = TextEditingController();
  final _yearFocus = FocusNode();

  MovieType _type = MovieType.movie;
  String _genre = 'Drama';
  double _rating = 5;
  bool _watched = false;
  bool _favorite = false;

  bool get _isEditing => widget.movie != null;

  @override
  void initState() {
    super.initState();
    final movie = widget.movie;
    if (movie != null) {
      _titleController.text = movie.title;
      _yearController.text = '${movie.year}';
      _type = movie.type;
      _genre = movie.genre;
      _rating = movie.rating;
      _watched = movie.watched;
      _favorite = movie.favorite;
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _yearController.dispose();
    _yearFocus.dispose();
    super.dispose();
  }

  void _clear() {
    _formKey.currentState?.reset();
    setState(() {
      _type = MovieType.movie;
      _genre = 'Drama';
      _rating = 5;
      _watched = false;
      _favorite = false;
    });
  }

  void _save() {
    if (!_formKey.currentState!.validate()) {
      return;
    }
    final movie = Movie(
      id: widget.movie?.id ?? DateTime.now().microsecondsSinceEpoch,
      title: _titleController.text.trim(),
      year: int.parse(_yearController.text.trim()),
      type: _type,
      genre: _genre,
      rating: _rating,
      watched: _watched,
      favorite: _favorite,
    );
    Navigator.pop(context, movie);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(_isEditing ? 'Uredi film' : 'Novi film')),
      body: Form(
        key: _formKey,
        autovalidateMode: AutovalidateMode.onUserInteraction,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextFormField(
                controller: _titleController,
                textInputAction: TextInputAction.next,
                onFieldSubmitted: (_) => _yearFocus.requestFocus(),
                validator: validateTitle,
                decoration: const InputDecoration(
                  labelText: 'Naslov',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _yearController,
                focusNode: _yearFocus,
                keyboardType: TextInputType.number,
                validator: validateYear,
                onFieldSubmitted: (_) => _save(),
                decoration: InputDecoration(
                  labelText: 'Godina',
                  helperText: 'Od $minYear do $maxYear',
                  border: const OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              RadioGroup<MovieType>(
                groupValue: _type,
                onChanged: (value) {
                  if (value != null) {
                    setState(() {
                      _type = value;
                    });
                  }
                },
                child: const Column(
                  children: [
                    RadioListTile<MovieType>(
                      value: MovieType.movie,
                      title: Text('Film'),
                    ),
                    RadioListTile<MovieType>(
                      value: MovieType.series,
                      title: Text('Serija'),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              const Text('Žanr'),
              DropdownButton<String>(
                value: _genre,
                isExpanded: true,
                items: _genres
                    .map(
                      (genre) =>
                          DropdownMenuItem(value: genre, child: Text(genre)),
                    )
                    .toList(),
                onChanged: (value) {
                  if (value != null) {
                    setState(() {
                      _genre = value;
                    });
                  }
                },
              ),
              const SizedBox(height: 12),
              Text('Ocjena: ${_rating.round()}'),
              Slider(
                value: _rating,
                min: 1,
                max: 10,
                divisions: 9,
                label: '${_rating.round()}',
                onChanged: (value) {
                  setState(() {
                    _rating = value;
                  });
                },
              ),
              CheckboxListTile(
                title: const Text('Pogledano'),
                value: _watched,
                onChanged: (value) {
                  setState(() {
                    _watched = value ?? false;
                  });
                },
              ),
              SwitchListTile(
                title: const Text('Favorit'),
                value: _favorite,
                onChanged: (value) {
                  setState(() {
                    _favorite = value;
                  });
                },
              ),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  OutlinedButton.icon(
                    onPressed: _clear,
                    icon: const Icon(Icons.clear),
                    label: const Text('Očisti'),
                  ),
                  const SizedBox(width: 12),
                  FilledButton(onPressed: _save, child: const Text('Spremi')),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
