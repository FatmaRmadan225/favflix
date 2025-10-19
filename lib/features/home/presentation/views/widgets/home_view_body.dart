import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:learn_football/core/utils/genres_ids.dart';
import 'package:learn_football/features/film_details/presentation/views/film_details_view.dart';
import 'package:learn_football/features/home/data/services/trending_services.dart';
import 'package:learn_football/features/home/presentation/views/widgets/genres_section.dart';
import 'package:learn_football/features/home/presentation/manager/trending_cubit/trending_cubit.dart';
import 'package:learn_football/features/home/presentation/views/widgets/trending_section.dart';

class HomeViewBody extends StatelessWidget {
  const HomeViewBody({super.key});

  @override
  Widget build(BuildContext context) {


    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => TrendingCubit(TrendingService())..getTrending(),
        ),
      ],
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: ListView(
          children: [
            BlocBuilder<TrendingCubit, TrendingState>(
              builder: (context, state) {
                if (state is TrendingLoading) {
                  return const SizedBox(
                    height: 250,
                    child: Center(child: CircularProgressIndicator()),
                  );
                } else if (state is TrendingSuccess) {
                  final topMovie = state.movieResponse.results.first;
                  return GestureDetector(
                    onTap: () {
                        Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            FilmDetailsView(movieId: topMovie.id),
                      ),
                    );

                    },
                    child: Stack(
                      alignment: Alignment.bottomLeft,
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(16),
                          child: Image.network(
                            'https://image.tmdb.org/t/p/w500${topMovie.backdropPath}',
                            height: 250,
                            width: double.infinity,
                            fit: BoxFit.cover,
                          ),
                        ),
                        Container(
                          height: 250,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(16),
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                Colors.black.withOpacity(0),
                                Colors.black.withOpacity(0.7),
                              ],
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(12.0),
                          child: Text(
                            topMovie.title ,
                            style: const TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                } else if (state is TrendingFailure) {
                  return Text('Error: ${state.error}');
                } else {
                  return const SizedBox();
                }
              },
            ),
        
            Padding(
              padding: const EdgeInsets.only(top: 16),
              child: const TrendingSection(),

            ),

            ...genres.map((genre) => GenreSection(
                  genreId: genre['id'],
                  genreName: genre['name'],
                )),
          ],
        ),
      ),
    );
  }
}
