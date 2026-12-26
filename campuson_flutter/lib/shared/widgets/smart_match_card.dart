import 'package:campuson_client/campuson_client.dart';
import 'package:flutter/material.dart';

import '../design_system/app_colors.dart';
import '../design_system/app_theme.dart';
import '../utilities/formatters.dart';
import 'campus_avatar.dart';

/// Signature Smart Match Card communicating need, matching resource,
/// transparent weighted score, reasons, campus location, and actions.
class SmartMatchCard extends StatelessWidget {
  const SmartMatchCard({
    super.key,
    required this.details,
    required this.currentStudentId,
    this.onAccept,
    this.onDecline,
    this.onOpenChat,
    this.onTapRequest,
  });

  final MatchWithDetails details;
  final int currentStudentId;
  final VoidCallback? onAccept;
  final VoidCallback? onDecline;
  final VoidCallback? onOpenChat;
  final VoidCallback? onTapRequest;

  @override
  Widget build(BuildContext context) {
    final match = details.match;
    final request = details.request;
    final offer = details.offer;
    final isOfferOwner = match.offerOwnerId == currentStudentId;
    final peer = isOfferOwner ? details.requester : details.offerOwner;
    final scoreInt = match.score.round();

    final isAccepted = match.status == MatchStatus.accepted;
    final isFulfilled = match.status == MatchStatus.fulfilled;

    return Card(
      child: InkWell(
        onTap: onTapRequest,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header: Match Score + Status
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.indigoSoft,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(
                          Icons.auto_awesome_rounded,
                          size: 14,
                          color: AppColors.indigo,
                        ),
                        const SizedBox(width: 5),
                        Text(
                          '$scoreInt% MATCH',
                          style: AppTheme.monoStyle(
                            fontSize: 12,
                            color: AppColors.indigo,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  if (isAccepted || isFulfilled)
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.emeraldSoft,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        isFulfilled ? 'Fulfilled' : 'Accepted',
                        style: const TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                          color: AppColors.emerald,
                        ),
                      ),
                    ),
                  const Spacer(),
                  Text(
                    AppFormatters.priceLabel(offer.offerType, offer.price),
                    style: AppTheme.monoStyle(
                      fontSize: 12,
                      color: Theme.of(context).colorScheme.onSurface,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),

              // Resource Title & Need context
              Text(
                offer.title,
                style: Theme.of(context).textTheme.titleMedium,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 4),
              Text(
                isOfferOwner
                    ? '${details.requester.name} needs: ${request.title}'
                    : 'Matches your request: ${request.title}',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              const SizedBox(height: 12),

              // Transparent match reasons
              Wrap(
                spacing: 6,
                runSpacing: 6,
                children: match.matchReasons.map((reason) {
                  return Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color:
                          Theme.of(context).colorScheme.surfaceContainerHighest,
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(
                          Icons.check_circle_outline_rounded,
                          size: 13,
                          color: AppColors.emerald,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          reason,
                          style: Theme.of(context).textTheme.labelMedium,
                        ),
                      ],
                    ),
                  );
                }).toList(),
              ),
              const SizedBox(height: 14),

              // Peer + Location
              Row(
                children: [
                  CampusAvatar(
                    name: peer.name,
                    imageUrl: peer.avatarUrl,
                    radius: 16,
                    isVerified: peer.isVerified,
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          peer.name,
                          style: const TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Text(
                          '${peer.department} • ${offer.location}',
                          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                fontSize: 12,
                              ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              if (match.status == MatchStatus.suggested ||
                  (isAccepted && onOpenChat != null)) ...[
                const SizedBox(height: 14),
                Row(
                  children: [
                    if (match.status == MatchStatus.suggested &&
                        onDecline != null) ...[
                      Expanded(
                        child: OutlinedButton(
                          onPressed: onDecline,
                          child: const Text('Decline'),
                        ),
                      ),
                      const SizedBox(width: 10),
                    ],
                    if (match.status == MatchStatus.suggested &&
                        onAccept != null)
                      Expanded(
                        flex: 2,
                        child: FilledButton.icon(
                          onPressed: onAccept,
                          icon: const Icon(Icons.handshake_outlined, size: 18),
                          label: Text(
                            isOfferOwner ? 'Accept & Connect' : 'Connect Now',
                          ),
                        ),
                      ),
                    if (isAccepted && onOpenChat != null)
                      Expanded(
                        child: FilledButton.icon(
                          onPressed: onOpenChat,
                          icon: const Icon(Icons.chat_bubble_outline, size: 18),
                          label: const Text('Open Chat'),
                        ),
                      ),
                  ],
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
