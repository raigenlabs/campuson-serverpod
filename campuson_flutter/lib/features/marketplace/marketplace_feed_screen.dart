import 'package:campuson_client/campuson_client.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../shared/providers/client_provider.dart';
import '../../shared/utilities/formatters.dart';
import '../../shared/widgets/empty_state.dart';
import '../../shared/widgets/marketplace_card.dart';
import '../../shared/widgets/responsive_layout.dart';

class MarketplaceFeedScreen extends ConsumerStatefulWidget {
  const MarketplaceFeedScreen({super.key});

  @override
  ConsumerState<MarketplaceFeedScreen> createState() =>
      _MarketplaceFeedScreenState();
}

class _MarketplaceFeedScreenState extends ConsumerState<MarketplaceFeedScreen> {
  RequestCategory? _category;
  OfferType? _offerType;
  String _search = '';

  @override
  Widget build(BuildContext context) {
    final feedAsync = ref.watch(marketplaceFeedProvider);
    final isDesktop = AppBreakpoints.isDesktop(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Campus Marketplace'),
        actions: [
          if (isDesktop)
            Padding(
              padding: const EdgeInsets.only(right: 16),
              child: FilledButton.icon(
                onPressed: () => context.push('/marketplace/create'),
                icon: const Icon(Icons.add_rounded, size: 18),
                label: const Text('New Listing'),
              ),
            )
          else
            IconButton(
              tooltip: 'Create Listing',
              icon: const Icon(Icons.add_circle_outline_rounded),
              onPressed: () => context.push('/marketplace/create'),
            ),
        ],
      ),
      body: ResponsivePageContainer(
        maxWidth: 1320,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: EdgeInsets.fromLTRB(isDesktop ? 0 : 16, 8, isDesktop ? 0 : 16, 8),
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  maxWidth: isDesktop ? 460 : double.infinity,
                ),
                child: TextField(
                  decoration: const InputDecoration(
                    hintText: 'Search books, electronics, furniture...',
                    prefixIcon: Icon(Icons.search_rounded),
                  ),
                  onChanged: (v) =>
                      setState(() => _search = v.trim().toLowerCase()),
                ),
              ),
            ),
            SizedBox(
              height: 44,
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: EdgeInsets.symmetric(horizontal: isDesktop ? 0 : 16),
                children: [
                  ...OfferType.values.map(
                    (t) => Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: FilterChip(
                        label: Text(AppFormatters.offerTypeLabel(t)),
                        selected: _offerType == t,
                        onSelected: (_) => setState(
                          () => _offerType = _offerType == t ? null : t,
                        ),
                      ),
                    ),
                  ),
                  ...RequestCategory.values.map(
                    (c) => Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: FilterChip(
                        label: Text(AppFormatters.categoryLabel(c)),
                        selected: _category == c,
                        onSelected: (_) => setState(
                          () => _category = _category == c ? null : c,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 6),
            Expanded(
              child: feedAsync.when(
                loading: () => const Center(child: CircularProgressIndicator()),
                error: (err, _) => EmptyStateView(
                  icon: Icons.error_outline_rounded,
                  title: 'Failed to load marketplace',
                  subtitle: err.toString(),
                  actionLabel: 'Retry',
                  onAction: () => ref.invalidate(marketplaceFeedProvider),
                ),
                data: (items) {
                  final filtered = items.where((item) {
                    if (_category != null &&
                        item.offer.category != _category) {
                      return false;
                    }
                    if (_offerType != null &&
                        item.offer.offerType != _offerType) {
                      return false;
                    }
                    if (_search.isNotEmpty) {
                      final hay =
                          '${item.offer.title} ${item.offer.description} ${item.offer.location}'
                              .toLowerCase();
                      if (!hay.contains(_search)) return false;
                    }
                    return true;
                  }).toList();

                  if (filtered.isEmpty) {
                    return EmptyStateView(
                      icon: Icons.storefront_outlined,
                      title: 'No listings match your filter',
                      subtitle:
                          'List an item to sell, lend, or give away on your campus.',
                      actionLabel: 'Create Listing',
                      onAction: () => context.push('/marketplace/create'),
                    );
                  }

                  return RefreshIndicator(
                    onRefresh: () async {
                      ref.invalidate(marketplaceFeedProvider);
                      await ref.read(marketplaceFeedProvider.future);
                    },
                    child: LayoutBuilder(
                      builder: (context, constraints) {
                        final isMobile =
                            constraints.maxWidth < AppBreakpoints.mobile;
                        if (isMobile) {
                          return GridView.builder(
                            padding: const EdgeInsets.fromLTRB(16, 8, 16, 96),
                            gridDelegate:
                                const SliverGridDelegateWithMaxCrossAxisExtent(
                              maxCrossAxisExtent: 260,
                              mainAxisSpacing: 12,
                              crossAxisSpacing: 12,
                              childAspectRatio: 0.78,
                            ),
                            itemCount: filtered.length,
                            itemBuilder: (context, index) {
                              final item = filtered[index];
                              return MarketplaceCard(
                                item: item,
                                onTap: () => context
                                    .push('/marketplace/${item.offer.id}'),
                              );
                            },
                          );
                        }

                        final cols = responsiveColumnCount(
                          constraints.maxWidth,
                          mobile: 2,
                          tablet: 2,
                          smallDesktop: 3,
                          standardDesktop: 4,
                          largeDesktop: 5,
                        );
                        return GridView.builder(
                          padding: EdgeInsets.fromLTRB(
                            isDesktop ? 0 : 16,
                            12,
                            isDesktop ? 0 : 16,
                            48,
                          ),
                          gridDelegate:
                              SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: cols,
                            mainAxisSpacing: 16,
                            crossAxisSpacing: 16,
                            mainAxisExtent: 244,
                          ),
                          itemCount: filtered.length,
                          itemBuilder: (context, index) {
                            final item = filtered[index];
                            return MarketplaceCard(
                              item: item,
                              onTap: () =>
                                  context.push('/marketplace/${item.offer.id}'),
                            );
                          },
                        );
                      },
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
