import 'package:flutter/material.dart';

import '../models/movie.dart';

class MovieTile extends StatelessWidget {
  const MovieTile({
    super.key,
    required this.movie,
    required this.onWatchedChanged,
    required this.onFavoriteToggled,
    required this.onEdit,
  });

  final Movie movie;
  final ValueChanged<bool> onWatchedChanged;
  final VoidCallback onFavoriteToggled;
  final VoidCallback onEdit;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 8),
          child: Checkbox(
            value: movie.watched,
            onChanged: (value) => onWatchedChanged(value ?? false),
          ),
        ),
        Expanded(
          child: InkWell(
            onLongPress: onEdit,
            onDoubleTap: onFavoriteToggled,
            child: ListTile(
              title: Text(
                movie.title,
                style: TextStyle(
                  decoration: movie.watched
                      ? TextDecoration.lineThrough
                      : null,
                ),
              ),
              subtitle: Text(
                '${movie.typeLabel}, ${movie.year}, ${movie.genre}, '
                'ocjena ${movie.rating.round()}',
              ),
              trailing: Icon(
                movie.favorite ? Icons.favorite : Icons.favorite_border,
                color: Colors.red,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
