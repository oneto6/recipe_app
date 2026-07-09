import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../core/error/exceptions.dart';

abstract class RecipeLocalDataSource {
  Future<void> cacheRecipes(Map<String, dynamic> recipes);
  Future<Map<String, dynamic>> getLastRecipes();
  Future<void> cacheRecipeDetail(int id, Map<String, dynamic> recipe);
  Future<Map<String, dynamic>> getRecipeDetail(int id);
}

class RecipeLocalDataSourceImpl implements RecipeLocalDataSource {
  final SharedPreferences sharedPreferences;

  RecipeLocalDataSourceImpl({required this.sharedPreferences});

  @override
  Future<void> cacheRecipes(Map<String, dynamic> recipes) {
    return sharedPreferences.setString(
      'CACHED_RECIPES',
      json.encode(recipes),
    );
  }

  @override
  Future<Map<String, dynamic>> getLastRecipes() {
    final jsonString = sharedPreferences.getString('CACHED_RECIPES');
    if (jsonString != null) {
      return Future.value(json.decode(jsonString));
    } else {
      throw CacheException();
    }
  }

  @override
  Future<void> cacheRecipeDetail(int id, Map<String, dynamic> recipe) {
    return sharedPreferences.setString(
      'RECIPE_DETAIL_$id',
      json.encode(recipe),
    );
  }

  @override
  Future<Map<String, dynamic>> getRecipeDetail(int id) {
    final jsonString = sharedPreferences.getString('RECIPE_DETAIL_$id');
    if (jsonString != null) {
      return Future.value(json.decode(jsonString));
    } else {
      throw CacheException();
    }
  }
}
