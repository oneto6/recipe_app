import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';

abstract class RecipeRepository {
  Future<Either<Failure, Map<String, dynamic>>> getRecipes();
  Future<Either<Failure, Map<String, dynamic>>> getRecipe(int id);
}
