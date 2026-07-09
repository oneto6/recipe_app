import 'package:dartz/dartz.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:recipe_app/core/network/api_client.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failures.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_remote_data_source.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;
  final FlutterSecureStorage secureStorage;

  AuthRepositoryImpl({
    required this.remoteDataSource,
    required this.secureStorage,
    required ApiClient client,
  });

  @override
  Future<Either<Failure, Map<String, dynamic>>> login(
      String username, String password) async {
    try {
      final result = await remoteDataSource.login(username, password);
      await secureStorage.write(
          key: 'accessToken', value: result['accessToken']);
      await secureStorage.write(
          key: 'refreshToken', value: result['refreshToken']);
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    }
  }

  @override
  Future<Either<Failure, void>> logout() async {
    try {
      await secureStorage.deleteAll();
      return const Right(null);
    } catch (e) {
      return Left(CacheFailure('Failed to logout'));
    }
  }

  @override
  Future<Either<Failure, bool>> isLoggedIn() async {
    try {
      final token = await secureStorage.read(key: 'accessToken');
      return Right(token != null);
    } catch (e) {
      return Left(CacheFailure('Failed to check login status'));
    }
  }
}
