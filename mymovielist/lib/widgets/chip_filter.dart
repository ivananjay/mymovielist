// Widget reusable: ChipFilter (filter genre) dan ChipGenre (label berwarna).

import 'package:flutter/material.dart';

import '../utils/helper.dart';

/// Chip filter: chip aktif berwarna berbeda dari chip lain.
class ChipFilter extends StatelessWidget {
  const ChipFilter({
    super.key,
    required this.label,
    required this.aktif,
    required this.onTap,
  });

  final String label;
  final bool aktif;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: ChoiceChip(
        label: Text(label),
        selected: aktif,
        onSelected: (_) => onTap(),
        selectedColor: Theme.of(context).colorScheme.primary,
        checkmarkColor: Colors.white,
        labelStyle: TextStyle(color: aktif ? Colors.white : null),
      ),
    );
  }
}

/// Chip genre berwarna sesuai genre.
class ChipGenre extends StatelessWidget {
  const ChipGenre({super.key, required this.genre});

  final String genre;

  @override
  Widget build(BuildContext context) {
    return Chip(
      label: Text(
        genre,
        style: const TextStyle(color: Colors.white, fontSize: 12),
      ),
      backgroundColor: warnaGenre(genre),
      side: BorderSide.none,
      visualDensity: VisualDensity.compact,
      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
    );
  }
}
