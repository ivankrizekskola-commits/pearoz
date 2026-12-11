import 'package:flutter/material.dart';

import '../models/manga.dart';
import '../validators.dart';

class FormScreen extends StatefulWidget {
  const FormScreen({super.key, this.manga});

  final Manga? manga;

  @override
  State<FormScreen> createState() => _FormScreenState();
}

class _FormScreenState extends State<FormScreen> {
  static const _genres = [
    'Akcija',
    'Avantura',
    'Fantazija',
    'Komedija',
    'Misterij',
    'Romantika',
    'Sport',
  ];

  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _yearController = TextEditingController();
  final _yearFocus = FocusNode();

  MangaStatus _status = MangaStatus.ongoing;
  String _genre = 'Akcija';
  double _rating = 5;
  bool _read = false;
  bool _favorite = false;

  bool get _isEditing => widget.manga != null;

  @override
  void initState() {
    super.initState();
    final manga = widget.manga;
    if (manga != null) {
      _titleController.text = manga.title;
      _yearController.text = '${manga.year}';
      _status = manga.status;
      _genre = manga.genre;
      _rating = manga.rating;
      _read = manga.read;
      _favorite = manga.favorite;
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
      _status = MangaStatus.ongoing;
      _genre = 'Akcija';
      _rating = 5;
      _read = false;
      _favorite = false;
    });
  }

  void _save() {
    if (!_formKey.currentState!.validate()) {
      return;
    }
    final manga = Manga(
      id: widget.manga?.id ?? DateTime.now().microsecondsSinceEpoch,
      title: _titleController.text.trim(),
      year: int.parse(_yearController.text.trim()),
      status: _status,
      genre: _genre,
      rating: _rating,
      read: _read,
      favorite: _favorite,
    );
    Navigator.pop(context, manga);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(_isEditing ? 'Uredi mangu' : 'Nova manga')),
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
                  labelText: 'Godina izlaska',
                  helperText: 'Od $minYear do $maxYear',
                  border: const OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              RadioGroup<MangaStatus>(
                groupValue: _status,
                onChanged: (value) {
                  if (value != null) {
                    setState(() {
                      _status = value;
                    });
                  }
                },
                child: const Column(
                  children: [
                    RadioListTile<MangaStatus>(
                      value: MangaStatus.ongoing,
                      title: Text('U tijeku'),
                    ),
                    RadioListTile<MangaStatus>(
                      value: MangaStatus.completed,
                      title: Text('Završena'),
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
                title: const Text('Pročitano'),
                value: _read,
                onChanged: (value) {
                  setState(() {
                    _read = value ?? false;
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
