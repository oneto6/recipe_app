import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';

abstract class RecipeRepository {
  Future<Either<Failure, Map<String, dynamic>>> getRecipes({
    String? query,
    String? sortBy,
    String? order,
    String? tag,
    String? meal,
  });
  Future<Either<Failure, Map<String, dynamic>>> getRecipe(int id);
}
