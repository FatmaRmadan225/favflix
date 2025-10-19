import 'package:flutter/material.dart';
import 'package:learn_football/features/home/presentation/views/widgets/film_poster_item.dart';

class FilmPosterListView extends StatelessWidget {
  const FilmPosterListView({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 150, 
      child: ListView.builder(
        scrollDirection: Axis.horizontal, 
        itemCount: 10, 
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemBuilder: (BuildContext context, int index) {
          return Padding(
            padding: const EdgeInsets.only(right: 12), 
            child: FilmPosterItem(),
          );
        },
      ),
    );
  }
}
