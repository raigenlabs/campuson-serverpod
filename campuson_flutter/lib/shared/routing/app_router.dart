import 'package:campuson_client/campuson_client.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../features/auth/auth_screen.dart';
import '../../features/directory/directory_screen.dart';
import '../../features/home/home_dashboard_screen.dart';
import '../../features/lost_found/lost_found_screen.dart';
import '../../features/marketplace/create_listing_screen.dart';
import '../../features/marketplace/listing_details_screen.dart';
import '../../features/marketplace/marketplace_feed_screen.dart';
import '../../features/matching/smart_matches_screen.dart';
import '../../features/messaging/chat_screen.dart';
import '../../features/messaging/conversations_screen.dart';
import '../../features/notifications/notifications_screen.dart';
import '../../features/onboarding/campus_selection_screen.dart';
import '../../features/onboarding/onboarding_screen.dart';
import '../../features/onboarding/splash_screen.dart';
import '../../features/profiles/edit_profile_screen.dart';
import '../../features/profiles/my_activity_screen.dart';
import '../../features/profiles/profile_screen.dart';
import '../../features/requests/ai_review_screen.dart';
import '../../features/requests/create_request_screen.dart';
import '../../features/requests/request_details_screen.dart';
import '../../features/requests/requests_feed_screen.dart';
import '../../features/settings/settings_screen.dart';
import '../providers/client_provider.dart';

final appRouterProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: '/splash',
    routes: [
      GoRoute(
        path: '/splash',
        builder: (_, __) => const SplashScreen(),
      ),
      GoRoute(
        path: '/onboarding',
        builder: (_, __) => const OnboardingScreen(),
      ),
      GoRoute(
        path: '/auth',
        builder: (_, __) => const AuthScreen(),
      ),
      GoRoute(
        path: '/campus-select',
        builder: (_, __) => const CampusSelectionScreen(),
      ),
      ShellRoute(
        builder: (context, state, child) => _MainShell(child: child),
        routes: [
          GoRoute(
            path: '/home',
            builder: (_, __) => const HomeDashboardScreen(),
          ),
          GoRoute(
            path: '/requests',
            builder: (_, __) => const RequestsFeedScreen(),
          ),
          GoRoute(
            path: '/marketplace',
            builder: (_, __) => const MarketplaceFeedScreen(),
          ),
          GoRoute(
            path: '/messages',
            builder: (_, __) => const ConversationsScreen(),
          ),
          GoRoute(
            path: '/profile',
            builder: (_, __) => const ProfileScreen(),
          ),
        ],
      ),
      GoRoute(
        path: '/requests/create',
        builder: (_, __) => const CreateRequestScreen(),
      ),
      GoRoute(
        path: '/requests/review',
        builder: (_, state) =>
            AiRequestReviewScreen(parsed: state.extra as ParsedRequest),
      ),
      GoRoute(
        path: '/requests/:id',
        builder: (_, state) => RequestDetailsScreen(
          requestId: int.parse(state.pathParameters['id']!),
        ),
      ),
      GoRoute(
        path: '/matches',
        builder: (_, __) => const SmartMatchesScreen(),
      ),
      GoRoute(
        path: '/marketplace/create',
        builder: (_, __) => const CreateListingScreen(),
      ),
      GoRoute(
        path: '/marketplace/:id',
        builder: (_, state) => ListingDetailsScreen(
          offerId: int.parse(state.pathParameters['id']!),
        ),
      ),
      GoRoute(
        path: '/messages/:id',
        builder: (_, state) => ChatScreen(
          conversationId: int.parse(state.pathParameters['id']!),
        ),
      ),
      GoRoute(
        path: '/notifications',
        builder: (_, __) => const NotificationsScreen(),
      ),
      GoRoute(
        path: '/lost-found',
        builder: (_, __) => const LostFoundScreen(),
      ),
      GoRoute(
        path: '/directory',
        builder: (_, __) => const DirectoryScreen(),
      ),
      GoRoute(
        path: '/profile/edit',
        builder: (_, __) => const EditProfileScreen(),
      ),
      GoRoute(
        path: '/profile/activity',
        builder: (_, __) => const MyActivityScreen(),
      ),
      GoRoute(
        path: '/settings',
        builder: (_, __) => const SettingsScreen(),
      ),
    ],
  );
});

class _MainShell extends ConsumerWidget {
  const _MainShell({required this.child});

  final Widget child;

  int _indexForLocation(String loc) {
    if (loc.startsWith('/requests')) return 1;
    if (loc.startsWith('/marketplace')) return 2;
    if (loc.startsWith('/messages')) return 3;
    if (loc.startsWith('/profile')) return 4;
    return 0;
  }

  void _showCreateSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      builder: (ctx) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: const Icon(Icons.bolt_rounded),
                title: const Text('New Flash Request'),
                subtitle: const Text('Describe what you need and get Smart Matches'),
                onTap: () {
                  Navigator.pop(ctx);
                  context.push('/requests/create');
                },
              ),
              ListTile(
                leading: const Icon(Icons.storefront_outlined),
                title: const Text('New Marketplace Listing'),
                subtitle: const Text('Sell, lend, or give away an item on campus'),
                onTap: () {
                  Navigator.pop(ctx);
                  context.push('/marketplace/create');
                },
              ),
              ListTile(
                leading: const Icon(Icons.manage_search_rounded),
                title: const Text('Report Lost or Found'),
                subtitle: const Text('Help reunite lost campus items'),
                onTap: () {
                  Navigator.pop(ctx);
                  context.push('/lost-found');
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final loc = GoRouterState.of(context).matchedLocation;
    final currentIndex = _indexForLocation(loc);
    final unreadMsgs =
        ref.watch(dashboardProvider).valueOrNull?.unreadMessagesCount ?? 0;

    return Scaffold(
      body: child,
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showCreateSheet(context),
        child: const Icon(Icons.add_rounded),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: currentIndex,
        onDestinationSelected: (idx) {
          switch (idx) {
            case 0:
              context.go('/home');
            case 1:
              context.go('/requests');
            case 2:
              context.go('/marketplace');
            case 3:
              context.go('/messages');
            case 4:
              context.go('/profile');
          }
        },
        destinations: [
          const NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home_rounded),
            label: 'Home',
          ),
          const NavigationDestination(
            icon: Icon(Icons.bolt_outlined),
            selectedIcon: Icon(Icons.bolt_rounded),
            label: 'Requests',
          ),
          const NavigationDestination(
            icon: Icon(Icons.storefront_outlined),
            selectedIcon: Icon(Icons.storefront_rounded),
            label: 'Market',
          ),
          NavigationDestination(
            icon: Badge(
              isLabelVisible: unreadMsgs > 0,
              label: Text('$unreadMsgs'),
              child: const Icon(Icons.chat_bubble_outline_rounded),
            ),
            selectedIcon: const Icon(Icons.chat_bubble_rounded),
            label: 'Messages',
          ),
          const NavigationDestination(
            icon: Icon(Icons.person_outline_rounded),
            selectedIcon: Icon(Icons.person_rounded),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}
