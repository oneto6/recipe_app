import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../core/error/exceptions.dart';

abstract class RecipeLocalDataSource {
  Future<void> cacheRecipes(Map<String, dynamic> recipes);
  Future<Map<String, dynamic>> getLastRecipes();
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
}
