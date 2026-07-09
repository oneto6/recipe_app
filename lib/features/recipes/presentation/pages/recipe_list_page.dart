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
              RecipeListError(:final message) => Center(child: Text(message)),
              RecipeListLoaded(:final recipes) => RefreshIndicator(
                  onRefresh: () async {
                    context.read<RecipeListBloc>().add(FetchRecipesEvent());
                  },
                  child: _buildRecipeList(recipes),
                ),
              RecipeListInitial() =>
                const Center(child: CircularProgressIndicator()),
              RecipeListLoading() =>
                const Center(child: CircularProgressIndicator()),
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
      physics: const AlwaysScrollableScrollPhysics(),
      itemCount: recipes.length,
      itemBuilder: (context, index) {
        final recipe = recipes[index];
        return ListTile(
          trailing: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('⭐ ${recipe['rating']}'),
              const SizedBox(width: 8),
              Image.network(
                recipe['image'],
                width: 50,
                height: 50,
                fit: BoxFit.cover,
              ),
            ],
          ),
          title: Text(
            recipe['name'],
            style: const TextStyle(
              fontSize: 16,
            ),
          ),
          subtitle: Text('${recipe['cuisine']} • ⭐ ${recipe['rating']}'),
          onTap: () => context.push('/recipes/${recipe['id']}'),
        );
      },
    );
  }
}
