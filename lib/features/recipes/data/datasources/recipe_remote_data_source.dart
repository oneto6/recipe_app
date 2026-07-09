import 'package:recipe_app/core/network/api_client.dart';

abstract class RecipeRemoteDataSource {
  Future<Map<String, dynamic>> getRecipes();
  Future<Map<String, dynamic>> getRecipe(int id);
}

class RecipeRemoteDataSourceImpl implements RecipeRemoteDataSource {
  final ApiClient client;

  RecipeRemoteDataSourceImpl({required this.client});

  @override
  Future<Map<String, dynamic>> getRecipes() async {
    return await client.getRecipes();
  }

  @override
  Future<Map<String, dynamic>> getRecipe(int id) async {
    return await client.getRecipe(id);
  }
}
