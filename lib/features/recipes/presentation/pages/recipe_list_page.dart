import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:recipe_app/injection_container.dart';
import '../bloc/recipe_bloc.dart';
import '../bloc/recipe_event.dart';
import '../bloc/recipe_state.dart';

class RecipeListPage extends StatefulWidget {
  const RecipeListPage({super.key});

  @override
  State<RecipeListPage> createState() => _RecipeListPageState();
}

class _RecipeListPageState extends State<RecipeListPage> {
  @override
  void initState() {
    super.initState();
    sl<RecipeBloc>().add(FetchRecipesEvent());
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: sl<RecipeBloc>(),
      child: Scaffold(
        appBar: AppBar(title: const Text('Recipes')),
        body: BlocBuilder<RecipeBloc, RecipeState>(
          builder: (context, state) {
            return switch (state) {
              RecipeError(:final message) => Center(child: Text(message)),
              RecipeLoaded(:final recipes) => _buildRecipeList(recipes),
              // Explicitly handle remaining states
              RecipeDetailLoaded() => Center(child: Text("RecipeDetailLoaded")),
              // RecipeDetailLoaded() => const SizedBox.shrink(),
              RecipeInitial() => const SizedBox.shrink(),
              RecipeLoading() => const SizedBox.shrink(),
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
