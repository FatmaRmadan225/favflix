import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:learn_football/core/utils/constats.dart';
import 'package:learn_football/features/favourite/presentation/manager/favourite_cubit/favourite_cubit.dart';
import 'package:learn_football/features/film_details/data/models/movie_details/movie_details.dart';

class Favorite extends StatefulWidget {
  final MovieDetails movie;
  const Favorite({super.key, required this.movie});

  @override
  State<Favorite> createState() => _FavoriteState();
}

class _FavoriteState extends State<Favorite> {
  bool _isFavorite = false;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _checkIfFavorite();
  }

  Future<void> _checkIfFavorite() async {
    final favCubit = context.read<FavoriteCubit>();
    final exists = await favCubit.isFavorite(
      widget.movie.id.toString(),
      userEmail,
    );
    setState(() {
      _isFavorite = exists;
      _loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_loading) {
      return const CircularProgressIndicator(color: Colors.red);
    }

    return IconButton(
      icon: Icon(
        _isFavorite ? Icons.favorite : Icons.favorite_border,
        color: Colors.red,
      ),
      onPressed: () async {
        final favCubit = context.read<FavoriteCubit>();
        if (_isFavorite) {
          await favCubit.removeFromFavorite(
              widget.movie.id.toString(), userEmail);
        } else {
          await favCubit.addToFavorite(
            widget.movie.id.toString(),
            userEmail,
            widget.movie.title,
            widget.movie.posterPath ?? '',
          );
        }
        setState(() => _isFavorite = !_isFavorite);
      },
    );
  }
}
