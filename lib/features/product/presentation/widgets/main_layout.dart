import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:taptaptest/core/storage/app_storage.dart';
import 'package:taptaptest/features/product/presentation/cubit/sidebar_cubit.dart';
import 'package:taptaptest/main.dart';

class MainLayout extends StatelessWidget {
  final Widget child;
  const MainLayout({super.key, required this.child});

  void _onLogout() async {
    await AppStorage.clearSession();
    authNotifier.value = false;
  }

  @override
  Widget build(BuildContext context) {
    final String currentPath = GoRouterState.of(context).uri.toString();
    final theme = Theme.of(context);

    return BlocProvider(
      create: (context) => SidebarCubit(),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final bool isDesktop = constraints.maxWidth > 800;

          if (isDesktop) {
            return _buildDesktopLayout(context, currentPath, theme, child);
          } else {
            return _buildMobileLayout(context, currentPath, theme, child);
          }
        },
      ),
    );
  }

  Widget _buildDesktopLayout(
    BuildContext context,
    String currentPath,
    ThemeData theme,
    Widget child,
  ) {
    return BlocBuilder<SidebarCubit, bool>(
      builder: (context, isSidebarOpen) {
        return Scaffold(
          body: Row(
            children: [
              AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                curve: Curves.easeInOut,
                width: isSidebarOpen ? 250.w : 80.w,
                padding: EdgeInsets.symmetric(vertical: 24.h),
                decoration: BoxDecoration(
                  color: theme.colorScheme.surfaceContainerLowest,
                  border: Border(
                    right: BorderSide(
                      color: theme.colorScheme.outline.withOpacity(0.5),
                      width: 1.w,
                    ),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: isSidebarOpen
                      ? CrossAxisAlignment.start
                      : CrossAxisAlignment.center,
                  children: [
                    Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: 16.w,
                        vertical: 16.h,
                      ),
                      child: Row(
                        mainAxisAlignment: isSidebarOpen
                            ? MainAxisAlignment.spaceBetween
                            : MainAxisAlignment.center,
                        children: [
                          if (isSidebarOpen)
                            Text(
                              'My Dashboard',
                              style: theme.textTheme.titleLarge?.copyWith(
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          IconButton(
                            icon: Icon(
                              isSidebarOpen
                                  ? Icons.menu_open_rounded
                                  : Icons.menu_rounded,
                            ),
                            onPressed: () =>
                                context.read<SidebarCubit>().toggle(),
                            tooltip: isSidebarOpen ? 'Collapse' : 'Expand',
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 16.h),

                    _buildSidebarItem(
                      context,
                      icon: Icons.dashboard,
                      title: 'Dashboard',
                      path: '/dashboard',
                      isSelected: currentPath == '/dashboard',
                      isOpen: isSidebarOpen,
                    ),
                    _buildSidebarItem(
                      context,
                      icon: Icons.inventory_2,
                      title: 'Products',
                      path: '/products',
                      isSelected: currentPath.startsWith('/products'),
                      isOpen: isSidebarOpen,
                    ),
                    _buildSidebarItem(
                      context,
                      icon: Icons.settings,
                      title: 'Settings',
                      path: '/settings',
                      isSelected: currentPath == '/settings',
                      isOpen: isSidebarOpen,
                    ),

                    const Spacer(),

                    _buildSidebarItem(
                      context,
                      icon: Icons.logout,
                      title: 'Logout',
                      path: '/login',
                      isSelected: false,
                      isOpen: isSidebarOpen,
                      onTap: _onLogout,
                    ),
                    SizedBox(height: 8.h),

                    Padding(
                      padding: isSidebarOpen
                          ? EdgeInsets.symmetric(horizontal: 16.w)
                          : EdgeInsets.symmetric(horizontal: 24.w),
                      child: ValueListenableBuilder<ThemeMode>(
                        valueListenable: themeNotifier,
                        builder: (_, themeMode, __) {
                          return IconButton(
                            icon: Icon(
                              themeMode == ThemeMode.light
                                  ? Icons.dark_mode
                                  : Icons.light_mode,
                              color: theme.colorScheme.onSurfaceVariant,
                            ),
                            tooltip: 'Toggle Theme',
                            onPressed: () {
                              themeNotifier.value = themeMode == ThemeMode.light
                                  ? ThemeMode.dark
                                  : ThemeMode.light;
                            },
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: Container(
                  color: theme.colorScheme.background,
                  child: child,
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildMobileLayout(
    BuildContext context,
    String currentPath,
    ThemeData theme,
    Widget child,
  ) {
    int calculateCurrentIndex() {
      if (currentPath.startsWith('/products')) return 1;
      if (currentPath.startsWith('/settings')) return 2;
      return 0;
    }

    void onMobileNavTapped(int index) {
      switch (index) {
        case 0:
          context.go('/dashboard');
          break;
        case 1:
          context.go('/products');
          break;
        case 2:
          context.go('/settings');
          break;
      }
    }

    return Scaffold(
      body: child,
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: calculateCurrentIndex(),
        onTap: onMobileNavTapped,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.dashboard_outlined),
            activeIcon: Icon(Icons.dashboard),
            label: 'Dashboard',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.inventory_2_outlined),
            activeIcon: Icon(Icons.inventory_2),
            label: 'Products',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings_outlined),
            activeIcon: Icon(Icons.settings),
            label: 'Settings',
          ),
        ],
      ),
    );
  }

  Widget _buildSidebarItem(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String path,
    bool isSelected = false,
    required bool isOpen,
    VoidCallback? onTap,
  }) {
    final theme = Theme.of(context);

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 4.h),
      child: Tooltip(
        message: isOpen ? '' : title,
        child: ListTile(
          leading: Icon(icon),
          title: isOpen ? Text(title) : null,
          onTap: onTap ?? () => context.go(path),
          selected: isSelected,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8.r),
          ),
          selectedTileColor: theme.colorScheme.primary.withOpacity(0.1),
          selectedColor: theme.colorScheme.primary,
        ),
      ),
    );
  }
}
