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
        body: BlocBuilder<RecipeDetailBloc, RecipeDetailState>(
          builder: (context, state) {
            return switch (state) {
              RecipeDetailLoaded(:final recipe) =>
                _buildRecipeDetail(context, recipe),
              RecipeDetailError() => Scaffold(
                  appBar: AppBar(),
                  body: Center(
                      child: Text(
                          "Something Went Wrong, Please try again later ")),
                ),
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
    return CustomScrollView(
      slivers: [
        SliverAppBar(
          leading: Padding(
            padding: const EdgeInsets.all(8),
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.onSurface,
                shape: BoxShape.circle,
              ),
              child: IconButton(
                icon: const Icon(Icons.arrow_back, color: Colors.white),
                onPressed: () => Navigator.of(context).maybePop(),
              ),
            ),
          ),
          expandedHeight: 250.0,
          floating: false,
          pinned: true,
          flexibleSpace: FlexibleSpaceBar(
            title: Text(
              recipe['name'],
              style: TextStyle(color: Theme.of(context).colorScheme.surface),
            ),
            background: Stack(
              fit: StackFit.expand,
              children: [
                Image.network(
                  errorBuilder: (_, __, ___) => Container(
                    width: double.infinity,
                    height: double.infinity,
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Center(child: Icon(Icons.error)),
                  ),
                  recipe['image'],
                  fit: BoxFit.cover,
                ),
                Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.transparent,
                        Colors.black.withValues(alpha: 0.7),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SizedBox(height: 16),
                // Card 1: Metadata
                Card(
                  margin: EdgeInsets.zero,
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Table(
                      columnWidths: const {
                        0: FixedColumnWidth(100),
                        1: FlexColumnWidth(),
                      },
                      children: [
                        TableRow(children: [
                          const Text('Cuisine:'),
                          Text(recipe['cuisine']),
                        ]),
                        const TableRow(children: [
                          SizedBox(height: 8),
                          SizedBox(height: 8)
                        ]),
                        TableRow(children: [
                          const Text('Difficulty:'),
                          Text(recipe['difficulty']),
                        ]),
                        const TableRow(children: [
                          SizedBox(height: 8),
                          SizedBox(height: 8)
                        ]),
                        TableRow(children: [
                          const Text('Prep Time:'),
                          Text('${recipe['prepTimeMinutes']} mins'),
                        ]),
                        const TableRow(children: [
                          SizedBox(height: 8),
                          SizedBox(height: 8)
                        ]),
                        TableRow(children: [
                          const Text('Cook Time:'),
                          Text('${recipe['cookTimeMinutes']} mins'),
                        ]),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 4),
                // Card 2: Ingredients
                Card(
                  margin: EdgeInsets.zero,
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Ingredients',
                            style: Theme.of(context).textTheme.titleLarge),
                        const SizedBox(height: 8),
                        ...List<String>.from(recipe['ingredients'])
                            .map((i) => Text('• $i')),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 4),
                // Card 3: Instructions
                Card(
                  margin: EdgeInsets.zero,
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Instructions',
                            style: Theme.of(context).textTheme.titleLarge),
                        const SizedBox(height: 8),
                        ...List<String>.from(recipe['instructions'])
                            .asMap()
                            .entries
                            .map((entry) => Padding(
                                  padding: const EdgeInsets.only(bottom: 8.0),
                                  child:
                                      Text('${entry.key + 1}. ${entry.value}'),
                                )),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
