import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/error/exceptions.dart';
import '../../domain/repositories/recipe_repository.dart';
import '../datasources/recipe_remote_data_source.dart';
import '../datasources/recipe_local_data_source.dart';

class RecipeRepositoryImpl implements RecipeRepository {
  final RecipeRemoteDataSource remoteDataSource;
  final RecipeLocalDataSource localDataSource;

  RecipeRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
  });

  @override
  Future<Either<Failure, Map<String, dynamic>>> getRecipes({
    String? query,
    String? sortBy,
    String? order,
    String? tag,
    String? meal,
  }) async {
    // Only use cache if no filters are applied
    final bool isFiltering = query != null || sortBy != null || order != null || tag != null || meal != null;

    if (!isFiltering) {
      try {
        final localRecipes = await localDataSource.getLastRecipes();
        return Right(localRecipes);
      } on CacheException {
        // Fall through to network fetch
      }
    }

    try {
      final remoteRecipes = await remoteDataSource.getRecipes(
        query: query,
        sortBy: sortBy,
        order: order,
        tag: tag,
        meal: meal,
      );
      
      if (!isFiltering) {
        await localDataSource.cacheRecipes(remoteRecipes);
      }
      
      return Right(remoteRecipes);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.toString()));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Map<String, dynamic>>> getRecipe(int id) async {
    try {
      final result = await remoteDataSource.getRecipe(id);
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.toString()));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}
