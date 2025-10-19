import 'package:flutter/material.dart';
import 'package:learn_football/features/film_details/presentation/views/widgets/sections.dart';

class FilmDetailsBody extends StatelessWidget {
  const FilmDetailsBody({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        Sections()
      ],
    );
  }
}