import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'core/network/api_client.dart';
import 'features/auth/data/datasources/auth_remote_data_source.dart';
import 'features/auth/data/repositories/auth_repository_impl.dart';
import 'features/auth/domain/repositories/auth_repository.dart';
import 'features/auth/presentation/bloc/auth_bloc.dart';

final sl = GetIt.instance;

Future<void> init() async {
  // External
  sl.registerSingleton(const FlutterSecureStorage());
  sl.registerSingleton(Dio());

  // Core
  sl.registerSingleton(ApiClient(dio: sl(), secureStorage: sl()));

  // Features - Auth
  // sl.registerSingleton<AuthRemoteDataSource>(
  //     AuthRemoteDataSourceImpl(client: sl()));
  // sl.registerSingleton<AuthRepository>(AuthRepositoryImpl(
  //   remoteDataSource: sl(),
  //   secureStorage: sl(),
  // ));
  //
  // // Bloc
  // sl.registerLazySingleton(() => AuthBloc(authRepository: sl()));

  // Features - Recipes (To be implemented)
}
