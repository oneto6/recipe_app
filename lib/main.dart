import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'injection_container.dart' as di;
import 'injection_container.dart';
import 'features/auth/presentation/bloc/auth_bloc.dart';
import 'features/auth/presentation/bloc/auth_event.dart';
import 'core/router/app_router.dart';
import 'features/auth/presentation/pages/login_page.dart'; // Import to access snackbarKey

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();

  await di.init();

  // Initialize the router with the AuthBloc instance
  initRouter(sl<AuthBloc>());

  // Trigger the initial auth check
  sl<AuthBloc>().add(CheckAuthStatusEvent());

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: sl<AuthBloc>(),
      child: MaterialApp.router(
        scaffoldMessengerKey: snackbarKey, // Add this
        title: 'Recipe App',
        theme: ThemeData(
          primarySwatch: Colors.blue,
          useMaterial3: true,
        ),
        routerConfig: goRouter,
      ),
    );
  }
}
