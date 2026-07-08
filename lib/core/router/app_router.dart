import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:recipe_app/injection_container.dart';
import '../../features/auth/presentation/bloc/auth_bloc.dart';
import '../../features/auth/presentation/bloc/auth_state.dart';
import '../../features/auth/presentation/pages/login_page.dart';
import '../../features/recipes/presentation/pages/recipe_list_page.dart';
import '../../features/recipes/presentation/pages/recipe_detail_page.dart';

final goRouter = GoRouter(
  initialLocation: '/',
  // AuthBloc is a ChangeNotifier, so we can pass it directly
  refreshListenable: sl<AuthBloc>(),
  redirect: (context, state) {
    final authState = context.read<AuthBloc>().state;
    final isLoggingIn = state.matchedLocation == '/login';

    // 1. If we are not authenticated, we must be on the login page.
    // We exclude AuthInitial/AuthLoading to allow the app to check status without redirecting.
    if (authState is AuthUnauthenticated && !isLoggingIn) {
      return '/login';
    }

    // 2. If we are authenticated, we should not be on the login page.
    if (authState is AuthAuthenticated && isLoggingIn) {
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
