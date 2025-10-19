 import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:learn_football/features/search/presentation/manager/cubit/search_cubit.dart';

TextField SearchField(TextEditingController controller, BuildContext context) {
    return TextField(
            controller: controller,
            onChanged: (query) {
              context.read<SearchCubit>().search(query);
            },
            decoration: InputDecoration(
              hintText: 'Enter movie name...',
              prefixIcon: const Icon(Icons.search),
              filled: true,
              fillColor: Colors.white10,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            style: const TextStyle(color: Colors.white),
          );
  }
