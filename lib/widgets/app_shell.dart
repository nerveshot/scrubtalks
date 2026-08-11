import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../routes/app_router.dart';
import '../services/auth_service.dart';
import '../theme/app_theme.dart';
import 'auth_dialog.dart';
import 'footer.dart';
import 'review_dialog.dart';
import 'search_dialog.dart';


class AppShell extends StatefulWidget {
  const AppShell({super.key, required this.child});

  final Widget child;

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  static const _navItems = <_NavItem>[
    _NavItem('Home', AppRoutes.home),
    _NavItem('Colleges', AppRoutes.colleges),
    _NavItem('Community', AppRoutes.community),
    _NavItem('About', AppRoutes.about),
    _NavItem('Events', AppRoutes.events),
    _NavItem('Internships', AppRoutes.internships),
    _NavItem('Contact', AppRoutes.contact),
  ];

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final isDesktop = Breakpoints.isDesktop(width);
    final location = () {
      try {
        return GoRouterState.of(context).uri.toString();
      } catch (_) {
        return AppRoutes.home;
      }
    }();

    return Scaffold(
      key: _scaffoldKey,
      backgroundColor: AppColors.background,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(84),
        child: Container(
          decoration: BoxDecoration(
            color: AppColors.background.withValues(alpha: 0.92),
            border: const Border(
              bottom: BorderSide(color: AppColors.divider, width: 1),
            ),
          ),
          child: SafeArea(
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: isDesktop ? 24 : 12,
                vertical: 12,
              ),
              child: Row(
                children: [
                  Flexible(
                    child: GestureDetector(
                      onTap: () => context.go(AppRoutes.home),
                      child: MouseRegion(
                        cursor: SystemMouseCursors.click,
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Container(
                              width: 36,
                              height: 36,
                              decoration: BoxDecoration(
                                gradient: const LinearGradient(
                                  colors: [AppColors.primary, AppColors.accent],
                                  begin: Alignment.topLeft,
                                  end: Alignment.bottomRight,
                                ),
                                borderRadius: BorderRadius.circular(10),
                                boxShadow: [
                                  BoxShadow(
                                    color: AppColors.primary
                                        .withValues(alpha: 0.3),
                                    blurRadius: 10,
                                    offset: const Offset(0, 2),
                                  ),
                                ],
                              ),
                              child: const Icon(
                                Icons.medical_services_outlined,
                                color: Color(0xFF02090F),
                                size: 20,
                              ),
                            ),
                            const SizedBox(width: 8),
                            Flexible(
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text.rich(
                                    TextSpan(
                                      children: [
                                        const TextSpan(
                                          text: 'ScrubTalks',
                                          style: TextStyle(
                                            color: AppColors.textPrimary,
                                            fontSize: 17,
                                            fontWeight: FontWeight.w800,
                                            letterSpacing: -0.5,
                                          ),
                                        ),
                                        TextSpan(
                                          text: ' by KABILA',
                                          style: TextStyle(
                                            color: AppColors.accent.withValues(alpha: 0.9),
                                            fontSize: 8,
                                            fontWeight: FontWeight.w700,
                                            letterSpacing: 0.4,
                                          ),
                                        ),
                                      ],
                                    ),
                                    overflow: TextOverflow.ellipsis,
                                  ),


                                  const Text(
                                    'MBBS • INTERNS • RESIDENTS',
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                      color: AppColors.primary,
                                      fontSize: 8,
                                      fontWeight: FontWeight.w700,
                                      letterSpacing: 0.8,
                                    ),
                                  ),

                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),

                  if (isDesktop)
                    Expanded(
                      child: SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        reverse: true,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            ..._navItems.map(
                              (item) {
                                final isSelected = location == item.path;
                                return Padding(
                                  padding:
                                      const EdgeInsets.symmetric(horizontal: 2),
                                  child: TextButton(
                                    onPressed: () => context.go(item.path),
                                    style: TextButton.styleFrom(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 14,
                                        vertical: 10,
                                      ),
                                      backgroundColor: isSelected
                                          ? AppColors.primary
                                              .withValues(alpha: 0.1)
                                          : Colors.transparent,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                      foregroundColor: isSelected
                                          ? AppColors.primary
                                          : AppColors.textSecondary,
                                    ),
                                    child: Text(
                                      item.label,
                                      style: TextStyle(
                                        fontWeight: isSelected
                                            ? FontWeight.w700
                                            : FontWeight.w600,
                                        fontSize: 14,
                                      ),
                                    ),
                                  ),
                                );
                              },
                            ),
                            const SizedBox(width: 8),
                            InkWell(
                              onTap: () => SearchDialog.show(context),
                              borderRadius: BorderRadius.circular(12),
                              child: Container(
                                width: 40,
                                height: 40,
                                decoration: BoxDecoration(
                                  color: AppColors.surface,
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(color: AppColors.divider),
                                ),
                                child: const Icon(
                                  Icons.search,
                                  color: AppColors.textPrimary,
                                  size: 20,
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            if (isDesktop)
                              OutlinedButton.icon(
                                onPressed: () => ReviewDialog.show(context),
                                icon: const Icon(Icons.edit_note, size: 18),
                                label: const Text('Rate College'),
                                style: OutlinedButton.styleFrom(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 14,
                                    vertical: 12,
                                  ),
                                  side: const BorderSide(color: AppColors.accent),
                                  foregroundColor: AppColors.accent,
                                ),
                              )
                            else
                              IconButton(
                                onPressed: () => ReviewDialog.show(context),
                                icon: const Icon(Icons.edit_note, color: AppColors.accent, size: 22),
                                tooltip: 'Rate College',
                              ),
                            const SizedBox(width: 4),

                            Consumer<AuthService>(
                              builder: (context, auth, _) {
                                if (auth.isAuthenticated) {
                                  final user = auth.currentUser!;
                                  return PopupMenuButton<String>(
                                    onSelected: (val) {
                                      if (val == 'logout') auth.signOut();
                                    },
                                    color: AppColors.surface,
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 12,
                                        vertical: 8,
                                      ),
                                      decoration: BoxDecoration(
                                        color: AppColors.primary
                                            .withValues(alpha: 0.12),
                                        borderRadius: BorderRadius.circular(12),
                                        border: Border.all(
                                            color: AppColors.primary
                                                .withValues(alpha: 0.3)),
                                      ),
                                      child: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          const CircleAvatar(
                                            radius: 12,
                                            backgroundColor: AppColors.primary,
                                            child: Icon(Icons.person,
                                                size: 15,
                                                color: Color(0xFF02090F)),
                                          ),
                                          if (isDesktop) ...[
                                            const SizedBox(width: 8),
                                            Flexible(
                                              child: Text(
                                                user.displayName,
                                                overflow: TextOverflow.ellipsis,
                                                style: const TextStyle(
                                                  color: AppColors.textPrimary,
                                                  fontWeight: FontWeight.w700,
                                                  fontSize: 13,
                                                ),
                                              ),
                                            ),
                                            const SizedBox(width: 4),
                                            const Icon(
                                              Icons.arrow_drop_down,
                                              color: AppColors.textSecondary,
                                              size: 18,
                                            ),
                                          ],
                                        ],
                                      ),
                                    ),
                                    itemBuilder: (context) => [
                                      PopupMenuItem(
                                        enabled: false,
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              user.displayName,
                                              style: const TextStyle(
                                                color: AppColors.textPrimary,
                                                fontWeight: FontWeight.w700,
                                              ),
                                            ),
                                            Text(
                                              user.role,
                                              style: const TextStyle(
                                                color: AppColors.textSecondary,
                                                fontSize: 12,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      const PopupMenuDivider(),
                                      const PopupMenuItem(
                                        value: 'logout',
                                        child: Row(
                                          children: [
                                            Icon(Icons.logout,
                                                size: 18,
                                                color: AppColors.error),
                                            SizedBox(width: 8),
                                            Text(
                                              'Sign Out',
                                              style: TextStyle(
                                                  color: AppColors.error),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  );
                                }
                                return ElevatedButton(
                                  onPressed: () => AuthDialog.show(context),
                                  style: ElevatedButton.styleFrom(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 18,
                                      vertical: 12,
                                    ),
                                  ),
                                  child: const Text('Sign in'),
                                );
                              },
                            ),
                          ],
                        ),
                      ),
                    )
                  else ...[
                    const Spacer(),
                    IconButton(
                      onPressed: () => SearchDialog.show(context),
                      icon: const Icon(Icons.search, color: AppColors.textPrimary),
                    ),
                    IconButton(
                      onPressed: () => _scaffoldKey.currentState?.openDrawer(),
                      icon: const Icon(Icons.menu, color: AppColors.textPrimary),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
      drawer: isDesktop

          ? null
          : _MobileDrawer(items: _navItems, currentLocation: location),
      body: SafeArea(
        bottom: false,
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: constraints.maxHeight),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    widget.child,
                    const AppFooter(),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class _NavItem {
  const _NavItem(this.label, this.path);

  final String label;
  final String path;
}

class _MobileDrawer extends StatelessWidget {
  const _MobileDrawer({required this.items, required this.currentLocation});

  final List<_NavItem> items;
  final String currentLocation;

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: AppColors.surface,
      child: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(20),
              child: Row(
                children: [
                  Container(
                    width: 34,
                    height: 34,
                    decoration: BoxDecoration(
                      color: AppColors.primary,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Icon(
                      Icons.medical_services_outlined,
                      color: Color(0xFF02090F),
                      size: 20,
                    ),
                  ),
                  const SizedBox(width: 12),
                  const Text(
                    'KabilaFMGs',
                    style: TextStyle(
                      color: AppColors.textPrimary,
                      fontSize: 22,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const Spacer(),
                  IconButton(
                    icon: const Icon(Icons.close, color: AppColors.textSecondary),
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                ],
              ),
            ),
            const Divider(color: AppColors.divider, height: 1),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(vertical: 12),
                children: [
                  for (final item in items)
                    ListTile(
                      title: Text(
                        item.label,
                        style: TextStyle(
                          color: currentLocation == item.path
                              ? AppColors.primary
                              : AppColors.textPrimary,
                          fontWeight: currentLocation == item.path
                              ? FontWeight.w700
                              : FontWeight.w500,
                        ),
                      ),
                      selected: currentLocation == item.path,
                      selectedTileColor: AppColors.primary.withValues(alpha: 0.08),
                      onTap: () {
                        Navigator.of(context).pop();
                        context.go(item.path);
                      },
                    ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton.icon(
                      onPressed: () {
                        Navigator.of(context).pop();
                        ReviewDialog.show(context);
                      },
                      icon: const Icon(Icons.edit_note),
                      label: const Text('Write a Review'),
                    ),
                  ),
                  const SizedBox(height: 10),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.of(context).pop();
                        AuthDialog.show(context);
                      },
                      child: const Text('Sign In'),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

