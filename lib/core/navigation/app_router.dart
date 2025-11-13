import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:taptaptest/features/product/presentation/pages/product_detail_page.dart';
import 'package:taptaptest/features/product/presentation/pages/product_list_page.dart';
import 'package:taptaptest/features/product/presentation/widgets/main_layout.dart';

class AppRouter {
  static final _rootNavigatorKey = GlobalKey<NavigatorState>();
  static final _shellNavigatorKey = GlobalKey<NavigatorState>();

  static final router = GoRouter(
    initialLocation: '/products',
    navigatorKey: _rootNavigatorKey,
    routes: [
      ShellRoute(
        navigatorKey: _shellNavigatorKey,
        builder: (context, state, child) {
          return MainLayout(child: child);
        },
        routes: [
          GoRoute(
            path: '/dashboard',
            builder: (context, state) =>
                const Center(child: Text('Dashboard (Not Implemented)')),
          ),
          GoRoute(
            path: '/products',
            builder: (context, state) => const ProductListPage(),
            routes: [
              GoRoute(
                path: ':id',
                builder: (context, state) {
                  final id = state.pathParameters['id'];
                  return ProductDetailPage(productId: int.parse(id!));
                },
              ),
            ],
          ),
          GoRoute(
            path: '/settings',
            builder: (context, state) =>
                const Center(child: Text('Settings (Not Implemented)')),
          ),
        ],
      ),
    ],
  );
}