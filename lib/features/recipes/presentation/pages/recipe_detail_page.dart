import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:recipe_app/injection_container.dart';
import '../bloc/recipe_bloc.dart';
import '../bloc/recipe_event.dart';
import '../bloc/recipe_state.dart';

class RecipeDetailPage extends StatelessWidget {
  final String id;
  const RecipeDetailPage({super.key, required this.id});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<RecipeBloc>()..add(FetchRecipeDetailEvent(int.parse(id))),
      child: Scaffold(
        appBar: AppBar(title: const Text('Recipe Details')),
        body: BlocBuilder<RecipeBloc, RecipeState>(
          builder: (context, state) {
            if (state is RecipeLoading) {
              return const Center(child: CircularProgressIndicator());
            } else if (state is RecipeDetailLoaded) {
              final recipe = state.recipe;
              return SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Image.network(recipe['image']),
                    const SizedBox(height: 16),
                    Text(recipe['name'], style: Theme.of(context).textTheme.headlineMedium),
                    const SizedBox(height: 8),
                    Text('Cuisine: ${recipe['cuisine']}'),
                    const SizedBox(height: 8),
                    Text('Difficulty: ${recipe['difficulty']}'),
                    const SizedBox(height: 16),
                    Text('Ingredients:', style: Theme.of(context).textTheme.titleLarge),
                    ...List<String>.from(recipe['ingredients']).map((i) => Text('• $i')),
                  ],
                ),
              );
            } else if (state is RecipeError) {
              return Center(child: Text(state.message));
            }
            return const SizedBox.shrink();
          },
        ),
      ),
    );
  }
}
