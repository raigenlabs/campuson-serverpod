import 'package:campuson_client/campuson_client.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../shared/design_system/app_colors.dart';
import '../../shared/providers/client_provider.dart';
import '../../shared/widgets/empty_state.dart';
import '../../shared/widgets/marketplace_card.dart';
import '../../shared/widgets/request_card.dart';
import '../../shared/widgets/responsive_layout.dart';
import '../../shared/widgets/smart_match_card.dart';

class HomeDashboardScreen extends ConsumerWidget {
  const HomeDashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Keep real-time Serverpod stream active
    ref.watch(realtimeEventsProvider);
    final dashAsync = ref.watch(dashboardProvider);

    return Scaffold(
      appBar: AppBar(
        title: dashAsync.when(
          data: (dash) => Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    dash.campus.shortName,
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(width: 6),
                  const Icon(
                    Icons.verified_rounded,
                    size: 16,
                    color: AppColors.emerald,
                  ),
                ],
              ),
              Text(
                'Hello, ${dash.profile.name.split(' ').first}',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      fontSize: 12,
                    ),
              ),
            ],
          ),
          loading: () => const Text('CampusOn'),
          error: (_, __) => const Text('CampusOn'),
        ),
        actions: [
          IconButton(
            tooltip: 'Lost & Found',
            icon: const Icon(Icons.manage_search_rounded),
            onPressed: () => context.push('/lost-found'),
          ),
          IconButton(
            tooltip: 'Campus Directory',
            icon: const Icon(Icons.people_outline_rounded),
            onPressed: () => context.push('/directory'),
          ),
          dashAsync.when(
            data: (dash) => IconButton(
              tooltip: 'Notifications',
              onPressed: () => context.push('/notifications'),
              icon: Badge(
                isLabelVisible: dash.unreadNotificationsCount > 0,
                label: Text('${dash.unreadNotificationsCount}'),
                child: const Icon(Icons.notifications_outlined),
              ),
            ),
            loading: () => IconButton(
              onPressed: () => context.push('/notifications'),
              icon: const Icon(Icons.notifications_outlined),
            ),
            error: (_, __) => IconButton(
              onPressed: () => context.push('/notifications'),
              icon: const Icon(Icons.notifications_outlined),
            ),
          ),
          const SizedBox(width: 4),
        ],
      ),
      body: dashAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, _) => EmptyStateView(
          icon: Icons.cloud_off_rounded,
          title: 'Could not load campus feed',
          subtitle: err.toString(),
          actionLabel: 'Retry',
          onAction: () => ref.invalidate(dashboardProvider),
        ),
        data: (dash) {
          final isDesktop = AppBreakpoints.isDesktop(context);
          return RefreshIndicator(
            onRefresh: () async {
              ref.invalidate(dashboardProvider);
              await ref.read(dashboardProvider.future);
            },
            child: ResponsivePageContainer(
              maxWidth: 1320,
              child: LayoutBuilder(
                builder: (context, constraints) {
                  final cols2 = constraints.maxWidth >= 960 ? 2 : 1;
                  final reqCols = responsiveColumnCount(
                    constraints.maxWidth,
                    mobile: 1,
                    tablet: 2,
                    smallDesktop: 2,
                    standardDesktop: 3,
                    largeDesktop: 3,
                  );
                  final marketCols = responsiveColumnCount(
                    constraints.maxWidth,
                    mobile: 2,
                    tablet: 2,
                    smallDesktop: 3,
                    standardDesktop: 4,
                    largeDesktop: 4,
                  );

                  return ListView(
                    padding: EdgeInsets.fromLTRB(
                      isDesktop ? 0 : 16,
                      12,
                      isDesktop ? 0 : 16,
                      isDesktop ? 48 : 96,
                    ),
                    children: [
                      // Quick Natural-Language Request Card
                      Align(
                        alignment: Alignment.centerLeft,
                        child: ConstrainedBox(
                          constraints: BoxConstraints(
                            maxWidth: isDesktop ? 640 : double.infinity,
                          ),
                          child: Card(
                            color: AppColors.indigoSoft,
                            child: InkWell(
                              onTap: () => context.push('/requests/create'),
                              borderRadius: BorderRadius.circular(16),
                              child: Padding(
                                padding: const EdgeInsets.all(16),
                                child: Row(
                                  children: [
                                    Container(
                                      padding: const EdgeInsets.all(10),
                                      decoration: BoxDecoration(
                                        color: AppColors.indigo,
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                      child: const Icon(
                                        Icons.bolt_rounded,
                                        color: Colors.white,
                                      ),
                                    ),
                                    const SizedBox(width: 14),
                                    const Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            'Need something on campus?',
                                            style: TextStyle(
                                              fontSize: 15,
                                              fontWeight: FontWeight.w700,
                                              color: AppColors.lightTextPrimary,
                                            ),
                                          ),
                                          SizedBox(height: 2),
                                          Text(
                                            'Describe it naturally — we parse & match it instantly.',
                                            style: TextStyle(
                                              fontSize: 12,
                                              color:
                                                  AppColors.lightTextSecondary,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    const Icon(
                                      Icons.arrow_forward_ios_rounded,
                                      size: 16,
                                      color: AppColors.indigo,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 22),

                      // Flash Requests
                      _SectionHeader(
                        title: 'Flash Requests',
                        actionLabel: 'See all',
                        onAction: () => context.go('/requests'),
                      ),
                      const SizedBox(height: 10),
                      if (dash.urgentRequests.isEmpty)
                        const Card(
                          child: Padding(
                            padding: EdgeInsets.all(20),
                            child: Text('No active Flash Requests right now.'),
                          ),
                        )
                      else if (!isDesktop)
                        SizedBox(
                          height: 168,
                          child: ListView.separated(
                            scrollDirection: Axis.horizontal,
                            itemCount: dash.urgentRequests.length,
                            separatorBuilder: (_, __) =>
                                const SizedBox(width: 12),
                            itemBuilder: (context, index) {
                              final item = dash.urgentRequests[index];
                              return RequestCard(
                                width: 280,
                                item: item,
                                onTap: () => context
                                    .push('/requests/${item.request.id}'),
                              );
                            },
                          ),
                        )
                      else
                        GridView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          gridDelegate:
                              SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: reqCols,
                            mainAxisSpacing: 14,
                            crossAxisSpacing: 14,
                            mainAxisExtent: 168,
                          ),
                          itemCount: dash.urgentRequests.take(6).length,
                          itemBuilder: (context, index) {
                            final item = dash.urgentRequests[index];
                            return RequestCard(
                              item: item,
                              onTap: () =>
                                  context.push('/requests/${item.request.id}'),
                            );
                          },
                        ),
                      const SizedBox(height: 24),

                      // Smart Matches
                      _SectionHeader(
                        title: 'Smart Matches',
                        actionLabel: 'View all',
                        onAction: () => context.push('/matches'),
                      ),
                      const SizedBox(height: 10),
                      if (dash.smartMatches.isEmpty)
                        Card(
                          child: Padding(
                            padding: const EdgeInsets.all(18),
                            child: Text(
                              'No smart matches yet. Post a Flash Request or list an item to get matched!',
                              style: Theme.of(context).textTheme.bodyMedium,
                            ),
                          ),
                        )
                      else if (cols2 == 1)
                        ...dash.smartMatches.take(3).map(
                              (m) => Padding(
                                padding: const EdgeInsets.only(bottom: 12),
                                child: _buildMatchCard(context, ref, dash, m),
                              ),
                            )
                      else
                        GridView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          gridDelegate:
                              const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            mainAxisSpacing: 14,
                            crossAxisSpacing: 14,
                            mainAxisExtent: 280,
                          ),
                          itemCount: dash.smartMatches.take(4).length,
                          itemBuilder: (context, index) => _buildMatchCard(
                            context,
                            ref,
                            dash,
                            dash.smartMatches[index],
                          ),
                        ),
                      const SizedBox(height: 20),

                      // Marketplace Highlights
                      _SectionHeader(
                        title: 'Marketplace Highlights',
                        actionLabel: 'Browse',
                        onAction: () => context.go('/marketplace'),
                      ),
                      const SizedBox(height: 10),
                      if (dash.marketplaceHighlights.isEmpty)
                        const Card(
                          child: Padding(
                            padding: EdgeInsets.all(18),
                            child: Text('No marketplace listings yet.'),
                          ),
                        )
                      else if (!isDesktop)
                        SizedBox(
                          height: 224,
                          child: ListView.separated(
                            scrollDirection: Axis.horizontal,
                            itemCount: dash.marketplaceHighlights.length,
                            separatorBuilder: (_, __) =>
                                const SizedBox(width: 12),
                            itemBuilder: (context, index) {
                              final item = dash.marketplaceHighlights[index];
                              return MarketplaceCard(
                                width: 210,
                                item: item,
                                onTap: () => context
                                    .push('/marketplace/${item.offer.id}'),
                              );
                            },
                          ),
                        )
                      else
                        GridView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          gridDelegate:
                              SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: marketCols,
                            mainAxisSpacing: 14,
                            crossAxisSpacing: 14,
                            mainAxisExtent: 236,
                          ),
                          itemCount: dash.marketplaceHighlights.take(8).length,
                          itemBuilder: (context, index) {
                            final item = dash.marketplaceHighlights[index];
                            return MarketplaceCard(
                              item: item,
                              onTap: () =>
                                  context.push('/marketplace/${item.offer.id}'),
                            );
                          },
                        ),
                    ],
                  );
                },
              ),
            ),
          );
        },
      ),
    );
  }
  Widget _buildMatchCard(
    BuildContext context,
    WidgetRef ref,
    DashboardSummary dash,
    MatchWithDetails m,
  ) {
    return SmartMatchCard(
      details: m,
      currentStudentId: dash.profile.id!,
      onTapRequest: () => context.push('/requests/${m.request.id}'),
      onOpenChat: m.match.conversationId != null
          ? () => context.push('/messages/${m.match.conversationId}')
          : null,
      onAccept: m.match.status == MatchStatus.suggested
          ? () async {
              try {
                final api = ref.read(serverpodClientProvider);
                final updated = await api.matching.acceptMatch(m.match.id!);
                ref.invalidate(dashboardProvider);
                if (context.mounted && updated.match.conversationId != null) {
                  context.push('/messages/${updated.match.conversationId}');
                }
              } catch (e) {
                if (context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('$e')),
                  );
                }
              }
            }
          : null,
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({
    required this.title,
    required this.actionLabel,
    required this.onAction,
  });

  final String title;
  final String actionLabel;
  final VoidCallback onAction;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(title, style: Theme.of(context).textTheme.titleLarge),
        const Spacer(),
        TextButton(onPressed: onAction, child: Text(actionLabel)),
      ],
    );
  }
}
