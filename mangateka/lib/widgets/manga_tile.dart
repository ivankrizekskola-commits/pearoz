import 'package:flutter/material.dart';

import '../models/manga.dart';

class MangaTile extends StatelessWidget {
  const MangaTile({
    super.key,
    required this.manga,
    required this.onReadChanged,
    required this.onFavoriteToggled,
    required this.onEdit,
  });

  final Manga manga;
  final ValueChanged<bool> onReadChanged;
  final VoidCallback onFavoriteToggled;
  final VoidCallback onEdit;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 8),
          child: Checkbox(
            value: manga.read,
            onChanged: (value) => onReadChanged(value ?? false),
          ),
        ),
        Expanded(
          child: InkWell(
            onLongPress: onEdit,
            onDoubleTap: onFavoriteToggled,
            child: ListTile(
              title: Text(
                manga.title,
                style: TextStyle(
                  decoration: manga.read ? TextDecoration.lineThrough : null,
                ),
              ),
              subtitle: Text(
                '${manga.statusLabel}, ${manga.year}, ${manga.genre}, '
                'ocjena ${manga.rating.round()}',
              ),
              trailing: Icon(
                manga.favorite ? Icons.favorite : Icons.favorite_border,
                color: Colors.red,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
