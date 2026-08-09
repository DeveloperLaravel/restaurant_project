import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:injectable/injectable.dart';

import '../../features/categories/presentation/bloc/category_bloc.dart';
import '../../features/categories/presentation/bloc/category_event.dart';
import '../../features/categories/presentation/pages/categories_page.dart';

import '../../features/pos/presentation/pages/pos_entry_page.dart';

import '../../features/products/presentation/pages/products_entry_page.dart';

import '../../features/reports/presentation/bloc/reports_bloc.dart';
import '../../features/reports/presentation/bloc/reports_event.dart';
import '../../features/reports/presentation/pages/reports_page.dart';

import '../../features/settings/presentation/bloc/settings_bloc.dart';
import '../../features/settings/presentation/bloc/settings_event.dart';
import '../../features/settings/presentation/pages/settings_page.dart';

import '../di/injection.dart';
import '../printer/printer_service.dart';

import 'app_routes.dart';
import 'restaurant_main_shell.dart';

@lazySingleton
class AppRouter {
  AppRouter();

  // =========================================================
  // NAVIGATOR KEYS
  // =========================================================

  final GlobalKey<NavigatorState> rootNavigatorKey =
      GlobalKey<NavigatorState>(
    debugLabel: 'root',
  );

  final GlobalKey<NavigatorState> posNavigatorKey =
      GlobalKey<NavigatorState>(
    debugLabel: 'pos',
  );
final GlobalKey<NavigatorState>
    categoriesNavigatorKey =
    GlobalKey<NavigatorState>(
  debugLabel: 'categories',
);
  final GlobalKey<NavigatorState> productsNavigatorKey =
      GlobalKey<NavigatorState>(
    debugLabel: 'products',
  );

  final GlobalKey<NavigatorState> reportsNavigatorKey =
      GlobalKey<NavigatorState>(
    debugLabel: 'reports',
  );

  final GlobalKey<NavigatorState> settingsNavigatorKey =
      GlobalKey<NavigatorState>(
    debugLabel: 'settings',
  );

  // =========================================================
  // ROUTER
  // =========================================================

