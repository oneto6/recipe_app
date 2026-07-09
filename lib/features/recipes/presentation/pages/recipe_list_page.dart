import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:recipe_app/injection_container.dart';
import '../bloc/recipe_bloc.dart';
import '../bloc/recipe_event.dart';
import '../bloc/recipe_state.dart';

class RecipeListPage extends StatelessWidget {
  const RecipeListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<RecipeBloc>()..add(FetchRecipesEvent()),
      child: Scaffold(
        appBar: AppBar(title: const Text('Recipes')),
        body: BlocBuilder<RecipeBloc, RecipeState>(
          builder: (context, state) {
            return switch (state) {
              RecipeLoading() =>
                const Center(child: CircularProgressIndicator()),
              RecipeError(message: final message) =>
                Center(child: Text(message)),
              RecipeLoaded(recipes: final recipes) => recipes.isEmpty
                  ? const Center(child: Text('No recipes found'))
                  : ListView.builder(
                      itemCount: recipes.length,
                      itemBuilder: (context, index) {
                        final recipe = recipes[index];
                        return ListTile(
                          title: Text(recipe['name']),
                          subtitle: Text(recipe['cuisine']),
                          onTap: () => context.go('/recipes/${recipe['id']}'),
                        );
                      },
                    ),
              // Explicitly handle remaining states
              RecipeInitial() => const SizedBox.shrink(),
              RecipeDetailLoaded() => const SizedBox.shrink(),
            };
          },
        ),
      ),
    );
  }
}
