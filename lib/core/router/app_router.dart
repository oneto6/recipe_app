import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../features/auth/presentation/bloc/auth_bloc.dart';
import '../../features/auth/presentation/bloc/auth_state.dart';
import '../../features/auth/presentation/pages/login_page.dart';
import '../../features/auth/presentation/pages/loading_page.dart';
import '../../features/recipes/presentation/pages/recipe_list_page.dart';
import '../../features/recipes/presentation/pages/recipe_detail_page.dart';

late GoRouter goRouter;

void initRouter(AuthBloc authBloc) {
  goRouter = GoRouter(
    initialLocation: '/',
    // AuthBloc is a ChangeNotifier, so we pass it directly as the listener
    refreshListenable: authBloc,
    redirect: (context, state) {
      final authState = authBloc.state;
      final isLoggingIn = state.matchedLocation == '/login';
      final isLoading = state.matchedLocation == '/loading';

      if (authState is AuthInitial || authState is AuthLoading) {
        return '/loading';
      }

      if (authState is AuthUnauthenticated && !isLoggingIn) {
        return '/login';
      }

      if (authState is AuthAuthenticated && (isLoggingIn || isLoading)) {
        return '/recipes';
      }

      return null;
    },
    routes: [
      GoRoute(
        path: '/',
        redirect: (_, __) => '/recipes',
      ),
      GoRoute(
        path: '/loading',
        builder: (context, state) => const LoadingPage(),
      ),
      GoRoute(
        path: '/login',
        builder: (context, state) => const LoginPage(),
      ),
      GoRoute(
        path: '/recipes',
        builder: (context, state) => const RecipeListPage(),
        routes: [
          GoRoute(
            path: ':id',
            builder: (context, state) {
              final id = state.pathParameters['id']!;
              return RecipeDetailPage(id: id);
            },
          ),
        ],
      ),
    ],
  );
}
