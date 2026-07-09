import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:recipe_app/injection_container.dart';
import '../bloc/recipe_list_bloc.dart';
import '../bloc/recipe_list_event.dart';
import '../bloc/recipe_list_state.dart';

class RecipeListPage extends StatelessWidget {
  const RecipeListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<RecipeListBloc>()..add(FetchRecipesEvent()),
      child: Scaffold(
        appBar: AppBar(title: const Text('Recipes')),
        body: BlocBuilder<RecipeListBloc, RecipeListState>(
          builder: (context, state) {
            return switch (state) {
              RecipeListLoading() =>
                const Center(child: CircularProgressIndicator()),
              RecipeListError(:final message) => Center(child: Text(message)),
              RecipeListLoaded(:final recipes) => _buildRecipeList(recipes),
              RecipeListInitial() => const SizedBox.shrink(),
            };
          },
        ),
      ),
    );
  }

  Widget _buildRecipeList(List<dynamic> recipes) {
    if (recipes.isEmpty) {
      return const Center(child: Text('No recipes found'));
    }
    return ListView.builder(
      itemCount: recipes.length,
      itemBuilder: (context, index) {
        final recipe = recipes[index];
        return ListTile(
          title: Text(recipe['name']),
          subtitle: Text(recipe['cuisine']),
          onTap: () => context.push('/recipes/${recipe['id']}'),
        );
      },
    );
  }
}
