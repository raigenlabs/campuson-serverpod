import 'package:campuson_client/campuson_client.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../shared/design_system/app_colors.dart';
import '../../shared/providers/client_provider.dart';
import '../../shared/utilities/formatters.dart';
import '../../shared/widgets/campus_avatar.dart';
import '../../shared/widgets/empty_state.dart';
import '../../shared/widgets/responsive_layout.dart';
import 'chat_screen.dart';

class ConversationsScreen extends ConsumerStatefulWidget {
  const ConversationsScreen({super.key});

  @override
  ConsumerState<ConversationsScreen> createState() =>
      _ConversationsScreenState();
}

class _ConversationsScreenState extends ConsumerState<ConversationsScreen> {
  int? _selectedConversationId;

  @override
  Widget build(BuildContext context) {
    final convAsync = ref.watch(conversationsProvider);
    final isDesktop = AppBreakpoints.isDesktop(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Messages')),
      body: convAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, _) => EmptyStateView(
          icon: Icons.error_outline,
          title: 'Could not load conversations',
          subtitle: err.toString(),
          actionLabel: 'Retry',
          onAction: () => ref.invalidate(conversationsProvider),
        ),
        data: (items) {
          if (items.isEmpty) {
            return const EmptyStateView(
              icon: Icons.chat_bubble_outline_rounded,
              title: 'No conversations yet',
              subtitle:
                  'Accept a Smart Match or message a student from the Marketplace or Directory.',
            );
          }

          if (!isDesktop) {
            return _buildList(
              context,
              items,
              selectedId: null,
              onSelect: (id) => context.push('/messages/$id'),
            );
          }

          final activeId = _selectedConversationId ?? items.first.conversation.id;
          final activeConv = items.firstWhere(
            (c) => c.conversation.id == activeId,
            orElse: () => items.first,
          );

          return ResponsivePageContainer(
            maxWidth: 1280,
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 12),
              child: Card(
                clipBehavior: Clip.antiAlias,
                child: Row(
                  children: [
                    SizedBox(
                      width: 360,
                      child: _buildList(
                        context,
                        items,
                        selectedId: activeConv.conversation.id,
                        onSelect: (id) =>
                            setState(() => _selectedConversationId = id),
                      ),
                    ),
                    const VerticalDivider(width: 1),
                    Expanded(
                      child: Column(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 12,
                            ),
                            decoration: BoxDecoration(
                              border: Border(
                                bottom: BorderSide(
                                  color: Theme.of(context).colorScheme.outline,
                                ),
                              ),
                            ),
                            child: Row(
                              children: [
                                CampusAvatar(
                                  name: activeConv.otherStudent.name,
                                  imageUrl: activeConv.otherStudent.avatarUrl,
                                  radius: 18,
                                  isVerified: activeConv.otherStudent.isVerified,
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        activeConv.otherStudent.name,
                                        style: Theme.of(context)
                                            .textTheme
                                            .titleMedium,
                                      ),
                                      if (activeConv.conversation.contextTitle !=
                                          null)
                                        Text(
                                          activeConv.conversation.contextTitle!,
                                          style: const TextStyle(
                                            fontSize: 12,
                                            color: AppColors.indigo,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Expanded(
                            child: ChatPane(
                              conversationId: activeConv.conversation.id!,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildList(
    BuildContext context,
    List<ConversationSummary> items, {
    required int? selectedId,
    required ValueChanged<int> onSelect,
  }) {
    return RefreshIndicator(
      onRefresh: () async {
        ref.invalidate(conversationsProvider);
        await ref.read(conversationsProvider.future);
      },
      child: ListView.separated(
        padding: const EdgeInsets.all(14),
        itemCount: items.length,
        separatorBuilder: (_, __) => const SizedBox(height: 8),
        itemBuilder: (context, index) {
          final item = items[index];
          final conv = item.conversation;
          final peer = item.otherStudent;
          final isSelected = selectedId != null && selectedId == conv.id;

          return Card(
            color: isSelected
                ? AppColors.indigoSoft.withValues(alpha: 0.6)
                : null,
            child: ListTile(
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 14,
                vertical: 8,
              ),
              leading: CampusAvatar(
                name: peer.name,
                imageUrl: peer.avatarUrl,
                isVerified: peer.isVerified,
              ),
              title: Row(
                children: [
                  Expanded(
                    child: Text(
                      peer.name,
                      style: const TextStyle(fontWeight: FontWeight.w600),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  Text(
                    AppFormatters.relativeTime(conv.lastMessageAt),
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          fontSize: 11,
                        ),
                  ),
                ],
              ),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (conv.contextTitle != null &&
                      conv.contextTitle!.isNotEmpty)
                    Padding(
                      padding: const EdgeInsets.only(top: 2, bottom: 2),
                      child: Text(
                        conv.contextTitle!,
                        style: const TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                          color: AppColors.indigo,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  Text(
                    conv.lastMessageText ?? 'Tap to start chatting',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
              trailing: item.unreadCount > 0
                  ? CircleAvatar(
                      radius: 11,
                      backgroundColor: AppColors.indigo,
                      child: Text(
                        '${item.unreadCount}',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    )
                  : null,
              onTap: () => onSelect(conv.id!),
            ),
          );
        },
      ),
    );
  }
}
