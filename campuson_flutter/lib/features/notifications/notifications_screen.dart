import 'package:campuson_client/campuson_client.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../shared/design_system/app_colors.dart';
import '../../shared/providers/client_provider.dart';
import '../../shared/utilities/formatters.dart';
import '../../shared/widgets/empty_state.dart';
import '../../shared/widgets/responsive_layout.dart';

class NotificationsScreen extends ConsumerWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final notifsAsync = ref.watch(notificationsProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Notifications'),
        actions: [
          TextButton(
            onPressed: () async {
              final api = ref.read(serverpodClientProvider);
              await api.notification.markAllAsRead();
              ref.invalidate(notificationsProvider);
              ref.invalidate(dashboardProvider);
            },
            child: const Text('Mark all read'),
          ),
        ],
      ),
      body: notifsAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, _) => EmptyStateView(
          icon: Icons.error_outline,
          title: 'Could not load notifications',
          subtitle: err.toString(),
          actionLabel: 'Retry',
          onAction: () => ref.invalidate(notificationsProvider),
        ),
        data: (items) {
          if (items.isEmpty) {
            return const EmptyStateView(
              icon: Icons.notifications_none_rounded,
              title: 'All caught up',
              subtitle:
                  'Match alerts, request updates, and messages will appear here.',
            );
          }

          return RefreshIndicator(
            onRefresh: () async {
              ref.invalidate(notificationsProvider);
              await ref.read(notificationsProvider.future);
            },
            child: ResponsivePageContainer(
              maxWidth: 760,
              child: ListView.separated(
                padding: EdgeInsets.all(
                  AppBreakpoints.isDesktop(context) ? 24 : 16,
                ),
                itemCount: items.length,
              separatorBuilder: (_, __) => const SizedBox(height: 8),
              itemBuilder: (context, index) {
                final n = items[index];
                return Card(
                  color: n.isRead
                      ? null
                      : AppColors.indigoSoft.withValues(alpha: 0.45),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: n.isRead
                          ? Theme.of(context)
                              .colorScheme
                              .surfaceContainerHighest
                          : AppColors.indigoSoft,
                      child: Icon(
                        _iconForType(n.type),
                        size: 20,
                        color: AppColors.indigo,
                      ),
                    ),
                    title: Text(
                      n.title,
                      style: TextStyle(
                        fontWeight:
                            n.isRead ? FontWeight.w500 : FontWeight.w700,
                      ),
                    ),
                    subtitle: Text(
                      '${n.body} • ${AppFormatters.relativeTime(n.createdAt)}',
                    ),
                    onTap: () async {
                      if (!n.isRead) {
                        final api = ref.read(serverpodClientProvider);
                        await api.notification.markAsRead(n.id!);
                        ref.invalidate(notificationsProvider);
                        ref.invalidate(dashboardProvider);
                      }
                      if (!context.mounted) return;
                      if (n.relatedEntityType == 'request') {
                        context.push('/requests/${n.relatedEntityId}');
                      } else if (n.relatedEntityType == 'conversation') {
                        context.push('/messages/${n.relatedEntityId}');
                      } else if (n.relatedEntityType == 'lostFound') {
                        context.push('/lost-found');
                      }
                    },
                  ),
                );
              },
              ),
            ),
          );
        },
      ),
    );
  }

  IconData _iconForType(NotificationType type) {
    switch (type) {
      case NotificationType.newMatch:
        return Icons.auto_awesome_rounded;
      case NotificationType.requestAccepted:
        return Icons.handshake_outlined;
      case NotificationType.newMessage:
        return Icons.chat_bubble_outline_rounded;
      case NotificationType.requestFulfilled:
        return Icons.check_circle_outline_rounded;
      case NotificationType.requestExpired:
        return Icons.timer_off_outlined;
      case NotificationType.listingInteraction:
        return Icons.storefront_outlined;
      case NotificationType.lostFoundMatch:
        return Icons.manage_search_rounded;
    }
  }
}
