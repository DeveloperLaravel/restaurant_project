import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class RestaurantShell extends StatelessWidget {
  const RestaurantShell({
    required this.navigationShell,
    super.key,
  });

  final StatefulNavigationShell navigationShell;

  // =========================================================
  // Navigation
  // =========================================================

  void _goToBranch(int index) {
    navigationShell.goBranch(
      index,

      // عند الضغط على نفس الصفحة مرة أخرى
      // يرجع لأول Route في الـ Branch.
      initialLocation:
          index == navigationShell.currentIndex,
    );
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (
        context,
        constraints,
      ) {
        final bool isDesktop =
            constraints.maxWidth >= 900;

        final bool isExtended =
            constraints.maxWidth >= 1200;

        // ===================================================
        // Desktop / Tablet
        // ===================================================

        if (isDesktop) {
          return Scaffold(
            body: Row(
              children: [
                SafeArea(
                  child: NavigationRail(
                    selectedIndex:
                        navigationShell.currentIndex,

                    onDestinationSelected:
                        _goToBranch,

                    extended:
                        isExtended,

                    labelType:
                        isExtended
                            ? NavigationRailLabelType.none
                            : NavigationRailLabelType.all,

                    groupAlignment:
                        -0.85,

                    // =======================================
                    // Logo
                    // =======================================

                    leading: Padding(
                      padding:
                          const EdgeInsets.symmetric(
                        vertical: 16,
                      ),
                      child: Container(
                        width: 54,
                        height: 54,
                        decoration: BoxDecoration(
                          color: Theme.of(context)
                              .colorScheme
                              .primaryContainer,
                          borderRadius:
                              BorderRadius.circular(
                            16,
                          ),
                        ),
                        child: Icon(
                          Icons.restaurant,
                          size: 28,
                          color: Theme.of(context)
                              .colorScheme
                              .primary,
                        ),
                      ),
                    ),

                    destinations: const [
                      // =====================================
                      // 0 - POS
                      // =====================================

                      NavigationRailDestination(
                        icon: Icon(
                          Icons.point_of_sale_outlined,
                        ),
                        selectedIcon: Icon(
                          Icons.point_of_sale,
                        ),
                        label: Text(
                          'نقطة البيع',
                        ),
                      ),

                      // =====================================
                      // 1 - Categories
                      // =====================================

                      NavigationRailDestination(
                        icon: Icon(
                          Icons.category_outlined,
                        ),
                        selectedIcon: Icon(
                          Icons.category,
                        ),
                        label: Text(
                          'التصنيفات',
                        ),
                      ),

                      // =====================================
                      // 2 - Products
                      // =====================================

                      NavigationRailDestination(
                        icon: Icon(
                          Icons.inventory_2_outlined,
                        ),
                        selectedIcon: Icon(
                          Icons.inventory_2,
                        ),
                        label: Text(
                          'المنتجات',
                        ),
                      ),

                      // =====================================
                      // 3 - Reports
                      // =====================================

                      NavigationRailDestination(
                        icon: Icon(
                          Icons.bar_chart_outlined,
                        ),
                        selectedIcon: Icon(
                          Icons.bar_chart,
                        ),
                        label: Text(
                          'التقارير',
                        ),
                      ),

                      // =====================================
                      // 4 - Settings
                      // =====================================

                      NavigationRailDestination(
                        icon: Icon(
                          Icons.settings_outlined,
                        ),
                        selectedIcon: Icon(
                          Icons.settings,
                        ),
                        label: Text(
                          'الإعدادات',
                        ),
                      ),
                    ],
                  ),
                ),

                const VerticalDivider(
                  width: 1,
                ),

                Expanded(
                  child: navigationShell,
                ),
              ],
            ),
          );
        }

        // ===================================================
        // Mobile
        // ===================================================

        return Scaffold(
          body: navigationShell,

          bottomNavigationBar: NavigationBar(
            selectedIndex:
                navigationShell.currentIndex,

            onDestinationSelected:
                _goToBranch,

            destinations: const [
              // =============================================
              // 0 - POS
              // =============================================

              NavigationDestination(
                icon: Icon(
                  Icons.point_of_sale_outlined,
                ),
                selectedIcon: Icon(
                  Icons.point_of_sale,
                ),
                label: 'البيع',
              ),

              // =============================================
              // 1 - Categories
              // =============================================

              NavigationDestination(
                icon: Icon(
                  Icons.category_outlined,
                ),
                selectedIcon: Icon(
                  Icons.category,
                ),
                label: 'التصنيفات',
              ),

              // =============================================
              // 2 - Products
              // =============================================

              NavigationDestination(
                icon: Icon(
                  Icons.inventory_2_outlined,
                ),
                selectedIcon: Icon(
                  Icons.inventory_2,
                ),
                label: 'المنتجات',
              ),

              // =============================================
              // 3 - Reports
              // =============================================

              NavigationDestination(
                icon: Icon(
                  Icons.bar_chart_outlined,
                ),
                selectedIcon: Icon(
                  Icons.bar_chart,
                ),
                label: 'التقارير',
              ),

              // =============================================
              // 4 - Settings
              // =============================================

              NavigationDestination(
                icon: Icon(
                  Icons.settings_outlined,
                ),
                selectedIcon: Icon(
                  Icons.settings,
                ),
                label: 'الإعدادات',
              ),
            ],
          ),
        );
      },
    );
  }
}