  late final GoRouter router = GoRouter(
    navigatorKey: rootNavigatorKey,

    initialLocation: AppRoutes.pos,

    debugLogDiagnostics: true,

    routes: [
      // =====================================================
      // MAIN SHELL
      // =====================================================

      StatefulShellRoute.indexedStack(
        builder: (
          context,
          state,
          navigationShell,
        ) {
          return RestaurantMainShell(
            navigationShell: navigationShell,
          );
        },

        branches: [
          // =================================================
          // POS
          // =================================================

          StatefulShellBranch(
            navigatorKey: posNavigatorKey,

            routes: [
              GoRoute(
                path: AppRoutes.pos,
                name: AppRouteNames.pos,

                pageBuilder: (
                  context,
                  state,
                ) {
                  return const NoTransitionPage(
                    child: PosEntryPage(),
                  );
                },
              ),
            ],
          ),
  StatefulShellBranch(
    navigatorKey:
        categoriesNavigatorKey,
    routes: [
      GoRoute(
        path:
            AppRoutes.categories,
        name:
            AppRouteNames.categories,
        pageBuilder: (
          context,
          state,
        ) {
          return NoTransitionPage<void>(
            key:
                state.pageKey,
            child:
                BlocProvider<CategoryBloc>(
              create: (_) {
                return getIt<CategoryBloc>()
                  ..add(
                    const CategoryEvent
                        .loadRequested(),
                  );
              },
              child:
                  const CategoriesPage(),
            ),
          );
        },
      ),
    ],
  ),

          // =================================================
          // PRODUCTS
          // =================================================

          StatefulShellBranch(
            navigatorKey: productsNavigatorKey,

            routes: [
              GoRoute(
                path: AppRoutes.products,
                name: AppRouteNames.products,

                pageBuilder: (
                  context,
                  state,
                ) {
                  return const NoTransitionPage(
                    child: ProductsEntryPage(),
                  );
                },
              ),
            ],
          ),

          // =================================================
          // REPORTS
          // =================================================

          StatefulShellBranch(
            navigatorKey: reportsNavigatorKey,

            routes: [
              GoRoute(
                path: AppRoutes.reports,
                name: AppRouteNames.reports,

                pageBuilder: (
                  context,
                  state,
                ) {
                  return NoTransitionPage(
                    child: BlocProvider<ReportsBloc>(
                      create: (_) {
                        return getIt<ReportsBloc>()
                          ..add(
                            const ReportsEvent.loadRequested(),
                          );
                      },
                      child: const ReportsPage(),
                    ),
                  );
                },
              ),
            ],
          ),

          // =================================================
          // SETTINGS
          // =================================================

          StatefulShellBranch(
            navigatorKey: settingsNavigatorKey,

            routes: [
              GoRoute(
                path: AppRoutes.settings,
                name: AppRouteNames.settings,

                pageBuilder: (
                  context,
                  state,
                ) {
                  return NoTransitionPage(
                    child: BlocProvider<SettingsBloc>(
                      create: (_) {
                        return getIt<SettingsBloc>()
                          ..add(
                            const SettingsEvent.loadRequested(),
                          );
                      },
                      child: SettingsPage(
                        printerService:
                            getIt<PrinterService>(),
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        ],
      ),

    
    ],

    // =======================================================
    // ERROR PAGE
    // =======================================================

    errorPageBuilder: (
      context,
      state,
    ) {
      return MaterialPage<void>(
        key: state.pageKey,

        child: RouterErrorPage(
          error: state.error,
        ),
      );
    },
  );
}

// ===========================================================
// ROUTER ERROR PAGE
// ===========================================================

class RouterErrorPage extends StatelessWidget {
  const RouterErrorPage({
    this.error,
    super.key,
  });

  final Exception? error;

  @override
  Widget build(BuildContext context) {
    final colorScheme =
        Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'خطأ في التنقل',
        ),
      ),

      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(
              24,
            ),

            child: ConstrainedBox(
              constraints: const BoxConstraints(
                maxWidth: 500,
              ),

              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(
                    28,
                  ),

                  child: Column(
                    mainAxisSize:
                        MainAxisSize.min,

                    children: [
                      Container(
                        width: 90,
                        height: 90,

                        decoration:
                            BoxDecoration(
                          color: colorScheme
                              .errorContainer,

                          borderRadius:
                              BorderRadius.circular(
                            28,
                          ),
                        ),

                        child: Icon(
                          Icons.error_outline,

                          size: 48,

                          color: colorScheme
                              .onErrorContainer,
                        ),
                      ),

                      const SizedBox(
                        height: 20,
                      ),

                      const Text(
                        'تعذر فتح الصفحة',

                        textAlign:
                            TextAlign.center,

                        style: TextStyle(
                          fontSize: 22,

                          fontWeight:
                              FontWeight.bold,
                        ),
                      ),

                      const SizedBox(
                        height: 8,
                      ),

                      const Text(
                        'حدث خطأ أثناء محاولة الانتقال إلى الصفحة المطلوبة.',

                        textAlign:
                            TextAlign.center,
                      ),

                      if (error != null) ...[
                        const SizedBox(
                          height: 16,
                        ),

                        Container(
                          width:
                              double.infinity,

                          padding:
                              const EdgeInsets.all(
                            12,
                          ),

                          decoration:
                              BoxDecoration(
                            color: colorScheme
                                .surfaceContainerHighest,

                            borderRadius:
                                BorderRadius.circular(
                              12,
                            ),
                          ),

                          child: Text(
                            error.toString(),

                            textAlign:
                                TextAlign.center,

                            style:
                                Theme.of(context)
                                    .textTheme
                                    .bodySmall,
                          ),
                        ),
                      ],

                      const SizedBox(
                        height: 24,
                      ),

                      SizedBox(
                        width:
                            double.infinity,

                        child:
                            FilledButton.icon(
                          onPressed: () {
                            context.go(
                              AppRoutes.pos,
                            );
                          },

                          icon:
                              const Icon(
                            Icons.point_of_sale,
                          ),

                          label:
                              const Text(
                            'العودة لنقطة البيع',
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
