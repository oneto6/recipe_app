import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:recipe_app/injection_container.dart';
import '../bloc/recipe_bloc.dart';
import '../bloc/recipe_event.dart';
import '../bloc/recipe_state.dart';

class RecipeDetailPage extends StatefulWidget {
  final String id;
  const RecipeDetailPage({super.key, required this.id});

  @override
  State<RecipeDetailPage> createState() => _RecipeDetailPageState();
}

class _RecipeDetailPageState extends State<RecipeDetailPage> {
  @override
  void initState() {
    super.initState();
    sl<RecipeBloc>().add(FetchRecipeDetailEvent(int.parse(widget.id)));
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: sl<RecipeBloc>(),
      child: Scaffold(
        appBar: AppBar(title: const Text('Recipe Details')),
        body: BlocBuilder<RecipeBloc, RecipeState>(
          builder: (context, state) {
            return switch (state) {
              RecipeLoading() =>
                const Center(child: CircularProgressIndicator()),
              RecipeDetailLoaded(:final recipe) =>
                _buildRecipeDetail(context, recipe),
              RecipeError(:final message) => Center(child: Text(message)),
              RecipeInitial() => const SizedBox.shrink(),
              RecipeLoaded() => const SizedBox.shrink(),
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
          const SizedBox(height: 16),
          Text('Ingredients:', style: Theme.of(context).textTheme.titleLarge),
          ...List<String>.from(recipe['ingredients']).map((i) => Text('• $i')),
        ],
      ),
    );
  }
}
