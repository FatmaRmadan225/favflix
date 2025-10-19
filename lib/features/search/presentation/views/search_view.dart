import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:learn_football/features/search/presentation/manager/cubit/search_cubit.dart';
import 'package:learn_football/features/search/presentation/views/widgets/search_field.dart';
import 'package:learn_football/features/search/presentation/views/widgets/search_film_list.dart';

class SearchView extends StatelessWidget {
  const SearchView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = TextEditingController();

    return Scaffold(
    //  backgroundColor: Colors.black,
      appBar: AppBar(
        title: const Text('Search Movies'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            SearchField(controller, context),
            const SizedBox(height: 16),
            Expanded(
              child: BlocBuilder<SearchCubit, SearchState>(
                builder: (context, state) {
                  if (state is SearchLoading) {
                    return const Center(child: CircularProgressIndicator());
                  } else if (state is SearchSuccess) {
                    return ListView.builder(
                      itemCount: state.movies.length,
                      itemBuilder: (context, index) {
                        final movie = state.movies[index];
                        return film_search_list(movie: movie);
                      },
                    );
                  } else {
                    return const Center(
                      child: Text(
                        'Search for a movie...',
                        style: TextStyle(color: Colors.white70),
                      ),
                    );
                  }
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
 

