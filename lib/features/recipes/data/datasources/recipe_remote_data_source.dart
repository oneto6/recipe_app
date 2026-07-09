import 'package:recipe_app/core/network/api_client.dart';

abstract class RecipeRemoteDataSource {
  Future<Map<String, dynamic>> getRecipes({
    String? query,
    String? sortBy,
    String? order,
    String? tag,
    String? meal,
  });
  Future<Map<String, dynamic>> getRecipe(int id);
}

class RecipeRemoteDataSourceImpl implements RecipeRemoteDataSource {
  final ApiClient client;

  RecipeRemoteDataSourceImpl({required this.client});

  @override
  Future<Map<String, dynamic>> getRecipes({
    String? query,
    String? sortBy,
    String? order,
    String? tag,
    String? meal,
  }) async {
    if (query != null && query.isNotEmpty) {
      return await client.searchRecipes(query);
    } else if (tag != null && tag.isNotEmpty) {
      return await client.getRecipesByTag(tag);
    } else if (meal != null && meal.isNotEmpty) {
      return await client.getRecipesByMeal(meal);
    } else {
      return await client.getRecipes(sortBy: sortBy, order: order);
    }
  }

  @override
  Future<Map<String, dynamic>> getRecipe(int id) async {
    return await client.getRecipe(id);
  }
}
