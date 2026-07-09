import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'core/network/api_client.dart';
import 'features/auth/data/datasources/auth_remote_data_source.dart';
import 'features/auth/data/repositories/auth_repository_impl.dart';
import 'features/auth/domain/repositories/auth_repository.dart';
import 'features/auth/presentation/bloc/auth_bloc.dart';
import 'features/recipes/data/datasources/recipe_remote_data_source.dart';
import 'features/recipes/data/datasources/recipe_local_data_source.dart';
import 'features/recipes/data/repositories/recipe_repository_impl.dart';
import 'features/recipes/domain/repositories/recipe_repository.dart';
import 'features/recipes/presentation/bloc/recipe_list_bloc.dart';
import 'features/recipes/presentation/bloc/recipe_detail_bloc.dart';

final sl = GetIt.instance;

Future<void> init() async {
  // External
  final sharedPreferences = await SharedPreferences.getInstance();
  sl.registerSingleton(sharedPreferences);
  sl.registerSingleton(const FlutterSecureStorage());
  sl.registerSingleton(Dio());

  // Core
  sl.registerSingleton(ApiClient(dio: sl(), secureStorage: sl()));

  // Features - Auth
  sl.registerSingleton<AuthRemoteDataSource>(
      AuthRemoteDataSourceImpl(client: sl()));

  sl.registerSingleton<AuthRepository>(AuthRepositoryImpl(
    remoteDataSource: sl(),
    secureStorage: sl(),
    client: sl(),
  ));

  // Bloc
  sl.registerLazySingleton(() => AuthBloc(authRepository: sl()));

  // Features - Recipes
  sl.registerSingleton<RecipeRemoteDataSource>(
      RecipeRemoteDataSourceImpl(client: sl()));
  
  sl.registerSingleton<RecipeLocalDataSource>(
      RecipeLocalDataSourceImpl(sharedPreferences: sl()));

  sl.registerSingleton<RecipeRepository>(
      RecipeRepositoryImpl(remoteDataSource: sl(), localDataSource: sl()));

  // Register separate Blocs
  sl.registerFactory(() => RecipeListBloc(repository: sl()));
  sl.registerFactory(() => RecipeDetailBloc(repository: sl()));
}
