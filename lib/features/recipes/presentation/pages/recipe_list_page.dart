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
            if (state is RecipeLoading) {
      create: (_) => sl<RecipeBloc>()..add(FetchRecipesEvent()) ,
      child: Scaffold(
        appBar: AppBar(title: const Text('Recipes')),
        body: BlocBuilder<RecipeBloc, RecipeState>(
          builder: (context, state) {
            if (state is RecipeLoading) {
              return const Center(child: CircularProgressIndicator());
            } else if (state is RecipeLoaded) {
              return ListView.builder(
                itemCount: state.recipes.length,
                itemBuilder: (context, index) {
                  final recipe = state.recipes[index];
                  return ListTile(
                    title: Text(recipe['name']),
                    subtitle: Text(recipe['cuisine']),
                    onTap: () => context.go('/recipes/${recipe['id']}'),
                  );
                },
              );
            } else if (state is RecipeError) {
              return Center(child: Text(state.message));
            }
            return const SizedBox.shrink();
          },
         ),
       );
     );
   }
 }))
   }}
