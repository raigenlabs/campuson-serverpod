import 'package:campuson_client/campuson_client.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../shared/providers/client_provider.dart';
import '../../shared/widgets/empty_state.dart';
import '../../shared/widgets/marketplace_card.dart';
import '../../shared/widgets/request_card.dart';

class MyActivityScreen extends ConsumerStatefulWidget {
  const MyActivityScreen({super.key});

  @override
  ConsumerState<MyActivityScreen> createState() => _MyActivityScreenState();
}

class _MyActivityScreenState extends ConsumerState<MyActivityScreen> {
  bool _loading = true;
  List<RequestWithCreator> _requests = [];
  List<OfferWithOwner> _offers = [];
  String? _error;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final api = ref.read(serverpodClientProvider);
      final reqs = await api.request.listRequests(
        onlyMine: true,
        includeInactive: true,
        limit: 50,
        offset: 0,
      );
      final offs = await api.marketplace.listOffers(
        onlyMine: true,
        availableOnly: false,
        limit: 50,
        offset: 0,
      );
      setState(() {
        _requests = reqs;
        _offers = offs;
        _loading = false;
      });
    } catch (e) {
      setState(() {
        _error = e.toString();
        _loading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('My Requests & Listings'),
          bottom: const TabBar(
            tabs: [
              Tab(text: 'My Requests'),
              Tab(text: 'My Listings'),
            ],
          ),
        ),
        body: _loading
            ? const Center(child: CircularProgressIndicator())
            : _error != null
                ? EmptyStateView(
                    icon: Icons.error_outline,
                    title: 'Error',
                    subtitle: _error!,
                    actionLabel: 'Retry',
                    onAction: _load,
                  )
                : TabBarView(
                    children: [
                      _requests.isEmpty
                          ? const EmptyStateView(
                              icon: Icons.bolt_rounded,
                              title: 'No requests yet',
                              subtitle: 'Your Flash Requests will appear here.',
                            )
                          : ListView.separated(
                              padding: const EdgeInsets.all(16),
                              itemCount: _requests.length,
                              separatorBuilder: (_, __) =>
                                  const SizedBox(height: 12),
                              itemBuilder: (ctx, i) => RequestCard(
                                item: _requests[i],
                                onTap: () => ctx.push(
                                  '/requests/${_requests[i].request.id}',
                                ),
                              ),
                            ),
                      _offers.isEmpty
                          ? const EmptyStateView(
                              icon: Icons.storefront_outlined,
                              title: 'No listings yet',
                              subtitle:
                                  'Items you sell or lend will appear here.',
                            )
                          : ListView.separated(
                              padding: const EdgeInsets.all(16),
                              itemCount: _offers.length,
                              separatorBuilder: (_, __) =>
                                  const SizedBox(height: 12),
                              itemBuilder: (ctx, i) => MarketplaceCard(
                                item: _offers[i],
                                onTap: () => ctx.push(
                                  '/marketplace/${_offers[i].offer.id}',
                                ),
                              ),
                            ),
                    ],
                  ),
      ),
    );
  }
}
