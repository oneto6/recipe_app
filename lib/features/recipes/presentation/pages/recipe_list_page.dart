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
      create: (_) => sl<RecipeListBloc>()..add(const FetchRecipesEvent()),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Recipes'),
          actions: [
            Builder(builder: (context) {
              return IconButton(
                icon: const Icon(Icons.search),
                onPressed: () => _showSearchDialog(context),
              );
            }),
            Builder(builder: (context) {
              return PopupMenuButton<String>(
                icon: const Icon(Icons.sort),
                onSelected: (value) {
                  final parts = value.split(':');
                  context.read<RecipeListBloc>().add(
                      FetchRecipesEvent(sortBy: parts[0], order: parts[1]));
                },
                itemBuilder: (context) => [
                  const PopupMenuItem(
                      value: 'name:asc', child: Text('Name (A-Z)')),
                  const PopupMenuItem(
                      value: 'name:desc', child: Text('Name (Z-A)')),
                  const PopupMenuItem(
                      value: 'rating:desc', child: Text('Rating (High-Low)')),
                  const PopupMenuItem(
                      value: 'rating:asc', child: Text('Rating (Low-High)')),
                ],
              );
            }),
          ],
        ),
        body: BlocBuilder<RecipeListBloc, RecipeListState>(
          builder: (context, state) {
            return switch (state) {
              RecipeListError() => Center(
                  child: Text("something went wrong, please try again later")),
              RecipeListLoaded(:final recipes) => RefreshIndicator(
                  onRefresh: () async {
                    context
                        .read<RecipeListBloc>()
                        .add(const FetchRecipesEvent());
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

  void _showSearchDialog(BuildContext context) {
    final controller = TextEditingController();
    // Capture the bloc instance from the current context
    final bloc = context.read<RecipeListBloc>();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Search Recipes'),
        content: TextField(
          controller: controller,
          decoration: const InputDecoration(hintText: 'Enter keyword'),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              bloc.add(FetchRecipesEvent(query: controller.text));
              Navigator.pop(context);
            },
            child: const Text('Search'),
          ),
        ],
      ),
    );
  }

  Widget _buildRecipeList(List<dynamic> recipes) {
    if (recipes.isEmpty) {
      return const Center(child: Text('No recipes found'));
    }
    return ListView.builder(
      key: const PageStorageKey('recipe_list'),
      physics: const AlwaysScrollableScrollPhysics(),
      itemCount: recipes.length,
      itemBuilder: (context, index) {
        final recipe = recipes[index];
        return Card(
          shadowColor: Colors.transparent,
          key: ValueKey(recipe['id']),
          margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          child: ListTile(
            trailing: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.2),
                    blurRadius: 4,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.network(
                  recipe['image'],
                  width: 50,
                  height: 50,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => Container(
                    width: 50,
                    height: 50,
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Center(child: Icon(Icons.error)),
                  ),
                ),
              ),
            ),
            title: Text(
              recipe['name'],
              style: const TextStyle(
                fontSize: 16,
              ),
            ),
            subtitle: Text('⭐ ${recipe['rating']} • ${recipe['cuisine']}'),
            onTap: () => context.push('/recipes/${recipe['id']}'),
          ),
        );
      },
    );
  }
}
