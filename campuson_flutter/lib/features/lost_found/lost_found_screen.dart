import 'package:campuson_client/campuson_client.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../shared/design_system/app_colors.dart';
import '../../shared/providers/client_provider.dart';
import '../../shared/utilities/formatters.dart';
import '../../shared/widgets/empty_state.dart';
import '../../shared/widgets/image_upload_field.dart';

class LostFoundScreen extends ConsumerStatefulWidget {
  const LostFoundScreen({super.key});

  @override
  ConsumerState<LostFoundScreen> createState() => _LostFoundScreenState();
}

class _LostFoundScreenState extends ConsumerState<LostFoundScreen> {
  LostFoundType? _filterType;
  bool _loading = true;
  List<LostFoundPost> _posts = [];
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
      final posts = await api.lostFound.listPosts(
        type: _filterType,
        limit: 40,
        offset: 0,
      );
      setState(() {
        _posts = posts;
        _loading = false;
      });
    } catch (e) {
      setState(() {
        _error = e.toString();
        _loading = false;
      });
    }
  }

  Future<void> _showCreateDialog() async {
    final titleCtrl = TextEditingController();
    final descCtrl = TextEditingController();
    final locCtrl = TextEditingController();
    var type = LostFoundType.lost;
    String? imageUrl;

    await showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setSheetState) => Padding(
          padding: EdgeInsets.fromLTRB(
            20,
            20,
            20,
            MediaQuery.of(ctx).viewInsets.bottom + 20,
          ),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  'Report Lost or Found Item',
                  style: Theme.of(ctx).textTheme.titleLarge,
                ),
                const SizedBox(height: 12),
                SegmentedButton<LostFoundType>(
                  segments: const [
                    ButtonSegment(
                      value: LostFoundType.lost,
                      label: Text('Lost Item'),
                    ),
                    ButtonSegment(
                      value: LostFoundType.found,
                      label: Text('Found Item'),
                    ),
                  ],
                  selected: {type},
                  onSelectionChanged: (s) =>
                      setSheetState(() => type = s.first),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: titleCtrl,
                  decoration: const InputDecoration(labelText: 'Item Name'),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: descCtrl,
                  maxLines: 2,
                  decoration: const InputDecoration(labelText: 'Description'),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: locCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Last Known / Found Location',
                  ),
                ),
                const SizedBox(height: 12),
                ImageUploadField(
                  folder: 'lost_found',
                  onChanged: (u) => imageUrl = u,
                ),
                const SizedBox(height: 16),
                FilledButton(
                  onPressed: () async {
                    if (titleCtrl.text.trim().isEmpty ||
                        descCtrl.text.trim().isEmpty ||
                        locCtrl.text.trim().isEmpty) {
                      return;
                    }
                    final api = ref.read(serverpodClientProvider);
                    await api.lostFound.createPost(
                      type: type,
                      title: titleCtrl.text.trim(),
                      description: descCtrl.text.trim(),
                      location: locCtrl.text.trim(),
                      imageUrl: imageUrl,
                    );
                    if (ctx.mounted) Navigator.pop(ctx);
                    await _load();
                  },
                  child: const Text('Submit Report'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _showMatches(LostFoundPost post) async {
    final api = ref.read(serverpodClientProvider);
    final matches = await api.lostFound.findMatches(post.id!);
    if (!mounted) return;
    await showModalBottomSheet(
      context: context,
      builder: (ctx) => Padding(
        padding: const EdgeInsets.all(20),
        child: matches.isEmpty
            ? const Text('No matching Lost & Found reports found yet.')
            : ListView.separated(
                shrinkWrap: true,
                itemCount: matches.length,
                separatorBuilder: (_, __) => const Divider(),
                itemBuilder: (ctx, i) {
                  final m = matches[i];
                  return ListTile(
                    title: Text('${m.post.title} (${m.score.round()}% match)'),
                    subtitle: Text(
                      '${m.post.location} • ${m.reasons.join(', ')}',
                    ),
                    trailing: FilledButton(
                      onPressed: () async {
                        final conv = await api.messaging.openConversation(
                          otherStudentId: m.creator.id,
                          contextType: 'lostFound',
                          contextEntityId: m.post.id,
                          contextTitle: m.post.title,
                        );
                        if (ctx.mounted) Navigator.pop(ctx);
                        if (mounted) {
                          context.push('/messages/${conv.conversation.id}');
                        }
                      },
                      child: const Text('Contact'),
                    ),
                  );
                },
              ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final myId = ref.watch(onboardingProfileProvider).valueOrNull?.id;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Lost & Found'),
        actions: [
          IconButton(
            icon: const Icon(Icons.add_circle_outline_rounded),
            onPressed: _showCreateDialog,
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
            child: SegmentedButton<LostFoundType?>(
              segments: const [
                ButtonSegment(value: null, label: Text('All')),
                ButtonSegment(value: LostFoundType.lost, label: Text('Lost')),
                ButtonSegment(value: LostFoundType.found, label: Text('Found')),
              ],
              selected: {_filterType},
              onSelectionChanged: (s) {
                setState(() => _filterType = s.first);
                _load();
              },
            ),
          ),
          Expanded(
            child: _loading
                ? const Center(child: CircularProgressIndicator())
                : _error != null
                    ? EmptyStateView(
                        icon: Icons.error_outline,
                        title: 'Error',
                        subtitle: _error!,
                        actionLabel: 'Retry',
                        onAction: _load,
                      )
                    : _posts.isEmpty
                        ? EmptyStateView(
                            icon: Icons.manage_search_rounded,
                            title: 'No Lost & Found reports',
                            subtitle:
                                'Report a lost or found item and CampusOn will match reports automatically.',
                            actionLabel: 'Post Report',
                            onAction: _showCreateDialog,
                          )
                        : RefreshIndicator(
                            onRefresh: _load,
                            child: ListView.separated(
                              padding: const EdgeInsets.all(16),
                              itemCount: _posts.length,
                              separatorBuilder: (_, __) =>
                                  const SizedBox(height: 12),
                              itemBuilder: (context, index) {
                                final p = _posts[index];
                                final isLost = p.type == LostFoundType.lost;
                                return Card(
                                  child: Padding(
                                    padding: const EdgeInsets.all(14),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          children: [
                                            Container(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                horizontal: 8,
                                                vertical: 4,
                                              ),
                                              decoration: BoxDecoration(
                                                color: isLost
                                                    ? AppColors.urgencyOrangeSoft
                                                    : AppColors.emeraldSoft,
                                                borderRadius:
                                                    BorderRadius.circular(6),
                                              ),
                                              child: Text(
                                                isLost ? 'LOST' : 'FOUND',
                                                style: TextStyle(
                                                  fontSize: 11,
                                                  fontWeight: FontWeight.w700,
                                                  color: isLost
                                                      ? AppColors.urgencyOrange
                                                      : AppColors.emerald,
                                                ),
                                              ),
                                            ),
                                            const SizedBox(width: 8),
                                            Text(
                                              AppFormatters.relativeTime(
                                                p.occurredAt,
                                              ),
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .bodyMedium
                                                  ?.copyWith(fontSize: 12),
                                            ),
                                            const Spacer(),
                                            Text(
                                              p.status.name.toUpperCase(),
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .labelMedium,
                                            ),
                                          ],
                                        ),
                                        const SizedBox(height: 8),
                                        Text(
                                          p.title,
                                          style: Theme.of(context)
                                              .textTheme
                                              .titleMedium,
                                        ),
                                        const SizedBox(height: 4),
                                        Text(p.description),
                                        const SizedBox(height: 6),
                                        Text(
                                          'Location: ${p.location}',
                                          style: Theme.of(context)
                                              .textTheme
                                              .bodyMedium,
                                        ),
                                        const SizedBox(height: 10),
                                        Row(
                                          children: [
                                            OutlinedButton.icon(
                                              onPressed: () => _showMatches(p),
                                              icon: const Icon(
                                                Icons.auto_awesome_rounded,
                                                size: 16,
                                              ),
                                              label: const Text('Find Matches'),
                                            ),
                                            const SizedBox(width: 8),
                                            if (p.creatorId != myId)
                                              FilledButton.tonal(
                                                onPressed: () async {
                                                  final api = ref.read(
                                                    serverpodClientProvider,
                                                  );
                                                  final conv = await api
                                                      .messaging
                                                      .openConversation(
                                                    otherStudentId: p.creatorId,
                                                    contextType: 'lostFound',
                                                    contextEntityId: p.id,
                                                    contextTitle: p.title,
                                                  );
                                                  if (mounted) {
                                                    context.push(
                                                      '/messages/${conv.conversation.id}',
                                                    );
                                                  }
                                                },
                                                child: const Text('Message'),
                                              ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),
          ),
        ],
      ),
    );
  }
}
