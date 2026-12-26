import 'package:campuson_client/campuson_client.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../shared/providers/client_provider.dart';
import '../../shared/widgets/empty_state.dart';
import '../../shared/widgets/responsive_layout.dart';
import '../../shared/widgets/smart_match_card.dart';

class SmartMatchesScreen extends ConsumerStatefulWidget {
  const SmartMatchesScreen({super.key});

  @override
  ConsumerState<SmartMatchesScreen> createState() => _SmartMatchesScreenState();
}

class _SmartMatchesScreenState extends ConsumerState<SmartMatchesScreen> {
  bool _loading = true;
  List<MatchWithDetails> _incoming = [];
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
      final incoming = await api.matching.getMyIncomingMatches();
      setState(() {
        _incoming = incoming;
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
    final dash = ref.watch(dashboardProvider).valueOrNull;
    final myId = dash?.profile.id ?? -1;

    return Scaffold(
      appBar: AppBar(title: const Text('Smart Matches')),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : _error != null
              ? EmptyStateView(
                  icon: Icons.error_outline,
                  title: 'Error loading matches',
                  subtitle: _error!,
                  actionLabel: 'Retry',
                  onAction: _load,
                )
              : _incoming.isEmpty && (dash?.smartMatches.isEmpty ?? true)
                  ? const EmptyStateView(
                      icon: Icons.auto_awesome_rounded,
                      title: 'No Smart Matches yet',
                      subtitle:
                          'Post a Flash Request or list an item in the Marketplace to receive ranked matches.',
                    )
                  : RefreshIndicator(
                      onRefresh: _load,
                      child: ResponsivePageContainer(
                        maxWidth: 1200,
                        child: LayoutBuilder(
                          builder: (context, constraints) {
                            final isGrid = constraints.maxWidth >= 840;
                            if (!isGrid) {
                              return ListView(
                                padding: const EdgeInsets.all(16),
                                children: [
                                  if (_incoming.isNotEmpty) ...[
                                    Text(
                                      'Students Who Need Your Items',
                                      style:
                                          Theme.of(context).textTheme.titleLarge,
                                    ),
                                    const SizedBox(height: 10),
                                    ..._incoming.map(
                                      (m) => Padding(
                                        padding:
                                            const EdgeInsets.only(bottom: 12),
                                        child: _buildMatchCard(
                                          context,
                                          m,
                                          myId,
                                        ),
                                      ),
                                    ),
                                  ],
                                ],
                              );
                            }

                            return ListView(
                              padding: const EdgeInsets.symmetric(vertical: 20),
                              children: [
                                if (_incoming.isNotEmpty) ...[
                                  Text(
                                    'Students Who Need Your Items',
                                    style:
                                        Theme.of(context).textTheme.titleLarge,
                                  ),
                                  const SizedBox(height: 12),
                                  GridView.builder(
                                    shrinkWrap: true,
                                    physics:
                                        const NeverScrollableScrollPhysics(),
                                    gridDelegate:
                                        const SliverGridDelegateWithFixedCrossAxisCount(
                                      crossAxisCount: 2,
                                      mainAxisSpacing: 14,
                                      crossAxisSpacing: 14,
                                      mainAxisExtent: 280,
                                    ),
                                    itemCount: _incoming.length,
                                    itemBuilder: (context, i) =>
                                        _buildMatchCard(
                                      context,
                                      _incoming[i],
                                      myId,
                                    ),
                                  ),
                                ],
                              ],
                            );
                          },
                        ),
                      ),
                    ),
    );
  }

  Widget _buildMatchCard(
    BuildContext context,
    MatchWithDetails m,
    int myId,
  ) {
    return SmartMatchCard(
      details: m,
      currentStudentId: myId,
      onTapRequest: () => context.push('/requests/${m.request.id}'),
      onOpenChat: m.match.conversationId != null
          ? () => context.push('/messages/${m.match.conversationId}')
          : null,
      onAccept: m.match.status == MatchStatus.suggested
          ? () async {
              final api = ref.read(serverpodClientProvider);
              final updated = await api.matching.acceptMatch(m.match.id!);
              ref.invalidate(dashboardProvider);
              await _load();
              if (context.mounted && updated.match.conversationId != null) {
                context.push('/messages/${updated.match.conversationId}');
              }
            }
          : null,
      onDecline: m.match.status == MatchStatus.suggested
          ? () async {
              final api = ref.read(serverpodClientProvider);
              await api.matching.declineMatch(m.match.id!);
              await _load();
            }
          : null,
    );
  }
}
