import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../shared/design_system/app_colors.dart';
import '../../shared/providers/client_provider.dart';
import '../../shared/widgets/campus_avatar.dart';
import '../../shared/widgets/responsive_layout.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final dashAsync = ref.watch(dashboardProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile'),
        actions: [
          IconButton(
            tooltip: 'Settings',
            icon: const Icon(Icons.settings_outlined),
            onPressed: () => context.push('/settings'),
          ),
        ],
      ),
      body: dashAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, _) => Center(child: Text(err.toString())),
        data: (dash) {
          final p = dash.profile;
          final isDesktop = AppBreakpoints.isDesktop(context);
          final summaryCard = Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  CampusAvatar(
                    name: p.name,
                    imageUrl: p.avatarUrl,
                    radius: 36,
                    isVerified: true,
                  ),
                  const SizedBox(height: 12),
                  Text(
                    p.name,
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${p.department} • Year ${p.year}',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  const SizedBox(height: 6),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.emeraldSoft,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      'Verified • ${dash.campus.shortName}',
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: AppColors.emerald,
                      ),
                    ),
                  ),
                  if (p.bio != null && p.bio!.isNotEmpty) ...[
                    const SizedBox(height: 10),
                    Text(p.bio!, textAlign: TextAlign.center),
                  ],
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _StatChip(
                        label: 'Exchanges',
                        value: '${p.completedExchanges}',
                      ),
                      _StatChip(
                        label: 'Smart Matches',
                        value: '${dash.smartMatches.length}',
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton.icon(
                      onPressed: () => context.push('/profile/edit'),
                      icon: const Icon(Icons.edit_outlined, size: 18),
                      label: const Text('Edit Profile'),
                    ),
                  ),
                ],
              ),
            ),
          );

          final linksCard = Card(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                ListTile(
                  leading: const Icon(Icons.inventory_2_outlined),
                  title: const Text('My Requests & Listings'),
                  trailing: const Icon(Icons.chevron_right_rounded),
                  onTap: () => context.push('/profile/activity'),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.auto_awesome_outlined),
                  title: const Text('Smart Matches'),
                  trailing: const Icon(Icons.chevron_right_rounded),
                  onTap: () => context.push('/matches'),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.manage_search_rounded),
                  title: const Text('Lost & Found'),
                  trailing: const Icon(Icons.chevron_right_rounded),
                  onTap: () => context.push('/lost-found'),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.people_outline_rounded),
                  title: const Text('Campus Directory'),
                  trailing: const Icon(Icons.chevron_right_rounded),
                  onTap: () => context.push('/directory'),
                ),
              ],
            ),
          );

          return ResponsivePageContainer(
            maxWidth: 1040,
            child: isDesktop
                ? SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(vertical: 24),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(flex: 5, child: summaryCard),
                        const SizedBox(width: 24),
                        Expanded(flex: 6, child: linksCard),
                      ],
                    ),
                  )
                : ListView(
                    padding: const EdgeInsets.all(16),
                    children: [
                      summaryCard,
                      const SizedBox(height: 16),
                      linksCard,
                    ],
                  ),
          );
        },
      ),
    );
  }
}

class _StatChip extends StatelessWidget {
  const _StatChip({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(value, style: Theme.of(context).textTheme.titleLarge),
        Text(label, style: Theme.of(context).textTheme.bodyMedium),
      ],
    );
  }
}
