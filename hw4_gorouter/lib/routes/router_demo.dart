import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../authentication/authentication_bloc.dart';
import '../authentication/authentication_state.dart';
import '../models/book.dart';
import '../pages/by_author_page.dart';
import '../pages/by_title_page.dart';
import '../pages/detail_page.dart';
import '../pages/login_page.dart';
import '../pages/profile_page.dart';
import 'route_name.dart';
import 'scaffold_with_nav_bar.dart';
import 'stream_to_listenable.dart';

final GlobalKey<NavigatorState> rootNavigatorKey = GlobalKey<NavigatorState>(
  debugLabel: 'Root',
);
final GlobalKey<NavigatorState> shellNavigatorKey = GlobalKey<NavigatorState>(
  debugLabel: 'Shell',
);

GoRouter routerDemo(
  AuthenticationBloc authenticationBloc, {
  String initialLocation = '/',
}) {
  return GoRouter(
    navigatorKey: rootNavigatorKey,
    initialLocation: initialLocation,
    refreshListenable: StreamToListenable([authenticationBloc.stream]),
    redirect: (context, state) {
      final fullPath = state.fullPath ?? state.uri.path;
      final onLoginPath = fullPath.startsWith('/login');
      final authState = authenticationBloc.state;

      if ((authState is AuthenticationLoggedOut ||
              authState is AuthenticationInitial) &&
          !onLoginPath) {
        return '/login';
      }

      if (authState is AuthenticationLoggedIn && onLoginPath) {
        return '/byAuthor';
      }

      return null;
    },
    routes: <RouteBase>[
      GoRoute(
        path: '/login',
        name: RouteName.login,
        builder: (context, state) => const LoginPage(),
      ),
      GoRoute(
        path: '/',
        name: RouteName.home,
        redirect: (context, state) {
          if (state.uri.path == '/') {
            return '/byAuthor';
          }
          return null;
        },
        routes: <RouteBase>[
          ShellRoute(
            navigatorKey: shellNavigatorKey,
            builder: (context, state, child) {
              return ScaffoldWithNavBar(child: child);
            },
            routes: <RouteBase>[
              GoRoute(
                path: 'byAuthor',
                name: RouteName.byAuthor,
                builder: (context, state) => const ByAuthorPage(),
                routes: <RouteBase>[
                  GoRoute(
                    path: 'detail',
                    name: RouteName.byAuthorDetail,
                    parentNavigatorKey: rootNavigatorKey,
                    builder: (context, state) => DetailPage(
                      book: state.extra is Book ? state.extra! as Book : null,
                    ),
                  ),
                ],
              ),
              GoRoute(
                path: 'byTitle',
                name: RouteName.byTitle,
                builder: (context, state) => const ByTitlePage(),
                routes: <RouteBase>[
                  GoRoute(
                    path: 'detail',
                    name: RouteName.byTitleDetail,
                    parentNavigatorKey: rootNavigatorKey,
                    builder: (context, state) => DetailPage(
                      book: state.extra is Book ? state.extra! as Book : null,
                    ),
                  ),
                ],
              ),
              GoRoute(
                path: 'profile',
                name: RouteName.profile,
                builder: (context, state) => const ProfilePage(),
              ),
            ],
          ),
        ],
      ),
    ],
    errorBuilder: (context, state) =>
        Scaffold(body: Center(child: Text('Route error: ${state.error}'))),
  );
}
