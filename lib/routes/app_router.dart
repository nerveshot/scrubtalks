import 'package:go_router/go_router.dart';

import '../screens/about/about_screen.dart';
import '../screens/colleges/colleges_screen.dart';
import '../screens/community/community_screen.dart';
import '../screens/contact/contact_screen.dart';
import '../screens/events/events_screen.dart';
import '../screens/home/home_screen.dart';
import '../screens/internships/internships_screen.dart';
import '../widgets/app_shell.dart';

class AppRoutes {
  AppRoutes._();
  static const home = '/';
  static const about = '/about';
  static const colleges = '/colleges';
  static const community = '/community';
  static const contact = '/contact';
  static const events = '/events';
  static const internships = '/internships';
}

final GoRouter appRouter = GoRouter(
  initialLocation: AppRoutes.home,
  routes: [
    ShellRoute(
      builder: (context, state, child) => AppShell(child: child),
      routes: [
        GoRoute(
          path: AppRoutes.home,
          name: 'home',
          builder: (context, state) => const HomeScreen(),
        ),
        GoRoute(
          path: AppRoutes.about,
          name: 'about',
          builder: (context, state) => const AboutScreen(),
        ),
        GoRoute(
          path: AppRoutes.colleges,
          name: 'colleges',
          builder: (context, state) => const CollegesScreen(),
        ),
        GoRoute(
          path: AppRoutes.community,
          name: 'community',
          builder: (context, state) => const CommunityScreen(),
        ),
        GoRoute(
          path: AppRoutes.events,
          name: 'events',
          builder: (context, state) => const EventsScreen(),
        ),
        GoRoute(
          path: AppRoutes.internships,
          name: 'internships',
          builder: (context, state) => const InternshipsScreen(),
        ),
        GoRoute(
          path: AppRoutes.contact,
          name: 'contact',
          builder: (context, state) => const ContactScreen(),
        ),
      ],
    ),
  ],
);
