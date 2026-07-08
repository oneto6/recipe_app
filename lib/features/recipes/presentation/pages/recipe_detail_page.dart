import 'package:flutter/material.dart';

class RecipeDetailPage extends StatelessWidget {
  final String id;
  const RecipeDetailPage({super.key, required this.id});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Recipe $id')),
      body: Center(child: Text('Details for recipe $id')),
    );
  }
}
