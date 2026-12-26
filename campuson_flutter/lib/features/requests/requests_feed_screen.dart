import 'package:campuson_client/campuson_client.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../shared/providers/client_provider.dart';
import '../../shared/utilities/formatters.dart';
import '../../shared/widgets/empty_state.dart';
import '../../shared/widgets/request_card.dart';
import '../../shared/widgets/responsive_layout.dart';

class RequestsFeedScreen extends ConsumerStatefulWidget {
  const RequestsFeedScreen({super.key});

  @override
  ConsumerState<RequestsFeedScreen> createState() => _RequestsFeedScreenState();
}

class _RequestsFeedScreenState extends ConsumerState<RequestsFeedScreen> {
  RequestCategory? _category;
  String _search = '';

  @override
  Widget build(BuildContext context) {
    final feedAsync = ref.watch(requestsFeedProvider);
    final isDesktop = AppBreakpoints.isDesktop(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Flash Requests'),
        actions: [
          if (isDesktop)
            Padding(
              padding: const EdgeInsets.only(right: 16),
              child: FilledButton.icon(
                onPressed: () => context.push('/requests/create'),
                icon: const Icon(Icons.bolt_rounded, size: 18),
                label: const Text('New Request'),
              ),
            )
          else
            IconButton(
              tooltip: 'Create Request',
              icon: const Icon(Icons.add_circle_outline_rounded),
              onPressed: () => context.push('/requests/create'),
            ),
        ],
      ),
      body: ResponsivePageContainer(
        maxWidth: 1320,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: EdgeInsets.fromLTRB(
                isDesktop ? 0 : 16,
                8,
                isDesktop ? 0 : 16,
                8,
              ),
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  maxWidth: isDesktop ? 460 : double.infinity,
                ),
                child: TextField(
                  decoration: const InputDecoration(
                    hintText: 'Search requests, items, locations...',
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
                  Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: FilterChip(
                      label: const Text('All'),
                      selected: _category == null,
                      onSelected: (_) => setState(() => _category = null),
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
                  title: 'Failed to load requests',
                  subtitle: err.toString(),
                  actionLabel: 'Retry',
                  onAction: () => ref.invalidate(requestsFeedProvider),
                ),
                data: (items) {
                  final filtered = items.where((item) {
                    if (_category != null &&
                        item.request.category != _category) {
                      return false;
                    }
                    if (_search.isNotEmpty) {
                      final hay =
                          '${item.request.title} ${item.request.description} ${item.request.location}'
                              .toLowerCase();
                      if (!hay.contains(_search)) return false;
                    }
                    return true;
                  }).toList();

                  if (filtered.isEmpty) {
                    return EmptyStateView(
                      icon: Icons.bolt_rounded,
                      title: 'No matching Flash Requests',
                      subtitle:
                          'Post an urgent request and Smart Campus Matching will find students who can help.',
                      actionLabel: 'Create Request',
                      onAction: () => context.push('/requests/create'),
                    );
                  }

                  return RefreshIndicator(
                    onRefresh: () async {
                      ref.invalidate(requestsFeedProvider);
                      await ref.read(requestsFeedProvider.future);
                    },
                    child: LayoutBuilder(
                      builder: (context, constraints) {
                        if (constraints.maxWidth < 700) {
                          return ListView.separated(
                            padding: const EdgeInsets.fromLTRB(16, 8, 16, 96),
                            itemCount: filtered.length,
                            separatorBuilder: (_, __) =>
                                const SizedBox(height: 12),
                            itemBuilder: (context, index) {
                              final item = filtered[index];
                              return RequestCard(
                                item: item,
                                onTap: () => context
                                    .push('/requests/${item.request.id}'),
                              );
                            },
                          );
                        }

                        final cols = responsiveColumnCount(
                          constraints.maxWidth,
                          mobile: 1,
                          tablet: 2,
                          smallDesktop: 2,
                          standardDesktop: 3,
                          largeDesktop: 3,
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
                            mainAxisSpacing: 14,
                            crossAxisSpacing: 14,
                            mainAxisExtent: 172,
                          ),
                          itemCount: filtered.length,
                          itemBuilder: (context, index) {
                            final item = filtered[index];
                            return RequestCard(
                              item: item,
                              onTap: () =>
                                  context.push('/requests/${item.request.id}'),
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
