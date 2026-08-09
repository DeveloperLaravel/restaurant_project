import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class RestaurantMainShell extends StatelessWidget {
  const RestaurantMainShell({
    required this.navigationShell,
    super.key,
  });

  final StatefulNavigationShell navigationShell;

  void _goToPage(int index) {
    navigationShell.goBranch(
      index,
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
        final isDesktop =
            constraints.maxWidth >= 900;

        if (isDesktop) {
          return _DesktopShell(
            navigationShell:
                navigationShell,
            onDestinationSelected:
                _goToPage,
          );
        }

        return _MobileShell(
          navigationShell:
              navigationShell,
          onDestinationSelected:
              _goToPage,
        );
      },
    );
  }
}

class _DesktopShell
    extends StatelessWidget {
  const _DesktopShell({
    required this.navigationShell,
    required this.onDestinationSelected,
  });

  final StatefulNavigationShell
      navigationShell;

  final ValueChanged<int>
      onDestinationSelected;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        children: [
          SafeArea(
            child: NavigationRail(
              selectedIndex:
                  navigationShell
                      .currentIndex,

              onDestinationSelected:
                  onDestinationSelected,

              labelType:
                  NavigationRailLabelType
                      .all,

              leading: Padding(
                padding:
                    const EdgeInsets
                        .symmetric(
                  vertical: 16,
                ),
                child: Container(
                  width: 54,
                  height: 54,
                  decoration:
                      BoxDecoration(
                    color: Theme.of(
                      context,
                    )
                        .colorScheme
                        .primaryContainer,

                    borderRadius:
                        BorderRadius
                            .circular(
                      16,
                    ),
                  ),
                  child: Icon(
                    Icons.restaurant,
                    color: Theme.of(
                      context,
                    )
                        .colorScheme
                        .primary,
                  ),
                ),
              ),

              destinations:
                  const [
                NavigationRailDestination(
                  icon: Icon(
                    Icons
                        .point_of_sale_outlined,
                  ),
                  selectedIcon:
                      Icon(
                    Icons.point_of_sale,
                  ),
                  label:
                      Text(
                    'نقطة البيع',
                  ),
                ),

                NavigationRailDestination(
                  icon: Icon(
                    Icons
                        .inventory_2_outlined,
                  ),
                  selectedIcon:
                      Icon(
                    Icons.inventory_2,
                  ),
                  label:
                      Text(
                    'المنتجات',
                  ),
                ),

                NavigationRailDestination(
                  icon: Icon(
                    Icons
                        .bar_chart_outlined,
                  ),
                  selectedIcon:
                      Icon(
                    Icons.bar_chart,
                  ),
                  label:
                      Text(
                    'التقارير',
                  ),
                ),

                NavigationRailDestination(
                  icon: Icon(
                    Icons
                        .settings_outlined,
                  ),
                  selectedIcon:
                      Icon(
                    Icons.settings,
                  ),
                  label:
                      Text(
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
            child:
                navigationShell,
          ),
        ],
      ),
    );
  }
}

class _MobileShell
    extends StatelessWidget {
  const _MobileShell({
    required this.navigationShell,
    required this.onDestinationSelected,
  });

  final StatefulNavigationShell
      navigationShell;

  final ValueChanged<int>
      onDestinationSelected;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:
          navigationShell,

      bottomNavigationBar:
          NavigationBar(
        selectedIndex:
            navigationShell
                .currentIndex,

        onDestinationSelected:
            onDestinationSelected,

        destinations:
            const [
          NavigationDestination(
            icon: Icon(
              Icons
                  .point_of_sale_outlined,
            ),
            selectedIcon:
                Icon(
              Icons.point_of_sale,
            ),
            label:
                'البيع',
          ),
   NavigationDestination(
            icon: Icon(
              Icons
                  .inventory_2_outlined,
            ),
            selectedIcon:
                Icon(
              Icons.category_outlined,
            ),
            label:
                'التصنيفات',
          ),
          NavigationDestination(
            icon: Icon(
              Icons
                  .inventory_2_outlined,
            ),
            selectedIcon:
                Icon(
              Icons.inventory_2,
            ),
            label:
                'المنتجات',
          ),

          NavigationDestination(
            icon: Icon(
              Icons
                  .bar_chart_outlined,
            ),
            selectedIcon:
                Icon(
              Icons.bar_chart,
            ),
            label:
                'التقارير',
          ),

          NavigationDestination(
            icon: Icon(
              Icons
                  .settings_outlined,
            ),
            selectedIcon:
                Icon(
              Icons.settings,
            ),
            label:
                'الإعدادات',
          ),
        ],
      ),
    );
  }
}