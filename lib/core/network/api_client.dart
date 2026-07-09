import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class ApiClient {
  final Dio dio;
  final FlutterSecureStorage secureStorage;

  ApiClient({required this.dio, required this.secureStorage}) {
    dio.options.baseUrl = 'https://dummyjson.com';

    dio.interceptors.add(LogInterceptor(
      request: true,
      requestHeader: true,
      requestBody: true,
      responseHeader: true,
      responseBody: true,
      error: true,
    ));

    dio.interceptors.add(InterceptorsWrapper(
      onRequest: (options, handler) async {
        final token = await secureStorage.read(key: 'accessToken');
        if (token != null) {
          options.headers['Authorization'] = 'Bearer $token';
        }
        return handler.next(options);
      },
      onError: (DioException e, handler) async {
        if (e.response?.statusCode == 401) {
          // Attempt token refresh
          final refreshToken = await secureStorage.read(key: 'refreshToken');
          if (refreshToken != null) {
            try {
              final response = await dio
                  .post('/auth/refresh', data: {'refreshToken': refreshToken});
              final newAccessToken = response.data['accessToken'];
              await secureStorage.write(
                  key: 'accessToken', value: newAccessToken);

              // Retry original request
              final opts = e.requestOptions;
              opts.headers['Authorization'] = 'Bearer $newAccessToken';
              final retryResponse = await dio.fetch(opts);
              return handler.resolve(retryResponse);
            } catch (refreshError) {
              await secureStorage.deleteAll();
              return handler.next(e);
            }
          }
        }
        return handler.next(e);
      },
    ));
  }

  Future<Map<String, dynamic>> login(String username, String password) async {
    final response = await dio.post('/auth/login', data: {
      'username': username,
      'password': password,
      'expiresInMins': 30,
    });
    return response.data;
  }

  Future<Map<String, dynamic>> refreshToken(String refreshToken) async {
    final response = await dio.post('/auth/refresh', data: {
      'refreshToken': refreshToken,
    });
    return response.data;
  }

  // Recipes API
  Future<Map<String, dynamic>> getRecipes({int limit = 30, int skip = 0, String? sortBy, String? order}) async {
    final response = await dio.get('/recipes', queryParameters: {
      'limit': limit,
      'skip': skip,
      if (sortBy != null) 'sortBy': sortBy,
      if (order != null) 'order': order,
    });
    return response.data;
  }

  Future<Map<String, dynamic>> getRecipe(int id) async {
    final response = await dio.get('/recipes/$id');
    return response.data;
  }

  Future<Map<String, dynamic>> searchRecipes(String query) async {
    final response = await dio.get('/recipes/search', queryParameters: {'q': query});
    return response.data;
  }

  Future<List<dynamic>> getRecipeTags() async {
    final response = await dio.get('/recipes/tags');
    return response.data;
  }

  Future<Map<String, dynamic>> getRecipesByTag(String tag) async {
    final response = await dio.get('/recipes/tag/$tag');
    return response.data;
  }

  Future<Map<String, dynamic>> getRecipesByMeal(String meal) async {
    final response = await dio.get('/recipes/meal-type/$meal');
    return response.data;
  }

  Future<Map<String, dynamic>> addRecipe(Map<String, dynamic> data) async {
    final response = await dio.post('/recipes/add', data: data);
    return response.data;
  }

  Future<Map<String, dynamic>> updateRecipe(int id, Map<String, dynamic> data) async {
    final response = await dio.put('/recipes/$id', data: data);
    return response.data;
  }

  Future<Map<String, dynamic>> deleteRecipe(int id) async {
    final response = await dio.delete('/recipes/$id');
    return response.data;
  }
}
