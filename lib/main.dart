import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:recipe_app/core/network/api_client.dart';
import 'package:recipe_app/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:recipe_app/features/auth/data/repositories/auth_repository_impl.dart';
import 'injection_container.dart' as di;
import 'features/auth/presentation/bloc/auth_bloc.dart';
import 'features/auth/presentation/bloc/auth_event.dart';
import 'core/router/app_router.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();

  await di.init();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: createBloc,
      child: MaterialApp.router(
        title: 'Recipe App',
        theme: ThemeData(
          primarySwatch: Colors.blue,
          useMaterial3: true,
        ),
        routerConfig: goRouter,
      ),
    );
  }

  StateStreamableSource<Object?> createBloc(BuildContext context) {
    goRouterInit(context);
    final bloc = AuthBloc(
        AuthRepositoryImpl(
          client: di.sl<ApiClient>(),
          remoteDataSource:
              AuthRemoteDataSourceImpl(client: di.sl<ApiClient>()),
          secureStorage: di.sl<FlutterSecureStorage>(),
        ),
        authRepository: di.sl<AuthRepositoryImpl>());
    bloc.add(CheckAuthStatusEvent());
    return bloc;
  }
}
