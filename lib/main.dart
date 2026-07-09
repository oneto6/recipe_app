import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:recipe_app/features/auth/presentation/bloc/auth_state.dart';
import 'injection_container.dart' as di;
import 'injection_container.dart';
import 'features/auth/presentation/bloc/auth_bloc.dart';
import 'features/auth/presentation/bloc/auth_event.dart';
import 'core/router/app_router.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();

  await di.init();

  // Initialize the router here, before runApp
  initRouter(sl<AuthBloc>());

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder(
        bloc: sl<AuthBloc>()..add(CheckAuthStatusEvent()),
        builder: (context, s) {
          return BlocConsumer<AuthBloc, AuthState>(
            builder: (context, state) {
              return MaterialApp.router(
                title: 'Recipe App',
                theme: ThemeData(
                  primarySwatch: Colors.blue,
                  useMaterial3: true,
                ),
                routerConfig: goRouter,
              );
            },
            listener: (BuildContext context, AuthState state) {},
          );
        });
  }
}
