import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:recipe_app/injection_container.dart';
import '../bloc/recipe_detail_bloc.dart';
import '../bloc/recipe_detail_event.dart';
import '../bloc/recipe_detail_state.dart';

class RecipeDetailPage extends StatelessWidget {
  final String id;
  const RecipeDetailPage({super.key, required this.id});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) =>
          sl<RecipeDetailBloc>()..add(FetchRecipeDetailEvent(int.parse(id))),
      child: Scaffold(
        appBar: AppBar(title: const Text('Recipe Details')),
        body: BlocBuilder<RecipeDetailBloc, RecipeDetailState>(
          builder: (context, state) {
            return switch (state) {
              RecipeDetailLoaded(:final recipe) =>
                _buildRecipeDetail(context, recipe),
              RecipeDetailError(:final message) => Center(child: Text(message)),
              RecipeDetailInitial() => const SizedBox.shrink(),
              RecipeDetailLoading() =>
                const Center(child: CircularProgressIndicator()),
            };
          },
        ),
      ),
    );
  }

  Widget _buildRecipeDetail(BuildContext context, Map<String, dynamic> recipe) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.network(recipe['image']),
          const SizedBox(height: 16),
          Text(recipe['name'],
              style: Theme.of(context).textTheme.headlineMedium),
          const SizedBox(height: 8),
          Text('Cuisine: ${recipe['cuisine']}'),
          const SizedBox(height: 8),
          Text('Difficulty: ${recipe['difficulty']}'),
          const SizedBox(height: 8),
          Text('Prep Time: ${recipe['prepTimeMinutes']} mins'),
          const SizedBox(height: 8),
          Text('Cook Time: ${recipe['cookTimeMinutes']} mins'),
          const SizedBox(height: 16),
          Text('Ingredients:', style: Theme.of(context).textTheme.titleLarge),
          ...List<String>.from(recipe['ingredients']).map((i) => Text('• $i')),
          const SizedBox(height: 16),
          Text('Instructions:', style: Theme.of(context).textTheme.titleLarge),
          ...List<String>.from(recipe['instructions'])
              .asMap()
              .entries
              .map((entry) => Padding(
                    padding: const EdgeInsets.only(bottom: 8.0),
                    child: Text('${entry.key + 1}. ${entry.value}'),
                  )),
        ],
      ),
    );
  }
}
