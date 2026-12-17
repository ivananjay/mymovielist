// Widget reusable: rating 0-10 ditampilkan sebagai 5 bintang + angka.

import 'package:flutter/material.dart';

class BintangRating extends StatelessWidget {
  const BintangRating({super.key, required this.rating, this.ukuran = 18});

  final double rating;
  final double ukuran;

  @override
  Widget build(BuildContext context) {
    final nilai = rating / 2; // skala 0-5
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (var i = 1; i <= 5; i++)
          Icon(
            nilai >= i
                ? Icons.star
                : (nilai >= i - 0.5 ? Icons.star_half : Icons.star_border),
            color: Colors.amber,
            size: ukuran,
          ),
        const SizedBox(width: 6),
        Text(
          rating.toStringAsFixed(1),
          style: TextStyle(
            fontSize: ukuran * 0.8,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}
