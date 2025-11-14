import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:taptaptest/features/auth/presentation/login_page.dart';
import 'package:taptaptest/features/product/presentation/pages/product_detail_page.dart';
import 'package:taptaptest/features/product/presentation/pages/product_list_page.dart';
import 'package:taptaptest/features/product/presentation/widgets/main_layout.dart';
import 'package:taptaptest/main.dart';

class AppRouter {
  static final _rootNavigatorKey = GlobalKey<NavigatorState>();
  static final _shellNavigatorKey = GlobalKey<NavigatorState>();
  static GoRouter buildRouter(ValueNotifier<bool> authNotifier) {
    return GoRouter(
      initialLocation: '/products',
      navigatorKey: _rootNavigatorKey,
      refreshListenable: authNotifier,
      
      redirect: (BuildContext context, GoRouterState state) {
        final bool isLoggedIn = authNotifier.value;
        final bool isLoggingIn = state.matchedLocation == '/login';

        if (!isLoggedIn && !isLoggingIn) {
          return '/login';
        }

        if (isLoggedIn && isLoggingIn) {
          return '/products';
        }

        return null;
      },

      routes: [
        GoRoute(
          path: '/login',
          builder: (context, state) => const LoginPage(),
        ),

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
}