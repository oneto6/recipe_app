import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class RecipeListPage extends StatelessWidget {
  const RecipeListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Recipes')),
      body: Center(
        child: ElevatedButton(
          onPressed: () => context.go('/recipes/1'),
          child: const Text('Go to Recipe 1'),
        ),
      ),
    );
  }
}
