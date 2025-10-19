import 'package:flutter/material.dart';

class FilmPosterItem extends StatelessWidget {
  const FilmPosterItem({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {},
      child: AspectRatio(
        aspectRatio: 4 / 2.7,
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            image: const DecorationImage(
              image: AssetImage('assets/test.jfif'),
              fit: BoxFit.cover,
            ),
          ),
        ),
      ),
    );
  }
}
