import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:learn_football/core/utils/constats.dart';
import 'package:learn_football/features/favourite/presentation/manager/favourite_cubit/favourite_cubit.dart';
import 'package:learn_football/features/favourite/presentation/manager/favourite_cubit/favourite_states.dart';
import 'package:learn_football/features/film_details/presentation/views/film_details_view.dart';

class FavoritesView extends StatelessWidget {
  const FavoritesView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => FavoriteCubit()..loadFavorites(userEmail),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Favorites ❤️'),
          backgroundColor: Colors.black,
        ),
        backgroundColor: Colors.black,
        body: BlocBuilder<FavoriteCubit, FavoriteState>(
          builder: (context, state) {
            if (state is FavoriteLoading) {
              return const Center(
                child: CircularProgressIndicator(color: Colors.red),
              );
            }

            if (state is FavoriteLoaded) {
              if (state.favorites.isEmpty) {
                return const Center(
                  child: Text(
                    'لا توجد أفلام مفضلة بعد ❤️',
                    style: TextStyle(color: Colors.white, fontSize: 18),
                  ),
                );
              }

              return ListView.builder(
                itemCount: state.favorites.length,
                itemBuilder: (context, index) {
                  final fav = state.favorites[index];
                  return ListTile(
                    contentPadding: const EdgeInsets.all(12),
                    leading: ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Image.network(
                        'https://image.tmdb.org/t/p/w200${fav['posterPath']}',
                        width: 60,
                        fit: BoxFit.cover,
                      ),
                    ),
                    title: Text(
                      fav['title'] ?? '',
                      style: const TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.bold),
                    ),
                    trailing: const Icon(Icons.arrow_forward_ios,
                        color: Colors.white70, size: 18),
                    onTap: () {
                      /// هنا هنعمل تحويل للصفحة FilmInfo
                      /// مبدئياً هنمرر MovieDetails بسيط فيه المعلومات الأساسية
                     Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                        FilmDetailsView(movieId: int.parse(fav['movieId']))

                      ),
                    );
                    },
                  );
                },
              );
            }

            if (state is FavoriteError) {
              return Center(
                child: Text(
                  'حدث خطأ: ${state.message}',
                  style: const TextStyle(color: Colors.red),
                ),
              );
            }

            return const SizedBox.shrink();
          },
        ),
      ),
    );
  }
}
