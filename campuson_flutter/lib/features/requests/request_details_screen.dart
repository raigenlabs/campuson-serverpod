import 'package:campuson_client/campuson_client.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../shared/design_system/app_colors.dart';
import '../../shared/providers/client_provider.dart';
import '../../shared/utilities/formatters.dart';
import '../../shared/widgets/campus_avatar.dart';
import '../../shared/widgets/countdown_badge.dart';
import '../../shared/widgets/responsive_layout.dart';
import '../../shared/widgets/smart_match_card.dart';

class RequestDetailsScreen extends ConsumerStatefulWidget {
  const RequestDetailsScreen({super.key, required this.requestId});

  final int requestId;

  @override
  ConsumerState<RequestDetailsScreen> createState() =>
      _RequestDetailsScreenState();
}

class _RequestDetailsScreenState extends ConsumerState<RequestDetailsScreen> {
  bool _loading = true;
  bool _busy = false;
  RequestWithCreator? _details;
  List<MatchWithDetails> _matches = [];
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
      final details = await api.request.getRequestDetails(widget.requestId);
      final matches = await api.matching.getMatchesForRequest(widget.requestId);
      setState(() {
        _details = details;
        _matches = matches;
        _loading = false;
      });
    } catch (e) {
      setState(() {
        _error = e.toString();
        _loading = false;
      });
    }
  }

  Future<void> _acceptMatch(MatchWithDetails m) async {
    setState(() => _busy = true);
    try {
      final api = ref.read(serverpodClientProvider);
      final accepted = await api.matching.acceptMatch(m.match.id!);
      ref.invalidate(dashboardProvider);
      await _load();
      if (mounted && accepted.match.conversationId != null) {
        context.push('/messages/${accepted.match.conversationId}');
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('$e')));
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _fulfill() async {
    setState(() => _busy = true);
    try {
      final api = ref.read(serverpodClientProvider);
      await api.request.fulfillRequest(widget.requestId);
      ref.invalidate(dashboardProvider);
      ref.invalidate(requestsFeedProvider);
      await _load();
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Request marked fulfilled!')),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('$e')));
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _cancel() async {
    setState(() => _busy = true);
    try {
      final api = ref.read(serverpodClientProvider);
      await api.request.cancelRequest(widget.requestId);
      ref.invalidate(dashboardProvider);
      ref.invalidate(requestsFeedProvider);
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
      appBar: AppBar(title: const Text('Flash Request')),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : _error != null
              ? Center(child: Text(_error!))
              : RefreshIndicator(
                  onRefresh: _load,
                  child: ResponsivePageContainer(
                    maxWidth: 1200,
                    child: LayoutBuilder(
                      builder: (context, constraints) {
                        if (constraints.maxWidth >= 900) {
                          return SingleChildScrollView(
                            padding: const EdgeInsets.symmetric(vertical: 24),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                  flex: 5,
                                  child: _buildHeaderCard(context, myProfile),
                                ),
                                const SizedBox(width: 24),
                                Expanded(
                                  flex: 7,
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'Smart Campus Matches (${_matches.length})',
                                        style: Theme.of(context)
                                            .textTheme
                                            .titleLarge,
                                      ),
                                      const SizedBox(height: 12),
                                      if (_matches.isEmpty)
                                        Card(
                                          child: Padding(
                                            padding: const EdgeInsets.all(18),
                                            child: Text(
                                              'No matching offers found yet. We will notify you automatically if a student lists a matching item.',
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .bodyMedium,
                                            ),
                                          ),
                                        )
                                      else
                                        ..._matches.map(
                                          (m) => Padding(
                                            padding: const EdgeInsets.only(
                                              bottom: 12,
                                            ),
                                            child: SmartMatchCard(
                                              details: m,
                                              currentStudentId:
                                                  myProfile?.id ?? -1,
                                              onAccept: (_busy ||
                                                      m.match.status !=
                                                          MatchStatus.suggested)
                                                  ? null
                                                  : () => _acceptMatch(m),
                                              onOpenChat:
                                                  m.match.conversationId != null
                                                      ? () => context.push(
                                                            '/messages/${m.match.conversationId}',
                                                          )
                                                      : null,
                                            ),
                                          ),
                                        ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          );
                        }

                        return ListView(
                          padding: const EdgeInsets.all(16),
                          children: [
                            _buildHeaderCard(context, myProfile),
                            const SizedBox(height: 20),
                            Text(
                              'Smart Campus Matches (${_matches.length})',
                              style: Theme.of(context).textTheme.titleLarge,
                            ),
                            const SizedBox(height: 10),
                            if (_matches.isEmpty)
                              Card(
                                child: Padding(
                                  padding: const EdgeInsets.all(18),
                                  child: Text(
                                    'No matching offers found yet. We will notify you automatically if a student lists a matching item.',
                                    style:
                                        Theme.of(context).textTheme.bodyMedium,
                                  ),
                                ),
                              )
                            else
                              ..._matches.map(
                                (m) => Padding(
                                  padding: const EdgeInsets.only(bottom: 12),
                                  child: SmartMatchCard(
                                    details: m,
                                    currentStudentId: myProfile?.id ?? -1,
                                    onAccept: (_busy ||
                                            m.match.status !=
                                                MatchStatus.suggested)
                                        ? null
                                        : () => _acceptMatch(m),
                                    onOpenChat: m.match.conversationId != null
                                        ? () => context.push(
                                              '/messages/${m.match.conversationId}',
                                            )
                                        : null,
                                  ),
                                ),
                              ),
                          ],
                        );
                      },
                    ),
                  ),
                ),
    );
  }

  Widget _buildHeaderCard(BuildContext context, StudentProfile? myProfile) {
    final item = _details!;
    final req = item.request;
    final isCreator = myProfile?.id == req.creatorId;
    final canFulfill = isCreator &&
        (req.status == RequestStatus.inProgress ||
            req.status == RequestStatus.matched ||
            req.status == RequestStatus.active);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CountdownBadge(expiresAt: req.expiresAt),
                const SizedBox(width: 8),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  decoration: BoxDecoration(
                    color: req.status == RequestStatus.fulfilled
                        ? AppColors.emeraldSoft
                        : Theme.of(context)
                            .colorScheme
                            .surfaceContainerHighest,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    AppFormatters.requestStatusLabel(req.status),
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: req.status == RequestStatus.fulfilled
                          ? AppColors.emerald
                          : null,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            Text(req.title, style: Theme.of(context).textTheme.headlineMedium),
            const SizedBox(height: 8),
            Text(req.description, style: Theme.of(context).textTheme.bodyLarge),
            const SizedBox(height: 14),
            Wrap(
              spacing: 12,
              runSpacing: 8,
              children: [
                _MetaChip(Icons.location_on_outlined, req.location),
                _MetaChip(
                  Icons.category_outlined,
                  AppFormatters.categoryLabel(req.category),
                ),
                _MetaChip(
                  Icons.swap_horiz_rounded,
                  AppFormatters.intentLabel(req.intent),
                ),
              ],
            ),
            if (req.imageUrl != null && req.imageUrl!.isNotEmpty) ...[
              const SizedBox(height: 14),
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.network(req.imageUrl!, fit: BoxFit.cover),
              ),
            ],
            const Divider(height: 26),
            Row(
              children: [
                CampusAvatar(
                  name: item.creator.name,
                  imageUrl: item.creator.avatarUrl,
                  isVerified: item.creator.isVerified,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.creator.name,
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      Text(
                        '${item.creator.department} • Year ${item.creator.year}',
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ],
                  ),
                ),
              ],
            ),
            if (canFulfill) ...[
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: _busy ? null : _cancel,
                      child: const Text('Cancel'),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    flex: 2,
                    child: FilledButton.icon(
                      onPressed: _busy ? null : _fulfill,
                      icon: const Icon(Icons.check_circle_outline_rounded),
                      label: const Text('Mark Fulfilled'),
                    ),
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _MetaChip extends StatelessWidget {
  const _MetaChip(this.icon, this.label);

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 15, color: AppColors.indigo),
        const SizedBox(width: 4),
        Text(label, style: Theme.of(context).textTheme.labelMedium),
      ],
    );
  }
}
