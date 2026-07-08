import 'package:go_router/go_router.dart';
import 'package:recipe_app/injection_container.dart';
import 'go_router_refresh_stream.dart';
import '../../features/auth/presentation/bloc/auth_bloc.dart';
import '../../features/auth/presentation/bloc/auth_state.dart';
import '../../features/auth/presentation/pages/login_page.dart';
import '../../features/auth/presentation/pages/loading_page.dart';
import '../../features/recipes/presentation/pages/recipe_list_page.dart';
import '../../features/recipes/presentation/pages/recipe_detail_page.dart';

GoRouter? _goRouter;

GoRouter get goRouter {
  _goRouter ??= GoRouter(
    initialLocation: '/',
    // Use the stream to trigger refreshes
    refreshListenable: GoRouterRefreshStream(sl<AuthBloc>().stream),
    redirect: (context, state) {
      final authState = sl<AuthBloc>().state;
      final isLoggingIn = state.matchedLocation == '/login';
      final isLoading = state.matchedLocation == '/loading';
      print('Auth State: $authState');

      // If we are still loading or initializing, redirect to loading page
      if (authState is AuthInitial || authState is AuthLoading) {
        return '/loading';
      }

      // 1. If not authenticated, redirect to login (unless already there)
      if (authState is AuthUnauthenticated && !isLoggingIn) {
        return '/login';
      }

      // 2. If authenticated, redirect to recipes (if on login page or loading page)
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
  return _goRouter!;
}
