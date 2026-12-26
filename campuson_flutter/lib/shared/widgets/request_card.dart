import 'package:campuson_client/campuson_client.dart';
import 'package:flutter/material.dart';

import '../design_system/app_colors.dart';
import '../utilities/formatters.dart';
import 'campus_avatar.dart';
import 'countdown_badge.dart';

class RequestCard extends StatelessWidget {
  const RequestCard({
    super.key,
    required this.item,
    required this.onTap,
    this.width,
  });

  final RequestWithCreator item;
  final VoidCallback onTap;
  final double? width;

  @override
  Widget build(BuildContext context) {
    final req = item.request;
    final creator = item.creator;

    return SizedBox(
      width: width,
      child: Card(
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(16),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  children: [
                    CountdownBadge(expiresAt: req.expiresAt, compact: true),
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: Theme.of(context)
                            .colorScheme
                            .surfaceContainerHighest,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        AppFormatters.intentLabel(req.intent),
                        style: Theme.of(context).textTheme.labelMedium,
                      ),
                    ),
                    const Spacer(),
                    if (item.matchCount > 0)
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
                          '${item.matchCount} match${item.matchCount > 1 ? 'es' : ''}',
                          style: const TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                            color: AppColors.emerald,
                          ),
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 12),
                Text(
                  req.title,
                  style: Theme.of(context).textTheme.titleMedium,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                Text(
                  req.description,
                  style: Theme.of(context).textTheme.bodyMedium,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    CampusAvatar(
                      name: creator.name,
                      imageUrl: creator.avatarUrl,
                      radius: 13,
                      isVerified: creator.isVerified,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        '${creator.name} • ${req.location}',
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              fontSize: 12,
                            ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
