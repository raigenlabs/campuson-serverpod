import 'package:campuson_client/campuson_client.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../shared/design_system/app_colors.dart';
import '../../shared/design_system/app_theme.dart';
import '../../shared/providers/client_provider.dart';
import '../../shared/utilities/formatters.dart';
import '../../shared/widgets/campus_avatar.dart';
import '../../shared/widgets/responsive_layout.dart';

class ListingDetailsScreen extends ConsumerStatefulWidget {
  const ListingDetailsScreen({super.key, required this.offerId});

  final int offerId;

  @override
  ConsumerState<ListingDetailsScreen> createState() =>
      _ListingDetailsScreenState();
}

class _ListingDetailsScreenState extends ConsumerState<ListingDetailsScreen> {
  bool _loading = true;
  bool _busy = false;
  OfferWithOwner? _item;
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
      final item = await api.marketplace.getOfferDetails(widget.offerId);
      setState(() {
        _item = item;
        _loading = false;
      });
    } catch (e) {
      setState(() {
        _error = e.toString();
        _loading = false;
      });
    }
  }

  Future<void> _contactOwner() async {
    final item = _item;
    if (item == null) return;
    setState(() => _busy = true);
    try {
      final api = ref.read(serverpodClientProvider);
      final conv = await api.messaging.openConversation(
        otherStudentId: item.owner.id,
        contextType: 'offer',
        contextEntityId: item.offer.id,
        contextTitle: item.offer.title,
      );
      if (mounted) {
        context.push('/messages/${conv.conversation.id}');
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('$e')));
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _markUnavailable() async {
    setState(() => _busy = true);
    try {
      final api = ref.read(serverpodClientProvider);
      await api.marketplace.markUnavailable(widget.offerId, archive: false);
      ref.invalidate(dashboardProvider);
      ref.invalidate(marketplaceFeedProvider);
      await _load();
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('$e')));
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final myProfile = ref.watch(onboardingProfileProvider).valueOrNull;

    return Scaffold(
      appBar: AppBar(title: const Text('Listing Details')),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : _error != null
              ? Center(child: Text(_error!))
              : ResponsivePageContainer(
                  maxWidth: 820,
                  child: ListView(
                    padding: EdgeInsets.all(
                      AppBreakpoints.isDesktop(context) ? 24 : 16,
                    ),
                    children: [
                    if (_item!.offer.imageUrl != null &&
                        _item!.offer.imageUrl!.isNotEmpty) ...[
                      ClipRRect(
                        borderRadius: BorderRadius.circular(16),
                        child: Image.network(
                          _item!.offer.imageUrl!,
                          height: 220,
                          width: double.infinity,
                          fit: BoxFit.cover,
                        ),
                      ),
                      const SizedBox(height: 16),
                    ],
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(18),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Chip(
                                  label: Text(
                                    AppFormatters.offerTypeLabel(
                                      _item!.offer.offerType,
                                    ),
                                  ),
                                ),
                                const Spacer(),
                                Text(
                                  AppFormatters.priceLabel(
                                    _item!.offer.offerType,
                                    _item!.offer.price,
                                  ),
                                  style: AppTheme.monoStyle(
                                    fontSize: 16,
                                    color: AppColors.indigo,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 12),
                            Text(
                              _item!.offer.title,
                              style: Theme.of(context).textTheme.headlineMedium,
                            ),
                            const SizedBox(height: 8),
                            Text(
                              _item!.offer.description,
                              style: Theme.of(context).textTheme.bodyLarge,
                            ),
                            const SizedBox(height: 14),
                            Text(
                              'Condition: ${AppFormatters.conditionLabel(_item!.offer.condition)} • Location: ${_item!.offer.location}',
                              style: Theme.of(context).textTheme.bodyMedium,
                            ),
                            const Divider(height: 26),
                            Row(
                              children: [
                                CampusAvatar(
                                  name: _item!.owner.name,
                                  imageUrl: _item!.owner.avatarUrl,
                                  isVerified: _item!.owner.isVerified,
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        _item!.owner.name,
                                        style: Theme.of(context)
                                            .textTheme
                                            .titleMedium,
                                      ),
                                      Text(
                                        '${_item!.owner.department} • Year ${_item!.owner.year}',
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodyMedium,
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 18),
                            if (myProfile?.id == _item!.owner.id)
                              ResponsiveActionButton(
                                child: OutlinedButton(
                                  onPressed: (_busy ||
                                          _item!.offer.status !=
                                              OfferStatus.available)
                                      ? null
                                      : _markUnavailable,
                                  child: Text(
                                    _item!.offer.status == OfferStatus.available
                                        ? 'Mark as Sold / Unavailable'
                                        : 'Status: ${_item!.offer.status.name}',
                                  ),
                                ),
                              )
                            else
                              ResponsiveActionButton(
                                child: FilledButton.icon(
                                  onPressed: _busy ? null : _contactOwner,
                                  icon: const Icon(Icons.chat_bubble_outline),
                                  label: Text(
                                    'Message ${_item!.owner.name.split(' ').first}',
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ),
                    ),
                  ],
                  ),
                ),
    );
  }
}
