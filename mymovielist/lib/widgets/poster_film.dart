// Widget reusable: poster film (foto dari kamera) atau placeholder.

import 'dart:io';

import 'package:flutter/material.dart';

class PosterFilm extends StatelessWidget {
  const PosterFilm({
    super.key,
    this.path,
    this.width = 64,
    this.height = 90,
    this.radius = 8,
  });

  final String? path;
  final double width;
  final double height;
  final double radius;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(radius),
      child: SizedBox(
        width: width,
        height: height,
        child: path == null
            ? _placeholder(context)
            : Image.file(
                File(path!),
                fit: BoxFit.cover,
                errorBuilder: (context, error, stack) => _placeholder(context),
              ),
      ),
    );
  }

  Widget _placeholder(BuildContext context) {
    final warna = Theme.of(context).colorScheme;
    return Container(
      color: warna.primaryContainer,
      child: Center(
        child: Icon(
          Icons.movie_creation_outlined,
          size: height * 0.35,
          color: warna.onPrimaryContainer,
        ),
      ),
    );
  }
}
