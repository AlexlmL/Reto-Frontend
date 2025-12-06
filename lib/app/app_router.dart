import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../features/home/presentation/home_screen.dart';
import '../features/items/presentation/items_list_screen.dart';
import '../features/items/presentation/item_form_screen.dart';
import '../features/items/presentation/item_detail_screen.dart';

final router = GoRouter(
  debugLogDiagnostics: true, // Logs
  routes: [
    GoRoute(
      path: '/',
      builder: (_, __) => const HomeScreen(),
    ),

    GoRoute(
      path: '/items',
      builder: (_, __) => const ItemsListScreen(),
    ),

    GoRoute(
      path: '/items/new',
      builder: (_, __) => const ItemFormScreen(),
    ),

    GoRoute(
      path: '/items/:id',
      builder: (_, state) {
        final id = int.parse(state.pathParameters['id']!);
        return ItemDetailScreen(id: id);
      },
    ),

    // Deep link
    GoRoute(
      path: '/open',
      redirect: (_, state) {
        final id = state.uri.queryParameters['id'];
        if (id == null) return '/';
        return '/items/$id';
      },
    ),
  ],
);