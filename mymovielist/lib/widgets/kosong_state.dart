// Widget reusable: tampilan kosong (empty state) dengan ikon besar.

import 'package:flutter/material.dart';

class KosongState extends StatelessWidget {
  const KosongState({
    super.key,
    required this.ikon,
    required this.judul,
    required this.pesan,
  });

  final IconData ikon;
  final String judul;
  final String pesan;

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              ikon,
              size: 88,
              color: tema.colorScheme.primary.withValues(alpha: 0.5),
            ),
            const SizedBox(height: 12),
            Text(judul, style: tema.textTheme.titleMedium),
            const SizedBox(height: 4),
            Text(pesan, textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }
}
